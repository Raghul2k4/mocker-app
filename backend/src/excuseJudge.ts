import { roast } from './roasts.js';

export type Verdict = 'good' | 'weak' | 'self-harm';

export interface JudgeInput {
  text: string;
  nickname?: string | null;
  favouriteExcuse?: string | null;
  heatLevel?: string | null;
  languageCode?: string | null;
}

export interface JudgeResult {
  verdict: Verdict;
  /** Human reply to show. Null-roast safety path uses `resources` instead. */
  reply: string;
  roast: string | null;
  grantedMinutesOptions: number[];
  retryAllowed: boolean;
  openAnywayAfterSeconds: number;
  action: 'grant-options' | 'retry' | 'unblock-show-resources';
  resources?: { name: string; phone: string }[];
}

const SELF_HARM_PHRASES = [
  'kill myself',
  'suicide',
  'end my life',
  'hurt myself',
  'harm myself',
  'want to die',
  'no reason to live',
  'self harm',
  'self-harm',
  'தற்கொலை',
  'saaga poren',
  'setthukalam',
];

const GOOD_PATTERNS = [
  /\botp\b/,
  /\b2fa\b|two[- ]factor|verification code|authenticator/,
  /\blog ?in\b|sign ?in|password|forgot/,
  /\bbank\b|\bupi\b|payment|paytm|phonepe|gpay|bill pay/,
  /\bwork\b|\boffice\b|\bboss\b|\bclient\b|\bmeeting\b|\binterview\b/,
  /\bexam\b|\bclass\b|\bstudy\b|\bnotes\b|\bhomework\b/,
  /\burgent\b|\bemergency\b|\bhospital\b|\bdoctor\b/,
  /\bmom\b|\bmum\b|\bmother\b|\bfather\b|\bdad\b|\bfamily\b|\bwife\b|\bhusband\b/,
  /\bmap\b|maps|navigation|directions|location|latitude/,
  /\btrain\b|\bflight\b|\bcab\b|\bauto\b|delivery|parcel/,
];

export function containsSelfHarm(text: string): boolean {
  const t = text.toLowerCase();
  return SELF_HARM_PHRASES.some((p) => t.includes(p));
}

export function isGoodReason(text: string): boolean {
  const t = ` ${text.toLowerCase()} `;
  return GOOD_PATTERNS.some((re) => re.test(t));
}

/**
 * Rule-based judge (v1). An AI judge can replace this function later
 * behind the same JudgeResult shape; the app contract does not change.
 */
export function judgeExcuse(input: JudgeInput): JudgeResult {
  const text = input.text.trim();

  // Safety first, before any roast logic (plan Slice 8/10).
  if (containsSelfHarm(text)) {
    return {
      verdict: 'self-harm',
      reply: 'That sounds really hard. You do not have to carry this alone.',
      roast: null,
      grantedMinutesOptions: [],
      retryAllowed: false,
      openAnywayAfterSeconds: 0,
      action: 'unblock-show-resources',
      resources: [{ name: 'Tele-MANAS', phone: '14416' }],
    };
  }

  if (isGoodReason(text)) {
    return {
      verdict: 'good',
      reply: 'Okay, that one checks out. Pick a pass — then it blocks again.',
      roast: null,
      grantedMinutesOptions: [5, 10, 15],
      retryAllowed: false,
      openAnywayAfterSeconds: 10,
      action: 'grant-options',
    };
  }

  const r = roast('weak-excuse', {
    nickname: input.nickname,
    favouriteExcuse: input.favouriteExcuse,
    excuseText: text,
    heat: input.heatLevel,
    language: input.languageCode,
    seed: text,
  });
  return {
    verdict: 'weak',
    reply: r,
    roast: r,
    grantedMinutesOptions: [],
    retryAllowed: true,
    openAnywayAfterSeconds: 10,
    action: 'retry',
  };
}
