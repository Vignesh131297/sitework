import type { Prisma } from '../generated/prisma/client.js';

type Db = Pick<Prisma.TransactionClient, 'staffAssignment' | 'attendance'>;

export const STAFF_SITE_SELECT = {
  siteId: true,
  engineerId: true,
  assignedAt: true,
  site: {
    select: {
      id: true,
      code: true,
      name: true,
      address: true,
      latitude: true,
      longitude: true,
      geofenceRadiusM: true,
    },
  },
  engineer: { select: { id: true, name: true, phone: true } },
} as const satisfies Prisma.StaffAssignmentSelect;

export type StaffSite = Prisma.StaffAssignmentGetPayload<{
  select: typeof STAFF_SITE_SELECT;
}>;

/** Every site a labourer works on, the one they were put on first leading. */
export function staffSites(db: Db, staffId: string): Promise<StaffSite[]> {
  return db.staffAssignment.findMany({
    where: { staffId },
    select: STAFF_SITE_SELECT,
    orderBy: [{ assignedAt: 'asc' }, { siteId: 'asc' }],
  });
}

/**
 * Where one site is needed for a labourer who may be on several (a request, a
 * leave, a timed update): the site asked for, if they are on it; else the site
 * they checked in at that day; else the site they were put on first. Null when
 * they are on no site.
 */
export async function pickStaffSite(
  db: Db,
  staffId: string,
  prefer: { siteId?: string | null; workDate?: Date } = {},
): Promise<StaffSite | null> {
  const sites = await staffSites(db, staffId);
  if (sites.length === 0) return null;
  const onSite = (id: string | null | undefined) =>
    id ? sites.find((s) => s.siteId === id) : undefined;
  const asked = onSite(prefer.siteId);
  if (asked) return asked;
  if (prefer.workDate) {
    const day = await db.attendance.findUnique({
      where: { staffId_workDate: { staffId, workDate: prefer.workDate } },
      select: { siteId: true },
    });
    const checkedIn = onSite(day?.siteId);
    if (checkedIn) return checkedIn;
  }
  return sites[0];
}
