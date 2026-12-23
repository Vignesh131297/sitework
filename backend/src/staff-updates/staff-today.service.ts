import { Injectable } from '@nestjs/common';
import {
  AttendanceService,
  type AttendanceView,
} from '../attendance/attendance.service.js';
import type { AuthUser } from '../auth/auth-user.js';
import { businessDate } from '../common/time/business-time.js';
import { Clock } from '../common/time/clock.js';
import { PrismaService } from '../prisma/prisma.service.js';
import { SettingsService } from '../settings/settings.service.js';
import {
  DayActivityService,
  type StaffDaySlot,
} from './day-activity.service.js';
import { staffSites, type StaffSite } from '../sites/staff-sites.js';
import { slotWindows } from './slot-status.js';

export interface StaffTodaySite {
  site: {
    id: string;
    code: string;
    name: string;
    address: string;
    latitude: number | null;
    longitude: number | null;
    geofenceRadiusM: number | null;
  };
  engineer: { id: string; name: string; phone: string };
}

export interface StaffToday {
  /** Server clock; the app shows times relative to it, never to the phone's clock. */
  serverTime: string;
  date: string;
  isWorkingDay: boolean;
  holiday: string | null;
  /** The site of the current shift; before check-in, the first of their sites. */
  assignment: StaffTodaySite | null;
  /** Every site they work on; with more than one they choose at check-in. */
  assignments: StaffTodaySite[];
  /** Today's record, or last night's shift until it is checked out. */
  attendance: AttendanceView | null;
  /** SLOTS: the three timed updates. CHECK_IN_OUT: the check-in and check-out photos. */
  slots: StaffDaySlot[];
  rules: {
    photoMode: 'CHECK_IN_OUT' | 'SLOTS';
    requireCheckIn: boolean;
    allowGallery: boolean;
    locationRequired: boolean;
    fixTimeoutSeconds: number;
    maxUploadMb: number;
    offlineAcceptanceMinutes: number;
    defaultGeofenceRadiusM: number;
  };
}

/** Everything the staff home screen needs in one request. */
@Injectable()
export class StaffTodayService {
  constructor(
    private readonly prisma: PrismaService,
    private readonly settings: SettingsService,
    private readonly dayActivity: DayActivityService,
    private readonly attendance: AttendanceService,
    private readonly clock: Clock,
  ) {}

  async today(user: AuthUser, now = this.clock.now()): Promise<StaffToday> {
    const settings = await this.settings.getAll();
    const date = businessDate(now, settings.business.timeZone);
    const [sites, attendance] = await Promise.all([
      staffSites(this.prisma, user.id),
      this.attendance.today(user.id, date, now),
    ]);
    // A night shift that began yesterday is judged on its own day.
    const shiftDate = attendance?.workDate ?? date;
    const day = await this.dayActivity.forDate(
      shiftDate,
      { staffId: user.id },
      now,
    );
    const siteId = attendance?.checkInAt ? attendance.site.id : undefined;
    const current = sites.find((s) => s.siteId === siteId) ?? sites[0] ?? null;
    const slots =
      day.staff.find((d) => d.site.id === current?.siteId)?.slots ??
      day.staff[0]?.slots ??
      // Not on a site: nothing is owed (and in CHECK_IN_OUT mode nothing to show).
      (settings.updates.photoMode === 'CHECK_IN_OUT'
        ? []
        : slotWindows(date, settings)
      ).map((window) => ({
        slot: window.slot,
        state: 'NOT_EXPECTED' as const,
        start: window.start.toISOString(),
        end: window.end.toISOString(),
        closesAt: window.closesAt.toISOString(),
        update: null,
      }));
    return {
      serverTime: now.toISOString(),
      date,
      isWorkingDay: day.isWorkingDay,
      holiday: day.holiday,
      assignment: current ? toSite(current) : null,
      assignments: sites.map(toSite),
      attendance,
      slots,
      rules: {
        photoMode: settings.updates.photoMode,
        requireCheckIn: settings.updates.requireCheckIn,
        allowGallery: settings.updates.allowGallery,
        locationRequired: settings.location.required,
        fixTimeoutSeconds: settings.location.fixTimeoutSeconds,
        maxUploadMb: settings.images.maxUploadMb,
        offlineAcceptanceMinutes: settings.updates.offlineAcceptanceMinutes,
        defaultGeofenceRadiusM: settings.location.defaultGeofenceRadiusM,
      },
    };
  }
}

function toSite(row: StaffSite): StaffTodaySite {
  return { site: row.site, engineer: row.engineer };
}
