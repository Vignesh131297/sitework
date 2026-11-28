import { Global, Logger, Module } from '@nestjs/common';
import { ConfigService } from '@nestjs/config';
import { createTransport, type Transporter } from 'nodemailer';
import type { Env } from '../config/env.js';
import { parseMailbox, type Mailbox } from './mailbox.js';

export interface MailMessage {
  to: string;
  subject: string;
  text: string;
}

/** Sends transactional e-mail. Inject this; the driver is chosen by MAIL_DRIVER. */
export abstract class MailSender {
  abstract readonly enabled: boolean;
  abstract send(message: MailMessage): Promise<void>;
}

class DisabledMailSender extends MailSender {
  readonly enabled = false;

  send(): Promise<void> {
    return Promise.reject(
      new Error('E-mail is disabled (MAIL_DRIVER=disabled).'),
    );
  }
}

/** Development: writes messages to the log instead of sending them. */
class LogMailSender extends MailSender {
  readonly enabled = true;
  private readonly logger = new Logger('Mail');

  send(message: MailMessage): Promise<void> {
    this.logger.log(`To ${message.to}: ${message.subject}\n${message.text}`);
    return Promise.resolve();
  }
}

class SmtpMailSender extends MailSender {
  readonly enabled = true;
  private readonly transport: Transporter;

  constructor(
    url: string,
    private readonly from: string,
  ) {
    super();
    this.transport = createTransport(url);
  }

  async send(message: MailMessage): Promise<void> {
    await this.transport.sendMail({ from: this.from, ...message });
  }
}

/**
 * Brevo's transactional e-mail API, over HTTPS. Works where outgoing SMTP ports
 * are blocked (e.g. Render's free plan). The sender must be verified in Brevo.
 */
export class BrevoMailSender extends MailSender {
  readonly enabled = true;
  private readonly sender: Mailbox;

  constructor(
    private readonly apiKey: string,
    from: string,
  ) {
    super();
    const sender = parseMailbox(from);
    if (!sender) throw new Error('MAIL_FROM is not an e-mail address.');
    this.sender = sender;
  }

  async send(message: MailMessage): Promise<void> {
    const response = await fetch('https://api.brevo.com/v3/smtp/email', {
      method: 'POST',
      headers: {
        'api-key': this.apiKey,
        'content-type': 'application/json',
        accept: 'application/json',
      },
      body: JSON.stringify({
        sender: this.sender,
        to: [{ email: message.to }],
        subject: message.subject,
        textContent: message.text,
      }),
      signal: AbortSignal.timeout(15_000),
    });
    if (!response.ok) {
      // Brevo's error body names the problem (e.g. an unverified sender), never the key.
      const detail = (await response.text().catch(() => '')).slice(0, 300);
      throw new Error(
        `Brevo refused the e-mail (${response.status}): ${detail}`,
      );
    }
  }
}

@Global()
@Module({
  providers: [
    {
      provide: MailSender,
      inject: [ConfigService],
      useFactory: (config: ConfigService<Env, true>): MailSender => {
        switch (config.get('MAIL_DRIVER', { infer: true })) {
          case 'log':
            return new LogMailSender();
          case 'smtp':
            return new SmtpMailSender(
              config.get('SMTP_URL', { infer: true }) ?? '',
              config.get('MAIL_FROM', { infer: true }),
            );
          case 'brevo':
            return new BrevoMailSender(
              config.get('BREVO_API_KEY', { infer: true }) ?? '',
              config.get('MAIL_FROM', { infer: true }),
            );
          default:
            return new DisabledMailSender();
        }
      },
    },
  ],
  exports: [MailSender],
})
export class MailModule {}
