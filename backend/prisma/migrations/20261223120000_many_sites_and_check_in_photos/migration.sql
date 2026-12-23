-- A photo at check-in and at check-out replaces the three timed updates.
ALTER TYPE "TimeSlot" ADD VALUE 'CHECK_IN';
ALTER TYPE "TimeSlot" ADD VALUE 'CHECK_OUT';

-- A labourer may now work on several sites at once (one row per site).
DROP INDEX "staff_assignments_staff_id_key";
CREATE UNIQUE INDEX "staff_assignments_staff_id_site_id_key" ON "staff_assignments"("staff_id", "site_id");
