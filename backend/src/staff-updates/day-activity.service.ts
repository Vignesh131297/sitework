import { Injectable } from '@nestjs/common';
import {
  addMinutes,
  toDbDate,
  zonedInstant,
} from '../common/time/business-time.js';
import type { Prisma } from '../generated/prisma/client.js';
import type {
  AttendanceStatus,
  Designation,
  ImageStatus,
  TimeSlot,
} from '../generated/prisma/enums.js';
import { PrismaService } from '../prisma/prisma.service.js';
import { staffOnLeave } from '../requests/request-common.js';
import { CalendarService } from '../settings/calendar.service.js';
import { SettingsService } from '../settings/settings.service.js';
import { slotState, slotWindows, type SlotState } from './slot-status.js';

export interface StaffDaySlot {
  slot: TimeSlot;
  state: SlotState;
  start: string;
  end: string;
  closesAt: string;
  update: {
    id: string;
    submittedAt: string;
    submittedOffline: boolean;
    imageStatus: ImageStatus;
    engineerViewedAt: string | null;
    adminViewedAt: string | null;
  } | null;
}

export interface StaffDay {
  staff: {
    id: string;
    name: string;
    phone: string;
    designation: Designation | null;
    /** False for local labour: the engineer marks their day; no photo updates. */
    appAccess: boolean;
  };
  site: { id: string; name: string };
  engineer: { id: string; name: string };
  /** Checked in at another of their sites that day (they work on several). */
  elsewhere: { id: string; name: string } | null;
  attendance: {
    status: AttendanceStatus;
    checkInAt: string | null;
    checkOutAt: string | null;
  } | null;
  /** True once the shift's late threshold has passed without a check-in. */
  notCheckedIn: boolean;
  /** Approved leave that day and not checked in: no check-in or updates expected. */
  onLeave: boolean;
  slots: StaffDaySlot[];
}

export interface DayActivity {
  date: string;
  isWorkingDay: boolean;
  holiday: string | null;
  staff: StaffDay[];
}

export interface DayTotals {
  expected: number;
  submitted: number;
  missing: number;
  pending: number;
  upcoming: number;
  notCheckedIn: number;
}

/**
 * Every assigned staff member's slots for one business date, judged by the server
 * clock. A slot is owed only by someone checked in before it closed (decision 10):
 * staff who never check in are absent, not "missing updates", and someone who
 * arrives after a window has closed could not have sent that update.
 */
@Injectable()
export class DayActivityService {
  constructor(
    private readonly prisma: PrismaService,
    private readonly settings: SettingsService,
    private readonly calendar: CalendarService,
  ) {}

  async forDate(
    date: string,
    where: Prisma.StaffAssignmentWhereInput = {},
    now: Date = new Date(),
  ): Promise<DayActivity> {
    const settings = await this.settings.getAll();
    const [isWorkingDay, holiday] = await Promise.all([
      this.calendar.isWorkingDay(date),
      this.calendar.holidayName(date),
    ]);
    const shiftPhotos = settings.updates.photoMode === 'CHECK_IN_OUT';
    const windows = shiftPhotos ? [] : slotWindows(date, settings);
    const lateAfter = addMinutes(
      zonedInstant(
        date,
        settings.attendance.shiftStart,
        settings.business.timeZone,
      ),
      settings.attendance.lateAfterMinutes,
    );

    const assignments = await this.prisma.staffAssignment.findMany({
      where: { ...where, staff: { isActive: true } },
      select: {
        staff: {
          select: {
            id: true,
            name: true,
            phone: true,
            designation: true,
            appAccess: true,
          },
        },
        site: { select: { id: true, name: true } },
        engineer: { select: { id: true, name: true } },
      },
      orderBy: [{ site: { name: 'asc' } }, { staff: { name: 'asc' } }],
    });
    const staffIds = assignments.map((a) => a.staff.id);
    const workDate = toDbDate(date);
    const [updates, attendance, leave] = await Promise.all([
      this.prisma.staffUpdate.findMany({
        where: { workDate, staffId: { in: staffIds } },
        select: {
          id: true,
          staffId: true,
          siteId: true,
          slot: true,
          submittedAt: true,
          submittedOffline: true,
          imageStatus: true,
          engineerViewedAt: true,
          adminViewedAt: true,
        },
      }),
      this.prisma.attendance.findMany({
        where: { workDate, staffId: { in: staffIds } },
        select: {
          staffId: true,
          siteId: true,
          site: { select: { id: true, name: true } },
          status: true,
          checkInAt: true,
          checkOutAt: true,
        },
      }),
      staffOnLeave(this.prisma, staffIds, date),
    ]);
    const updateByKey = new Map(
      updates.map((u) => [`${u.staffId}:${u.siteId}:${u.slot}`, u]),
    );
    const attendanceByStaff = new Map(attendance.map((a) => [a.staffId, a]));

    const staff = assignments.map((assignment): StaffDay => {
      const day = attendanceByStaff.get(assignment.staff.id);
      // One record a day: the site checked in at owns it; absence or leave shows everywhere.
      const elsewhere =
        day?.checkInAt && day.siteId !== assignment.site.id ? day.site : null;
      const record = elsewhere ? undefined : day;
      const checkedIn = Boolean(record?.checkInAt);
      // Someone on leave who turns up anyway works a normal day.
      const onLeave =
        !day?.checkInAt &&
        (day?.status === 'ON_LEAVE' || leave.has(assignment.staff.id));
      const absent = record?.status === 'ABSENT' || onLeave;
      const updateAt = (slot: TimeSlot) =>
        updateByKey.get(`${assignment.staff.id}:${assignment.site.id}:${slot}`);
      return {
        staff: assignment.staff,
        site: assignment.site,
        engineer: assignment.engineer,
        elsewhere,
        attendance: record
          ? {
              status: record.status,
              checkInAt: record.checkInAt?.toISOString() ?? null,
              checkOutAt: record.checkOutAt?.toISOString() ?? null,
            }
          : null,
        notCheckedIn:
          isWorkingDay && !day?.checkInAt && !onLeave && now > lateAfter,
        onLeave,
        slots: shiftPhotos
          ? shiftPhotoSlots({
              date,
              zone: settings.business.timeZone,
              checkInAt: record?.checkInAt ?? null,
              checkOutAt: record?.checkOutAt ?? null,
              owed:
                isWorkingDay &&
                assignment.staff.appAccess &&
                !absent &&
                !elsewhere,
              update: updateAt,
              now,
            })
          : windows.map((window) => {
              const update = updateAt(window.slot);
              const checkedInInTime = record?.checkInAt
                ? record.checkInAt <= window.closesAt
                : false;
              // Local labour has no app, so owes no photo updates.
              const expected =
                isWorkingDay &&
                assignment.staff.appAccess &&
                !absent &&
                !elsewhere &&
                (!settings.updates.requireCheckIn ||
                  checkedInInTime ||
                  (!checkedIn && now <= window.closesAt));
              return {
                slot: window.slot,
                state: slotState({
                  window,
                  submitted: Boolean(update),
                  expected,
                  now,
                }),
                start: window.start.toISOString(),
                end: window.end.toISOString(),
                closesAt: window.closesAt.toISOString(),
                update: update ? updateRef(update) : null,
              };
            }),
      };
    });
    return { date, isWorkingDay, holiday, staff };
  }
}

/** After this long without the check-in or check-out photo, it shows as missing. */
const SHIFT_PHOTO_GRACE_MINUTES = 30;

interface UpdateRow {
  id: string;
  submittedAt: Date;
  submittedOffline: boolean;
  imageStatus: ImageStatus;
  engineerViewedAt: Date | null;
  adminViewedAt: Date | null;
}

function updateRef(update: UpdateRow): NonNullable<StaffDaySlot['update']> {
  return {
    id: update.id,
    submittedAt: update.submittedAt.toISOString(),
    submittedOffline: update.submittedOffline,
    imageStatus: update.imageStatus,
    engineerViewedAt: update.engineerViewedAt?.toISOString() ?? null,
    adminViewedAt: update.adminViewedAt?.toISOString() ?? null,
  };
}

/**
 * CHECK_IN_OUT mode: two photos, taken at check-in and at check-out, with no
 * window. Owed once the check-in (or check-out) happened; pending for a short
 * while (it may still be uploading), then missing. start, end and closesAt are
 * the moment of the check-in or check-out (midnight before it happens).
 */
function shiftPhotoSlots(input: {
  date: string;
  zone: string;
  checkInAt: Date | null;
  checkOutAt: Date | null;
  owed: boolean;
  update: (slot: TimeSlot) => UpdateRow | undefined;
  now: Date;
}): StaffDaySlot[] {
  const dayStart = zonedInstant(input.date, '00:00', input.zone);
  return (['CHECK_IN', 'CHECK_OUT'] as const).map((slot) => {
    const at = slot === 'CHECK_IN' ? input.checkInAt : input.checkOutAt;
    const update = input.update(slot);
    const state: SlotState = update
      ? 'SUBMITTED'
      : !input.owed
        ? 'NOT_EXPECTED'
        : !at
          ? 'UPCOMING'
          : input.now <= addMinutes(at, SHIFT_PHOTO_GRACE_MINUTES)
            ? 'PENDING'
            : 'MISSING';
    const moment = (at ?? dayStart).toISOString();
    return {
      slot,
      state,
      start: moment,
      end: moment,
      closesAt: moment,
      update: update ? updateRef(update) : null,
    };
  });
}

export function dayTotals(staff: StaffDay[]): DayTotals {
  const totals: DayTotals = {
    expected: 0,
    submitted: 0,
    missing: 0,
    pending: 0,
    upcoming: 0,
    notCheckedIn: 0,
  };
  // Someone on several sites is listed under each, but counts once.
  const notCheckedIn = new Set<string>();
  for (const person of staff) {
    if (person.notCheckedIn) notCheckedIn.add(person.staff.id);
    for (const slot of person.slots) {
      if (slot.state === 'NOT_EXPECTED') continue;
      totals.expected += 1;
      if (slot.state === 'SUBMITTED') totals.submitted += 1;
      if (slot.state === 'MISSING') totals.missing += 1;
      if (slot.state === 'PENDING') totals.pending += 1;
      if (slot.state === 'UPCOMING') totals.upcoming += 1;
    }
  }
  totals.notCheckedIn = notCheckedIn.size;
  return totals;
}
