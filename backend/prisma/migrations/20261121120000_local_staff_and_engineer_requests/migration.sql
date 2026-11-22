-- Local labour added by engineers: on the site, but no app sign-in.
ALTER TABLE "users" ADD COLUMN "app_access" BOOLEAN NOT NULL DEFAULT true;

-- Who asked for a money or food request (staff themselves, or an engineer).
ALTER TABLE "staff_requests" ADD COLUMN "created_by" UUID;

-- Existing requests were all asked by the staff member.
UPDATE "staff_requests" SET "created_by" = "staff_id";

-- AddForeignKey
ALTER TABLE "staff_requests" ADD CONSTRAINT "staff_requests_created_by_fkey" FOREIGN KEY ("created_by") REFERENCES "users"("id") ON DELETE SET NULL ON UPDATE CASCADE;
