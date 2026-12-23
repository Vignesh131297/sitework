import {
  IsEnum,
  IsIn,
  IsISO8601,
  IsOptional,
  IsString,
  Length,
  Matches,
} from 'class-validator';
import { LocationDto } from '../common/location/location.dto.js';
import { PageQueryDto } from '../common/pagination/page-query.dto.js';
import { DATE_PATTERN, UUID_PATTERN } from '../common/validation/patterns.js';
import { AttendanceStatus } from '../generated/prisma/enums.js';

export class AttendanceQueryDto extends PageQueryDto {
  /** One business date (YYYY-MM-DD). */
  @IsOptional()
  @Matches(DATE_PATTERN, { message: 'date must be YYYY-MM-DD' })
  date?: string;

  @IsOptional()
  @Matches(DATE_PATTERN, { message: 'from must be YYYY-MM-DD' })
  from?: string;

  @IsOptional()
  @Matches(DATE_PATTERN, { message: 'to must be YYYY-MM-DD' })
  to?: string;

  @IsOptional()
  @Matches(UUID_PATTERN)
  siteId?: string;

  @IsOptional()
  @Matches(UUID_PATTERN)
  staffId?: string;

  @IsOptional()
  @IsEnum(AttendanceStatus)
  status?: AttendanceStatus;
}

/** Check-in: where they are, and which of their sites (needed when they have several). */
export class CheckInDto extends LocationDto {
  @IsOptional()
  @Matches(UUID_PATTERN, { message: 'siteId must be an id' })
  siteId?: string;
}

/** Admin correction of a day's record; the note says why (kept in the audit log). */
export class CorrectAttendanceDto {
  @IsOptional()
  @IsEnum(AttendanceStatus)
  status?: AttendanceStatus;

  @IsOptional()
  @IsISO8601({ strict: true })
  checkInAt?: string | null;

  @IsOptional()
  @IsISO8601({ strict: true })
  checkOutAt?: string | null;

  @IsString()
  @Length(3, 500)
  note: string;
}

/** Admin records a day for someone who could not (e.g. phone lost, on leave). */
export class MarkAttendanceDto {
  @Matches(UUID_PATTERN, { message: 'staffId must be an id' })
  staffId: string;

  @Matches(DATE_PATTERN, { message: 'date must be YYYY-MM-DD' })
  date: string;

  @IsEnum(AttendanceStatus)
  status: AttendanceStatus;

  /** Which of their sites; left out, the first one. */
  @IsOptional()
  @Matches(UUID_PATTERN, { message: 'siteId must be an id' })
  siteId?: string;

  @IsOptional()
  @IsISO8601({ strict: true })
  checkInAt?: string;

  @IsOptional()
  @IsISO8601({ strict: true })
  checkOutAt?: string;

  @IsString()
  @Length(3, 500)
  note: string;
}

/** What an engineer can record for local labour (no app) on their site. */
export const LOCAL_ATTENDANCE_STATUSES = [
  'PRESENT',
  'HALF_DAY',
  'ABSENT',
] as const;

/** An engineer records a day for local labour, who have no app to check in. */
export class MarkLocalAttendanceDto {
  @Matches(UUID_PATTERN, { message: 'staffId must be an id' })
  staffId: string;

  /** The site they worked at, when they are on several of this engineer's sites. */
  @IsOptional()
  @Matches(UUID_PATTERN, { message: 'siteId must be an id' })
  siteId?: string;

  @Matches(DATE_PATTERN, { message: 'date must be YYYY-MM-DD' })
  date: string;

  @IsIn(LOCAL_ATTENDANCE_STATUSES, {
    message: 'Choose present, half day or absent.',
  })
  status: (typeof LOCAL_ATTENDANCE_STATUSES)[number];
}
