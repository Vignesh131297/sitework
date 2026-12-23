import { randomUUID } from 'node:crypto';
import { toDbDate } from '../src/common/time/business-time.js';
import { createSite, createUser, resetDatabase } from './support/fixtures.js';
import { createTestApp, signInAs, type TestApp } from './support/test-app.js';

// Monday 5 Oct 2026, India Standard Time.
const DAY = '2026-10-05';
const ist = (time: string, date = DAY) => new Date(`${date}T${time}:00+05:30`);

type Who = 'admin' | 'arun' | 'prakash' | 'ravi' | 'selvam';

/**
 * Arun is the engineer at ABC, where Ravi works with the app. Prakash is the
 * engineer at Villa, where Selvam works. Engineers take on local labour with no
 * app, mark their days, and ask for money and food for them or themselves;
 * admins decide what engineers ask for. Engineers see no site money.
 */
describe('Local labour and engineer requests (e2e)', () => {
  let t: TestApp;
  const auth = {} as Record<Who, string>;
  const ids = {} as Record<Who | 'abc' | 'villa', string>;

  beforeAll(async () => {
    t = await createTestApp();
  });

  afterAll(async () => {
    await t.close();
  });

  beforeEach(async () => {
    await resetDatabase(t.prisma);
    t.clock.set(ist('11:30'));
    const people = {
      admin: await createUser(t.prisma, { role: 'ADMIN', name: 'Admin' }),
      arun: await createUser(t.prisma, { role: 'ENGINEER', name: 'Arun' }),
      prakash: await createUser(t.prisma, {
        role: 'ENGINEER',
        name: 'Prakash',
      }),
      ravi: await createUser(t.prisma, { name: 'Ravi' }),
      selvam: await createUser(t.prisma, { name: 'Selvam' }),
    };
    for (const [who, user] of Object.entries(people)) {
      auth[who as Who] = await signInAs(t, user.phone);
      ids[who as Who] = user.id;
    }
    ids.abc = (
      await createSite(t.prisma, {
        name: 'ABC',
        createdById: ids.admin,
        engineerIds: [ids.arun],
        staffIds: [ids.ravi],
      })
    ).id;
    ids.villa = (
      await createSite(t.prisma, {
        name: 'Villa',
        createdById: ids.admin,
        engineerIds: [ids.prakash],
        staffIds: [ids.selvam],
      })
    ).id;
  });

  const as = (who: Who) => ({
    get: (url: string) =>
      t.http().get(`/api/v1${url}`).set('authorization', auth[who]),
    post: (url: string, body?: object) =>
      t.http().post(`/api/v1${url}`).set('authorization', auth[who]).send(body),
    put: (url: string, body?: object) =>
      t.http().put(`/api/v1${url}`).set('authorization', auth[who]).send(body),
    delete: (url: string) =>
      t.http().delete(`/api/v1${url}`).set('authorization', auth[who]),
  });

  const addLabour = (who: Who = 'arun', siteId = ids.abc, name = 'Murugan') =>
    as(who).post(`/sites/${siteId}/local-staff`, {
      name,
      phone: '9876500001',
      designation: 'HELPER',
    });

  describe('local labour', () => {
    it('is added by the engineer to their site, with no app sign-in', async () => {
      const murugan = (await addLabour().expect(201)).body.data;
      expect(murugan).toMatchObject({
        role: 'STAFF',
        name: 'Murugan',
        phone: '+919876500001',
        designation: 'HELPER',
        appAccess: false,
        mustChangePassword: false,
        assignment: {
          site: { id: ids.abc },
          engineer: { id: ids.arun },
        },
      });

      // Not on someone else's site, and only engineers use this.
      await addLabour('arun', ids.villa, 'Other').expect(404);
      await addLabour('admin', ids.abc, 'Other').expect(403);
      await addLabour('ravi', ids.abc, 'Other').expect(403);
      // The number is taken.
      await addLabour('arun', ids.abc, 'Twin').expect(409);

      // They can't sign in, nor ask for a reset code.
      await t
        .http()
        .post('/api/v1/auth/login')
        .send({ identifier: '+919876500001', password: 'anything-at-all' })
        .expect(401);

      // On the site, marked as having no app.
      const site = (await as('arun').get(`/sites/${ids.abc}`).expect(200)).body
        .data;
      expect(
        site.staff.map((s: { name: string; appAccess: boolean }) => [
          s.name,
          s.appAccess,
        ]),
      ).toEqual([
        ['Murugan', false],
        ['Ravi', true],
      ]);

      // They owe no check-in or check-out photos.
      const day = (
        await as('arun').get(`/sites/${ids.abc}/day?date=${DAY}`).expect(200)
      ).body.data;
      const theirDay = day.staff.find(
        (s: { staff: { id: string } }) => s.staff.id === murugan.id,
      );
      expect(theirDay.staff.appAccess).toBe(false);
      expect(
        theirDay.slots.map((s: { slot: string; state: string }) => [
          s.slot,
          s.state,
        ]),
      ).toEqual([
        ['CHECK_IN', 'NOT_EXPECTED'],
        ['CHECK_OUT', 'NOT_EXPECTED'],
      ]);
      expect(theirDay.notCheckedIn).toBe(true);

      // An admin's password reset gives them the app.
      const reset = (
        await as('admin')
          .post(`/users/${murugan.id}/reset-password`)
          .expect(200)
      ).body.data;
      await t
        .http()
        .post('/api/v1/auth/login')
        .send({
          identifier: '+919876500001',
          password: reset.temporaryPassword,
        })
        .expect(200);
      expect(
        (await as('admin').get(`/staff/${murugan.id}`).expect(200)).body.data
          .appAccess,
      ).toBe(true);
    });

    it('has their day marked by the engineer', async () => {
      const murugan = (await addLabour().expect(201)).body.data;
      const mark = (who: Who, body: object) =>
        as(who).put('/attendance/local', {
          staffId: murugan.id,
          date: DAY,
          ...body,
        });

      const present = (await mark('arun', { status: 'PRESENT' }).expect(200))
        .body.data;
      expect(present).toMatchObject({
        workDate: DAY,
        status: 'PRESENT',
        staff: { id: murugan.id },
        site: { id: ids.abc },
        checkInAt: ist('09:00').toISOString(),
        checkOutAt: null,
      });
      const day = (
        await as('arun').get(`/sites/${ids.abc}/day?date=${DAY}`).expect(200)
      ).body.data;
      expect(
        day.staff.find(
          (s: { staff: { id: string } }) => s.staff.id === murugan.id,
        ),
      ).toMatchObject({
        notCheckedIn: false,
        attendance: { status: 'PRESENT' },
      });

      // Marking again changes the day.
      await mark('arun', { status: 'ABSENT' }).expect(200);
      const record = await t.prisma.attendance.findUnique({
        where: {
          staffId_workDate: { staffId: murugan.id, workDate: toDbDate(DAY) },
        },
      });
      expect(record).toMatchObject({ status: 'ABSENT', checkInAt: null });

      // A past day this week; not the future, not long ago.
      await mark('arun', { status: 'HALF_DAY', date: '2026-10-01' }).expect(
        200,
      );
      await mark('arun', { status: 'PRESENT', date: '2026-10-06' }).expect(400);
      await mark('arun', { status: 'PRESENT', date: '2026-09-20' }).expect(400);
      await mark('arun', { status: 'LATE' }).expect(400);
      // Not the other site's engineer; not staff who check in with the app.
      await mark('prakash', { status: 'PRESENT' }).expect(404);
      await as('arun')
        .put('/attendance/local', {
          staffId: ids.ravi,
          date: DAY,
          status: 'PRESENT',
        })
        .expect(400);
      await mark('ravi', { status: 'PRESENT' }).expect(403);
    });

    it('is let go by the engineer; staff with the app only by an admin', async () => {
      const murugan = (await addLabour().expect(201)).body.data;
      await as('prakash')
        .delete(`/sites/${ids.abc}/local-staff/${murugan.id}`)
        .expect(404);
      await as('arun')
        .delete(`/sites/${ids.abc}/local-staff/${ids.ravi}`)
        .expect(403);
      await as('arun')
        .delete(`/sites/${ids.abc}/local-staff/${murugan.id}`)
        .expect(200);
      expect(
        await t.prisma.user.findUnique({
          where: { id: murugan.id },
          select: { isActive: true, staffAssignments: true },
        }),
      ).toEqual({ isActive: false, staffAssignments: [] });
      const site = (await as('arun').get(`/sites/${ids.abc}`).expect(200)).body
        .data;
      expect(site.staff.map((s: { name: string }) => s.name)).toEqual(['Ravi']);
    });
  });

  describe('money and food asked by engineers', () => {
    const notified = (referenceId: string) =>
      t.prisma.notification.findMany({
        where: { type: 'STAFF_REQUEST', referenceId },
        orderBy: { createdAt: 'asc' },
      });

    it('for local labour on their site: an admin decides', async () => {
      const murugan = (await addLabour().expect(201)).body.data;
      const created = (
        await as('arun')
          .post('/staff-requests', {
            requestId: randomUUID(),
            kind: 'MONEY',
            amount: '800',
            staffId: murugan.id,
          })
          .expect(201)
      ).body.data;
      expect(created).toMatchObject({
        staff: { id: murugan.id, name: 'Murugan' },
        askedBy: { id: ids.arun, name: 'Arun' },
        site: { id: ids.abc },
        status: 'PENDING',
        canApprove: false,
        canCancel: true,
      });
      const alerts = await notified(created.id);
      expect(alerts.map((n) => n.recipientId)).toEqual([ids.admin]);
      expect(alerts[0].title).toBe('Arun for Murugan asked for ₹800 advance');

      // Arun asked, so Arun doesn't decide, nor see it waiting for him.
      await as('arun')
        .post(`/staff-requests/${created.id}/approve`, {})
        .expect(403);
      const waiting = (
        await as('arun').get('/staff-requests?toReview=true').expect(200)
      ).body.data;
      expect(waiting).toEqual([]);
      // His own list has it.
      const mine = (
        await as('arun').get('/staff-requests?mine=true').expect(200)
      ).body.data;
      expect(mine.map((r: { id: string }) => r.id)).toEqual([created.id]);

      const approved = (
        await as('admin')
          .post(`/staff-requests/${created.id}/approve`, {})
          .expect(200)
      ).body.data;
      expect(approved.status).toBe('APPROVED');
      const decided = (await notified(created.id)).filter(
        (n) => n.title === '₹800 advance approved',
      );
      expect(decided.map((n) => n.recipientId).sort()).toEqual(
        [murugan.id, ids.arun].sort(),
      );
    });

    it('for staff on their site only', async () => {
      await as('arun')
        .post('/staff-requests', {
          requestId: randomUUID(),
          kind: 'FOOD',
          forDate: DAY,
          meal: 'LUNCH',
          staffId: ids.selvam,
        })
        .expect(400);
      const lunch = (
        await as('arun')
          .post('/staff-requests', {
            requestId: randomUUID(),
            kind: 'FOOD',
            forDate: DAY,
            meal: 'LUNCH',
            staffId: ids.ravi,
          })
          .expect(201)
      ).body.data;
      // Ravi sees it as his; the same meal can't be asked twice.
      expect(
        (await as('ravi').get(`/staff-requests/${lunch.id}`).expect(200)).body
          .data,
      ).toMatchObject({ askedBy: { name: 'Arun' }, canCancel: false });
      const again = await as('ravi')
        .post('/staff-requests', {
          requestId: randomUUID(),
          kind: 'FOOD',
          forDate: DAY,
          meal: 'LUNCH',
        })
        .expect(409);
      expect(again.body.message).toMatch(/^You already asked for lunch/);
      // Arun withdraws it.
      expect(
        (
          await as('arun')
            .post(`/staff-requests/${lunch.id}/cancel`)
            .expect(200)
        ).body.data.status,
      ).toBe('CANCELLED');
    });

    it('for themselves, at one of their sites', async () => {
      const ask = (body: object) =>
        as('arun').post('/staff-requests', {
          requestId: randomUUID(),
          kind: 'MONEY',
          amount: '2000',
          ...body,
        });
      await ask({ siteId: ids.villa }).expect(400);
      const own = (await ask({ siteId: ids.abc }).expect(201)).body.data;
      expect(own).toMatchObject({
        staff: { id: ids.arun, name: 'Arun' },
        askedBy: null,
        site: { id: ids.abc },
        canApprove: false,
        canCancel: true,
      });
      expect((await notified(own.id)).map((n) => n.recipientId)).toEqual([
        ids.admin,
      ]);
      // Another engineer on the site doesn't decide it either.
      await t.prisma.engineerAssignment.create({
        data: { siteId: ids.abc, engineerId: ids.prakash },
      });
      expect(
        (await as('prakash').get(`/staff-requests/${own.id}`).expect(200)).body
          .data.canApprove,
      ).toBe(false);
      await as('admin')
        .post(`/staff-requests/${own.id}/reject`, { reason: 'Not now' })
        .expect(200);
    });

    it('staff requests are still decided by the engineer', async () => {
      const ravis = (
        await as('ravi')
          .post('/staff-requests', {
            requestId: randomUUID(),
            kind: 'MONEY',
            amount: '500',
          })
          .expect(201)
      ).body.data;
      expect(ravis.askedBy).toBeNull();
      const waiting = (
        await as('arun').get('/staff-requests?toReview=true').expect(200)
      ).body.data;
      expect(waiting.map((r: { id: string }) => r.id)).toEqual([ravis.id]);
      await as('arun')
        .post(`/staff-requests/${ravis.id}/approve`, {})
        .expect(200);
    });
  });

  it('shows engineers no site money', async () => {
    const site = (await as('arun').get(`/sites/${ids.abc}`).expect(200)).body
      .data;
    expect(site).toMatchObject({ financials: null, contractAmount: null });
    const admins = (await as('admin').get(`/sites/${ids.abc}`).expect(200)).body
      .data;
    expect(admins.financials).toMatchObject({ contract: expect.any(String) });
    await as('arun').get(`/sites/${ids.abc}/money`).expect(403);
  });
});
