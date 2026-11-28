import { BrevoMailSender } from './mail.module.js';
import { parseMailbox } from './mailbox.js';

describe('parseMailbox', () => {
  it('reads a named or bare address', () => {
    expect(parseMailbox('COLLET VENTURES <office@gmail.com>')).toEqual({
      name: 'COLLET VENTURES',
      email: 'office@gmail.com',
    });
    expect(parseMailbox('"Site Work" <a@b.in>')).toEqual({
      name: 'Site Work',
      email: 'a@b.in',
    });
    expect(parseMailbox(' a@b.in ')).toEqual({ email: 'a@b.in' });
    expect(parseMailbox('<a@b.in>')).toEqual({ email: 'a@b.in' });
  });

  it('rejects anything else', () => {
    expect(parseMailbox('')).toBeNull();
    expect(parseMailbox('Company')).toBeNull();
    expect(parseMailbox('Company <not-an-address>')).toBeNull();
  });
});

describe('BrevoMailSender', () => {
  const sent: { url: string; init: RequestInit }[] = [];
  let reply: Response;

  beforeEach(() => {
    sent.length = 0;
    reply = new Response('{"messageId":"<1@brevo>"}', { status: 201 });
    vi.stubGlobal('fetch', (url: string, init: RequestInit) => {
      sent.push({ url, init });
      return Promise.resolve(reply);
    });
  });

  afterEach(() => {
    vi.unstubAllGlobals();
  });

  it('sends a plain-text e-mail from the configured sender', async () => {
    const mail = new BrevoMailSender(
      'xkeysib-secret',
      'COLLET VENTURES <office@gmail.com>',
    );
    await mail.send({ to: 'arun@x.in', subject: 'Code', text: 'Your code' });

    expect(sent).toHaveLength(1);
    expect(sent[0].url).toBe('https://api.brevo.com/v3/smtp/email');
    expect(sent[0].init.method).toBe('POST');
    expect(sent[0].init.headers).toMatchObject({ 'api-key': 'xkeysib-secret' });
    expect(JSON.parse(sent[0].init.body as string)).toEqual({
      sender: { name: 'COLLET VENTURES', email: 'office@gmail.com' },
      to: [{ email: 'arun@x.in' }],
      subject: 'Code',
      textContent: 'Your code',
    });
  });

  it("fails with Brevo's reason, never the key", async () => {
    reply = new Response(
      '{"code":"unauthorized","message":"Sender not valid"}',
      {
        status: 400,
      },
    );
    const mail = new BrevoMailSender('xkeysib-secret', 'office@gmail.com');
    const error = await mail
      .send({ to: 'a@b.in', subject: 's', text: 't' })
      .then(
        () => null,
        (e: unknown) => e as Error,
      );

    expect(error?.message).toMatch(/400[\s\S]*Sender not valid/);
    expect(error?.message).not.toContain('xkeysib-secret');
  });
});
