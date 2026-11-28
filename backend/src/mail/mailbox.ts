export interface Mailbox {
  name?: string;
  email: string;
}

/** Reads `Name <email@example.com>` or a bare `email@example.com`; null if neither. */
export function parseMailbox(value: string): Mailbox | null {
  const text = value.trim();
  const named = /^(.*?)\s*<([^<>\s]+@[^<>\s]+)>$/.exec(text);
  if (named) {
    const name = named[1].trim().replace(/^"(.*)"$/, '$1');
    return name ? { name, email: named[2] } : { email: named[2] };
  }
  return /^[^<>\s]+@[^<>\s]+$/.test(text) ? { email: text } : null;
}
