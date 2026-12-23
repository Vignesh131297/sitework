import {
  Body,
  Controller,
  Delete,
  Get,
  Param,
  Patch,
  Post,
  Put,
  Query,
} from '@nestjs/common';
import type { AuthUser } from '../auth/auth-user.js';
import { CurrentUser, Roles } from '../common/decorators/auth.decorators.js';
import { Paginated } from '../common/pagination/paginated.js';
import { ParseIdPipe } from '../common/pipes/parse-id.pipe.js';
import {
  AssignStaffDto,
  CreateAdminDto,
  CreateEngineerDto,
  CreateGodownManagerDto,
  CreateLocalStaffDto,
  CreateStaffDto,
  PeopleQueryDto,
  SetStatusDto,
  UnassignStaffQueryDto,
  UpdateAdminDto,
  UpdateEngineerDto,
  UpdateGodownManagerDto,
  UpdateStaffDto,
} from './people.dto.js';
import {
  PeopleService,
  type PersonDetail,
  type PersonSummary,
} from './people.service.js';

type Created = { person: PersonDetail; temporaryPassword: string };

@Roles('ADMIN')
@Controller('engineers')
export class EngineersController {
  constructor(private readonly people: PeopleService) {}

  @Get()
  list(
    @CurrentUser() user: AuthUser,
    @Query() query: PeopleQueryDto,
  ): Promise<Paginated<PersonSummary>> {
    return this.people.list(user, 'ENGINEER', query);
  }

  /** Returns the temporary password once; the engineer must change it at first sign-in. */
  @Post()
  create(
    @CurrentUser() actor: AuthUser,
    @Body() dto: CreateEngineerDto,
  ): Promise<Created> {
    return this.people.createEngineer(actor, dto);
  }

  @Get(':id')
  get(
    @CurrentUser() user: AuthUser,
    @Param('id', ParseIdPipe) id: string,
  ): Promise<PersonDetail> {
    return this.people.get(user, 'ENGINEER', id);
  }

  @Patch(':id')
  update(
    @CurrentUser() actor: AuthUser,
    @Param('id', ParseIdPipe) id: string,
    @Body() dto: UpdateEngineerDto,
  ): Promise<PersonDetail> {
    return this.people.update(actor, 'ENGINEER', id, dto);
  }

  @Patch(':id/status')
  setStatus(
    @CurrentUser() actor: AuthUser,
    @Param('id', ParseIdPipe) id: string,
    @Body() dto: SetStatusDto,
  ): Promise<PersonDetail> {
    return this.people.setStatus(actor, 'ENGINEER', id, dto.isActive);
  }
}

@Controller('staff')
export class StaffController {
  constructor(private readonly people: PeopleService) {}

  /** Admin: all staff. Engineer: staff on their sites. */
  @Roles('ADMIN', 'ENGINEER')
  @Get()
  list(
    @CurrentUser() user: AuthUser,
    @Query() query: PeopleQueryDto,
  ): Promise<Paginated<PersonSummary>> {
    return this.people.list(user, 'STAFF', query);
  }

  @Roles('ADMIN')
  @Post()
  create(
    @CurrentUser() actor: AuthUser,
    @Body() dto: CreateStaffDto,
  ): Promise<Created> {
    return this.people.createStaff(actor, dto);
  }

  @Roles('ADMIN', 'ENGINEER')
  @Get(':id')
  get(
    @CurrentUser() user: AuthUser,
    @Param('id', ParseIdPipe) id: string,
  ): Promise<PersonDetail> {
    return this.people.get(user, 'STAFF', id);
  }

  @Roles('ADMIN')
  @Patch(':id')
  update(
    @CurrentUser() actor: AuthUser,
    @Param('id', ParseIdPipe) id: string,
    @Body() dto: UpdateStaffDto,
  ): Promise<PersonDetail> {
    return this.people.update(actor, 'STAFF', id, dto);
  }

  @Roles('ADMIN')
  @Patch(':id/status')
  setStatus(
    @CurrentUser() actor: AuthUser,
    @Param('id', ParseIdPipe) id: string,
    @Body() dto: SetStatusDto,
  ): Promise<PersonDetail> {
    return this.people.setStatus(actor, 'STAFF', id, dto.isActive);
  }

  @Roles('ADMIN')
  @Put(':id/assignment')
  assign(
    @CurrentUser() actor: AuthUser,
    @Param('id', ParseIdPipe) id: string,
    @Body() dto: AssignStaffDto,
  ): Promise<PersonDetail> {
    return this.people.assignStaff(actor, id, dto.siteId, dto.engineerId);
  }

  @Roles('ADMIN')
  /** ?siteId= takes them off that site only; without it, off every site. */
  @Delete(':id/assignment')
  unassign(
    @CurrentUser() actor: AuthUser,
    @Param('id', ParseIdPipe) id: string,
    @Query() query: UnassignStaffQueryDto,
  ): Promise<PersonDetail> {
    return this.people.unassignStaff(actor, id, query.siteId);
  }
}

/**
 * Local labour an engineer takes on for one of their sites: no app sign-in.
 * Admins manage everyone else from /staff.
 */
@Roles('ENGINEER')
@Controller('sites/:siteId/local-staff')
export class LocalStaffController {
  constructor(private readonly people: PeopleService) {}

  @Post()
  create(
    @CurrentUser() actor: AuthUser,
    @Param('siteId', ParseIdPipe) siteId: string,
    @Body() dto: CreateLocalStaffDto,
  ): Promise<PersonDetail> {
    return this.people.createLocalStaff(actor, siteId, dto);
  }

  @Delete(':staffId')
  async remove(
    @CurrentUser() actor: AuthUser,
    @Param('siteId', ParseIdPipe) siteId: string,
    @Param('staffId', ParseIdPipe) staffId: string,
  ): Promise<null> {
    await this.people.removeLocalStaff(actor, siteId, staffId);
    return null;
  }
}

/** Godown managers: created by admins, each running one or more godowns. */
@Roles('ADMIN')
@Controller('godown-managers')
export class GodownManagersController {
  constructor(private readonly people: PeopleService) {}

  @Get()
  list(
    @CurrentUser() user: AuthUser,
    @Query() query: PeopleQueryDto,
  ): Promise<Paginated<PersonSummary>> {
    return this.people.list(user, 'GODOWN_MANAGER', query);
  }

  /** Returns the temporary password once; they must change it at first sign-in. */
  @Post()
  create(
    @CurrentUser() actor: AuthUser,
    @Body() dto: CreateGodownManagerDto,
  ): Promise<Created> {
    return this.people.createGodownManager(actor, dto);
  }

  @Get(':id')
  get(
    @CurrentUser() user: AuthUser,
    @Param('id', ParseIdPipe) id: string,
  ): Promise<PersonDetail> {
    return this.people.get(user, 'GODOWN_MANAGER', id);
  }

  @Patch(':id')
  update(
    @CurrentUser() actor: AuthUser,
    @Param('id', ParseIdPipe) id: string,
    @Body() dto: UpdateGodownManagerDto,
  ): Promise<PersonDetail> {
    return this.people.update(actor, 'GODOWN_MANAGER', id, dto);
  }

  @Patch(':id/status')
  setStatus(
    @CurrentUser() actor: AuthUser,
    @Param('id', ParseIdPipe) id: string,
    @Body() dto: SetStatusDto,
  ): Promise<PersonDetail> {
    return this.people.setStatus(actor, 'GODOWN_MANAGER', id, dto.isActive);
  }
}

/** Other admins: only admins create them (the very first one signs up). */
@Roles('ADMIN')
@Controller('admins')
export class AdminsController {
  constructor(private readonly people: PeopleService) {}

  @Get()
  list(
    @CurrentUser() user: AuthUser,
    @Query() query: PeopleQueryDto,
  ): Promise<Paginated<PersonSummary>> {
    return this.people.list(user, 'ADMIN', query);
  }

  /** Returns the temporary password once; they must change it at first sign-in. */
  @Post()
  create(
    @CurrentUser() actor: AuthUser,
    @Body() dto: CreateAdminDto,
  ): Promise<Created> {
    return this.people.createAdmin(actor, dto);
  }

  @Get(':id')
  get(
    @CurrentUser() user: AuthUser,
    @Param('id', ParseIdPipe) id: string,
  ): Promise<PersonDetail> {
    return this.people.get(user, 'ADMIN', id);
  }

  @Patch(':id')
  update(
    @CurrentUser() actor: AuthUser,
    @Param('id', ParseIdPipe) id: string,
    @Body() dto: UpdateAdminDto,
  ): Promise<PersonDetail> {
    return this.people.update(actor, 'ADMIN', id, dto);
  }

  /** Admins can't deactivate themselves or the last active admin. */
  @Patch(':id/status')
  setStatus(
    @CurrentUser() actor: AuthUser,
    @Param('id', ParseIdPipe) id: string,
    @Body() dto: SetStatusDto,
  ): Promise<PersonDetail> {
    return this.people.setStatus(actor, 'ADMIN', id, dto.isActive);
  }
}
