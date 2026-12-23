import { HttpStatus, Injectable } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import type { AuthUser } from '../auth/auth-user.js';
import { passwordLocked } from '../auth/auth.errors.js';
import { hashPassword } from '../auth/password-hasher.js';
import { isPasswordLocked } from '../auth/password-lock.js';
import { generateTemporaryPassword } from '../auth/password-rules.js';
import { staffScope } from '../common/access/access-scope.js';
import { AuditService } from '../common/audit/audit.service.js';
import { AppException } from '../common/errors/app.exception.js';
import { ErrorCode } from '../common/errors/error-codes.js';
import {
  badRequest,
  conflict,
  notFound,
} from '../common/errors/http-errors.js';
import { optionalEmail, requirePhone } from '../common/identity/contact.js';
import { Paginated } from '../common/pagination/paginated.js';
import { contains } from '../common/pagination/page-query.dto.js';
import { fromDbDate, toDbDate } from '../common/time/business-time.js';
import type { Env } from '../config/env.js';
import type { Prisma } from '../generated/prisma/client.js';
import type {
  Designation,
  Role,
  VehicleType,
} from '../generated/prisma/enums.js';
import { PrismaService } from '../prisma/prisma.service.js';
import { AssignmentsService } from '../sites/assignments.service.js';
import { vehicleCode } from '../vehicles/vehicle-common.js';
import { VehiclesService } from '../vehicles/vehicles.service.js';
import { nextEmployeeCode } from './employee-codes.js';
import type {
  CreateAdminDto,
  CreateEngineerDto,
  CreateGodownManagerDto,
  CreateLocalStaffDto,
  CreateStaffDto,
  PeopleQueryDto,
  UpdateAdminDto,
  UpdateEngineerDto,
  UpdateGodownManagerDto,
  UpdateStaffDto,
} from './people.dto.js';

type PersonRole = Role;

const ROLE_LABEL: Record<Role, string> = {
  ADMIN: 'admin',
  ENGINEER: 'engineer',
  STAFF: 'staff member',
  GODOWN_MANAGER: 'godown manager',
};

/** Which people of [role] the caller may see: staff are scoped, others are admin-only. */
function roleScope(user: AuthUser, role: PersonRole): Prisma.UserWhereInput {
  return role === 'STAFF' ? staffScope(user) : { role };
}

export interface PersonSummary {
  id: string;
  role: Role;
  name: string;
  phone: string;
  email: string | null;
  employeeCode: string;
  designation: Designation | null;
  joiningDate: string | null;
  isActive: boolean;
  /** False for local labour added by an engineer: no sign-in, no photo updates. */
  appAccess: boolean;
  lastLoginAt: string | null;
  /** Engineers: their sites. */
  sites: { id: string; code: string; name: string }[];
  /** Engineers: how many staff report to them. */
  staffCount: number;
  /** Godown managers: the godowns they run. */
  godowns: { id: string; name: string }[];
  /** Staff: the first of their sites and its responsible engineer (older apps read this). */
  assignment: StaffSiteSummary | null;
  /** Staff: every site they work on, each with its responsible engineer. */
  assignments: StaffSiteSummary[];
}

export interface StaffSiteSummary {
  site: { id: string; code: string; name: string };
  engineer: { id: string; name: string };
}

export interface PersonDetail extends PersonSummary {
  mustChangePassword: boolean;
  /** Staff and engineers: the company vehicle they hold now. */
  vehicle: {
    id: string;
    code: string;
    type: VehicleType;
    registrationNo: string;
    makeModel: string;
    givenOn: string;
  } | null;
  supervisedStaff: {
    id: string;
    name: string;
    designation: Designation | null;
    site: { id: string; name: string };
  }[];
}

const PERSON_SELECT = {
  id: true,
  role: true,
  name: true,
  phone: true,
  email: true,
  employeeCode: true,
  designation: true,
  joiningDate: true,
  isActive: true,
  appAccess: true,
  lastLoginAt: true,
  mustChangePassword: true,
  engineerAssignments: {
    select: { site: { select: { id: true, code: true, name: true } } },
    orderBy: { site: { name: 'asc' } },
  },
  staffAssignments: {
    select: {
      site: { select: { id: true, code: true, name: true } },
      engineer: { select: { id: true, name: true } },
    },
    orderBy: [{ assignedAt: 'asc' }, { siteId: 'asc' }],
  },
  godownAssignments: {
    select: { godown: { select: { id: true, name: true } } },
    orderBy: { godown: { name: 'asc' } },
  },
  _count: { select: { supervisedStaff: true } },
} as const satisfies Prisma.UserSelect;

type PersonRow = Prisma.UserGetPayload<{ select: typeof PERSON_SELECT }>;

@Injectable()
export class PeopleService {
  constructor(
    private readonly prisma: PrismaService,
    private readonly assignments: AssignmentsService,
    private readonly audit: AuditService,
    private readonly config: ConfigService<Env, true>,
    private readonly vehicles: VehiclesService,
  ) {}

  async list(
    user: AuthUser,
    role: PersonRole,
    query: PeopleQueryDto,
  ): Promise<Paginated<PersonSummary>> {
    const term = query.search;
    const where: Prisma.UserWhereInput = {
      AND: [
        roleScope(user, role),
        query.status ? { isActive: query.status === 'active' } : {},
        query.designation ? { designation: query.designation } : {},
        query.siteId
          ? role === 'STAFF'
            ? { staffAssignments: { some: { siteId: query.siteId } } }
            : { engineerAssignments: { some: { siteId: query.siteId } } }
          : {},
        query.engineerId && role === 'STAFF'
          ? { staffAssignments: { some: { engineerId: query.engineerId } } }
          : {},
        query.unassigned === 'true' && role === 'STAFF'
          ? { staffAssignments: { none: {} } }
          : {},
        term
          ? {
              OR: [
                { name: contains(term) },
                { phone: contains(term) },
                { email: contains(term) },
                { employeeCode: contains(term) },
              ],
            }
          : {},
      ],
    };
    const [rows, total] = await Promise.all([
      this.prisma.user.findMany({
        where,
        select: PERSON_SELECT,
        orderBy: [{ isActive: 'desc' }, { name: 'asc' }],
        skip: query.skip,
        take: query.limit,
      }),
      this.prisma.user.count({ where }),
    ]);
    return new Paginated(rows.map(toSummary), query.page, query.limit, total);
  }

  async get(
    user: AuthUser,
    role: PersonRole,
    id: string,
  ): Promise<PersonDetail> {
    const person = await this.prisma.user.findFirst({
      where: {
        id,
        ...roleScope(user, role),
      },
      select: {
        ...PERSON_SELECT,
        supervisedStaff: {
          select: {
            staff: { select: { id: true, name: true, designation: true } },
            site: { select: { id: true, name: true } },
          },
          orderBy: { staff: { name: 'asc' } },
        },
        vehicleAssignments: {
          where: { returnedOn: null },
          select: {
            givenOn: true,
            vehicle: {
              select: {
                id: true,
                number: true,
                type: true,
                registrationNo: true,
                makeModel: true,
              },
            },
          },
        },
      },
    });
    if (!person) throw notFound(ROLE_LABEL[role]);
    const held = person.vehicleAssignments[0];
    return {
      ...toSummary(person),
      mustChangePassword: person.mustChangePassword,
      vehicle: held
        ? {
            id: held.vehicle.id,
            code: vehicleCode(held.vehicle.number),
            type: held.vehicle.type,
            registrationNo: held.vehicle.registrationNo,
            makeModel: held.vehicle.makeModel,
            givenOn: fromDbDate(held.givenOn),
          }
        : null,
      supervisedStaff: person.supervisedStaff.map((s) => ({
        ...s.staff,
        site: s.site,
      })),
    };
  }

  async createEngineer(
    actor: AuthUser,
    dto: CreateEngineerDto,
  ): Promise<{ person: PersonDetail; temporaryPassword: string }> {
    const siteIds = [...new Set(dto.siteIds ?? [])];
    if (
      siteIds.length &&
      (await this.prisma.site.count({ where: { id: { in: siteIds } } })) !==
        siteIds.length
    ) {
      throw badRequest(
        ErrorCode.VALIDATION_FAILED,
        'Choose existing sites.',
        'siteIds',
      );
    }
    const created = await this.createUser(
      actor,
      'ENGINEER',
      dto,
      siteIds.length
        ? {
            engineerAssignments: {
              create: siteIds.map((siteId) => ({
                siteId,
                assignedById: actor.id,
              })),
            },
          }
        : {},
    );
    return {
      person: await this.get(actor, 'ENGINEER', created.id),
      temporaryPassword: created.temporaryPassword,
    };
  }

  async createStaff(
    actor: AuthUser,
    dto: CreateStaffDto,
  ): Promise<{ person: PersonDetail; temporaryPassword: string }> {
    if (Boolean(dto.siteId) !== Boolean(dto.engineerId)) {
      throw badRequest(
        ErrorCode.VALIDATION_FAILED,
        'Choose both a site and an engineer, or neither.',
        'engineerId',
      );
    }
    const created = await this.createUser(actor, 'STAFF', dto, {
      designation: dto.designation,
    });
    if (dto.siteId && dto.engineerId) {
      await this.assignments.assignStaff(
        actor.id,
        created.id,
        dto.siteId,
        dto.engineerId,
      );
    }
    return {
      person: await this.get(actor, 'STAFF', created.id),
      temporaryPassword: created.temporaryPassword,
    };
  }

  /**
   * Local labour an engineer takes on for their site: a staff member with no
   * app sign-in, assigned to the site with that engineer responsible. The
   * engineer marks their day; an admin's password reset gives them the app.
   */
  async createLocalStaff(
    actor: AuthUser,
    siteId: string,
    dto: CreateLocalStaffDto,
  ): Promise<PersonDetail> {
    await this.requireEngineerOnSite(actor, siteId);
    const created = await this.createUser(
      actor,
      'STAFF',
      { name: dto.name, phone: dto.phone },
      {
        designation: dto.designation,
        appAccess: false,
        mustChangePassword: false,
      },
    );
    try {
      await this.assignments.assignStaff(
        actor.id,
        created.id,
        siteId,
        actor.id,
      );
    } catch (error) {
      // The site closed in between: don't leave someone unassigned behind.
      await this.prisma.user.delete({ where: { id: created.id } });
      throw error;
    }
    return this.get(actor, 'STAFF', created.id);
  }

  /** The engineer lets local labour go: off the site and switched off. */
  async removeLocalStaff(
    actor: AuthUser,
    siteId: string,
    staffId: string,
  ): Promise<void> {
    await this.requireEngineerOnSite(actor, siteId);
    const staff = await this.prisma.user.findFirst({
      where: {
        id: staffId,
        role: 'STAFF',
        staffAssignments: { some: { siteId } },
      },
      select: { appAccess: true },
    });
    if (!staff) throw notFound('staff member');
    if (staff.appAccess) {
      throw new AppException(
        ErrorCode.FORBIDDEN,
        'Only an admin can remove staff who use the app.',
        HttpStatus.FORBIDDEN,
      );
    }
    await this.prisma.$transaction(async (tx) => {
      await this.assignments.unassignStaff(actor.id, staffId, tx, siteId);
      // Still on another site (an admin put them there): only this site lets them go.
      if (await tx.staffAssignment.count({ where: { staffId } })) return;
      await this.vehicles.releaseHolder(actor.id, staffId, tx);
      await tx.user.update({
        where: { id: staffId },
        data: { isActive: false },
      });
      await this.audit.record(
        {
          actorId: actor.id,
          action: 'user.deactivated',
          entityType: 'User',
          entityId: staffId,
        },
        tx,
      );
    });
  }

  private async requireEngineerOnSite(
    actor: AuthUser,
    siteId: string,
  ): Promise<void> {
    const onSite = await this.prisma.engineerAssignment.findUnique({
      where: { siteId_engineerId: { siteId, engineerId: actor.id } },
      select: { siteId: true },
    });
    if (!onSite) throw notFound('site');
  }

  /** A godown manager, with the godowns they run. */
  async createGodownManager(
    actor: AuthUser,
    dto: CreateGodownManagerDto,
  ): Promise<{ person: PersonDetail; temporaryPassword: string }> {
    const godownIds = [...new Set(dto.godownIds ?? [])];
    await this.requireGodowns(godownIds);
    const created = await this.createUser(actor, 'GODOWN_MANAGER', dto, {
      godownAssignments: {
        create: godownIds.map((godownId) => ({
          godownId,
          assignedById: actor.id,
        })),
      },
    });
    return {
      person: await this.get(actor, 'GODOWN_MANAGER', created.id),
      temporaryPassword: created.temporaryPassword,
    };
  }

  /** Another admin: only admins create admins (the first one signs up). */
  async createAdmin(
    actor: AuthUser,
    dto: CreateAdminDto,
  ): Promise<{ person: PersonDetail; temporaryPassword: string }> {
    const created = await this.createUser(actor, 'ADMIN', dto, {});
    return {
      person: await this.get(actor, 'ADMIN', created.id),
      temporaryPassword: created.temporaryPassword,
    };
  }

  async update(
    actor: AuthUser,
    role: PersonRole,
    id: string,
    dto:
      | UpdateEngineerDto
      | UpdateStaffDto
      | UpdateGodownManagerDto
      | UpdateAdminDto,
  ): Promise<PersonDetail> {
    const existing = await this.prisma.user.findFirst({ where: { id, role } });
    if (!existing) throw notFound(ROLE_LABEL[role]);
    const phone = dto.phone === undefined ? undefined : requirePhone(dto.phone);
    // The lock follows the number, so a new number would lift it.
    if (
      phone !== undefined &&
      phone !== existing.phone &&
      isPasswordLocked(this.config, existing)
    )
      throw passwordLocked();
    const email = optionalEmail(dto.email);
    const employeeCode = dto.employeeCode?.trim().toUpperCase();
    await this.ensureUnique({ phone, email, employeeCode }, id);
    const godownIds =
      role === 'GODOWN_MANAGER'
        ? (dto as UpdateGodownManagerDto).godownIds
        : undefined;
    if (godownIds) await this.requireGodowns(godownIds);

    await this.prisma.user.update({
      where: { id },
      data: {
        name: dto.name?.trim(),
        phone,
        email,
        employeeCode,
        joiningDate:
          dto.joiningDate === undefined
            ? undefined
            : dto.joiningDate
              ? toDbDate(dto.joiningDate)
              : null,
        designation:
          role === 'STAFF' ? (dto as UpdateStaffDto).designation : undefined,
        ...(godownIds && {
          godownAssignments: {
            deleteMany: {},
            create: [...new Set(godownIds)].map((godownId) => ({
              godownId,
              assignedById: actor.id,
            })),
          },
        }),
      },
    });
    await this.audit.record({
      actorId: actor.id,
      action: 'user.updated',
      entityType: 'User',
      entityId: id,
      changes: JSON.parse(JSON.stringify(dto)),
    });
    return this.get(actor, role, id);
  }

  /** Deactivating ends the person's sessions and assignments; history is kept. */
  async setStatus(
    actor: AuthUser,
    role: PersonRole,
    id: string,
    isActive: boolean,
  ): Promise<PersonDetail> {
    const existing = await this.prisma.user.findFirst({ where: { id, role } });
    if (!existing) throw notFound(ROLE_LABEL[role]);
    if (!isActive && role === 'ADMIN') await this.checkAdminCanGo(actor, id);
    if (existing.isActive !== isActive) {
      await this.prisma.$transaction(async (tx) => {
        if (!isActive) {
          if (role === 'ENGINEER')
            await this.assignments.releaseEngineer(actor.id, id, tx);
          if (role === 'STAFF')
            await this.assignments.unassignStaff(actor.id, id, tx);
          if (role === 'GODOWN_MANAGER')
            await tx.godownAssignment.deleteMany({ where: { userId: id } });
          await this.vehicles.releaseHolder(actor.id, id, tx);
          await tx.authSession.updateMany({
            where: { userId: id, revokedAt: null },
            data: { revokedAt: new Date() },
          });
        }
        await tx.user.update({ where: { id }, data: { isActive } });
        await this.audit.record(
          {
            actorId: actor.id,
            action: isActive ? 'user.activated' : 'user.deactivated',
            entityType: 'User',
            entityId: id,
          },
          tx,
        );
      });
    }
    return this.get(actor, role, id);
  }

  async assignStaff(
    actor: AuthUser,
    staffId: string,
    siteId: string,
    engineerId: string,
  ): Promise<PersonDetail> {
    await this.assignments.assignStaff(actor.id, staffId, siteId, engineerId);
    return this.get(actor, 'STAFF', staffId);
  }

  /** Off one site, or off every site when siteId is left out. */
  async unassignStaff(
    actor: AuthUser,
    staffId: string,
    siteId?: string,
  ): Promise<PersonDetail> {
    if (
      !(await this.prisma.user.findFirst({
        where: { id: staffId, role: 'STAFF' },
      }))
    ) {
      throw notFound('staff member');
    }
    await this.assignments.unassignStaff(actor.id, staffId, undefined, siteId);
    return this.get(actor, 'STAFF', staffId);
  }

  private async createUser(
    actor: AuthUser,
    role: PersonRole,
    dto: {
      name: string;
      phone: string;
      email?: string | null;
      employeeCode?: string;
      joiningDate?: string | null;
    },
    extra: Partial<Prisma.UserCreateInput>,
  ): Promise<{ id: string; temporaryPassword: string }> {
    const phone = requirePhone(dto.phone);
    const email = optionalEmail(dto.email) ?? null;
    const employeeCode =
      dto.employeeCode?.trim().toUpperCase() ??
      (await nextEmployeeCode(this.prisma, role));
    await this.ensureUnique({ phone, email, employeeCode });

    // New people sign in with a temporary password and must choose their own.
    const temporaryPassword = generateTemporaryPassword();
    const user = await this.prisma.user.create({
      data: {
        role,
        name: dto.name.trim(),
        phone,
        email,
        employeeCode,
        joiningDate: dto.joiningDate ? toDbDate(dto.joiningDate) : null,
        passwordHash: await hashPassword(temporaryPassword),
        mustChangePassword: true,
        ...extra,
      },
      select: { id: true },
    });
    await this.audit.record({
      actorId: actor.id,
      action: 'user.created',
      entityType: 'User',
      entityId: user.id,
      changes: { role },
    });
    return { id: user.id, temporaryPassword };
  }

  private async requireGodowns(godownIds: readonly string[]): Promise<void> {
    const ids = [...new Set(godownIds)];
    if (
      ids.length &&
      (await this.prisma.godown.count({
        where: { id: { in: ids }, isActive: true },
      })) !== ids.length
    ) {
      throw badRequest(
        ErrorCode.VALIDATION_FAILED,
        'Choose open godowns.',
        'godownIds',
      );
    }
  }

  /** Admins can't switch themselves off, nor the last active admin. */
  private async checkAdminCanGo(actor: AuthUser, id: string): Promise<void> {
    if (id === actor.id) {
      throw badRequest(
        ErrorCode.VALIDATION_FAILED,
        "You can't deactivate your own account.",
        'isActive',
      );
    }
    const others = await this.prisma.user.count({
      where: { role: 'ADMIN', isActive: true, id: { not: id } },
    });
    if (others === 0) {
      throw badRequest(
        ErrorCode.VALIDATION_FAILED,
        'Keep at least one active admin.',
        'isActive',
      );
    }
  }

  private async ensureUnique(
    fields: { phone?: string; email?: string | null; employeeCode?: string },
    exceptId?: string,
  ): Promise<void> {
    const not = exceptId ? { id: { not: exceptId } } : {};
    const checks: [keyof typeof fields, ErrorCode, string][] = [
      [
        'phone',
        ErrorCode.PHONE_IN_USE,
        'This mobile number is already used by',
      ],
      ['email', ErrorCode.EMAIL_IN_USE, 'This e-mail is already used by'],
      [
        'employeeCode',
        ErrorCode.EMPLOYEE_CODE_IN_USE,
        'This employee ID is already used by',
      ],
    ];
    for (const [field, code, message] of checks) {
      const value = fields[field];
      if (!value) continue;
      const owner = await this.prisma.user.findFirst({
        where: { [field]: value, ...not },
        select: { name: true },
      });
      if (owner)
        throw conflict(code, `${message} ${owner.name}.`, [
          { field, message: 'already used' },
        ]);
    }
  }
}

function toSummary(row: PersonRow): PersonSummary {
  return {
    id: row.id,
    role: row.role,
    name: row.name,
    phone: row.phone,
    email: row.email,
    employeeCode: row.employeeCode,
    designation: row.designation,
    joiningDate: row.joiningDate ? fromDbDate(row.joiningDate) : null,
    isActive: row.isActive,
    appAccess: row.appAccess,
    lastLoginAt: row.lastLoginAt?.toISOString() ?? null,
    sites: row.engineerAssignments.map((a) => a.site),
    staffCount: row._count.supervisedStaff,
    godowns: row.godownAssignments.map((a) => a.godown),
    assignment: row.staffAssignments[0] ?? null,
    assignments: row.staffAssignments,
  };
}
