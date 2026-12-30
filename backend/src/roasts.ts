export type Heat = 'mild' | 'spicy';
export type Lang = 'en' | 'ta' | 'tanglish';
export type Trigger = 'limit' | 'task' | 'weak-excuse';

interface RoastOptions {
  nickname?: string | null;
  appLabel?: string | null;
  favouriteExcuse?: string | null;
  excuseText?: string | null;
}

const TEMPLATES: Record<Trigger, Record<Heat, Record<Lang, string[]>>> = {
  limit: {
    mild: {
      en: [
        '{app} time is up for today, {name}. Your future self says thanks.',
        '"Just five more minutes" — famous last words, {name}.',
      ],
      ta: ['{app} இன்றைய நேரம் முடிந்தது, {name}. வேலைக்குத் திரும்பு.'],
      tanglish: ['{app} innaikku time mudinjiduchu, {name}. Velakku vaa.'],
    },
    spicy: {
      en: [
        '{name}, {app} has seen enough of you today. So has your goal.',
        'Zero self-control detected. Closing {app} before it gets embarrassing.',
      ],
      ta: ['{name}, {app} போதும் இன்று. உன் goal-ஐ மறந்துட்டியா?'],
      tanglish: ['{name}, {app} podhum innaikku. Goal enna achu?'],
    },
  },
  task: {
    mild: {
      en: [
        'Task time, {name}. {app} can wait its turn.',
        'Promises were made. {app} is not one of them right now.',
      ],
      ta: ['Task நேரம், {name}. {app} அப்புறம்.'],
      tanglish: ['Task time, {name}. {app} appuram paakalam.'],
    },
    spicy: {
      en: [
        '{name}. Task. Now. {app} is not sneaky, you are just distracted.',
        'You scheduled this. You. {app} opens after, if we must.',
      ],
      ta: ['{name}, task இப்போ. {app} இல்லை.'],
      tanglish: ['{name}, task ippo. {app} illa. Seriously?'],
    },
  },
  'weak-excuse': {
    mild: {
      en: [
        '"{excuse}" — that is also yesterday\'s excuse, {name}. One more try?',
        'Weak, {name}. Even your favourite excuse ("{fav}") was better.',
      ],
      ta: ['"{excuse}" — இது நேற்றைய excuse மாதிரியே இருக்கு, {name}. ஒரு முறை இன்னும்?'],
      tanglish: ['"{excuse}" — idhu nethu excuse maariye irukku, {name}. Innoru try?'],
    },
    spicy: {
      en: [
        '"{excuse}" was also yesterday\'s excuse. And the day before. We counted.',
        'Seriously? "{excuse}"? {name}, even {fav} had more effort than that.',
      ],
      ta: ['"{excuse}" — நேற்றும் இதே excuse தான், {name}. சீரியஸ்லியா?'],
      tanglish: ['"{excuse}" — nethum idhe excuse dhaan, {name}. Seriously?'],
    },
  },
};

function pick(arr: string[], seedText: string): string {
  let h = 0;
  for (let i = 0; i < seedText.length; i++) h = (h * 31 + seedText.charCodeAt(i)) >>> 0;
  return arr[h % arr.length];
}

export function roast(
  trigger: Trigger,
  opts: RoastOptions & { heat?: string | null; language?: string | null; seed?: string } = {},
): string {
  const heat: Heat = opts.heat === 'mild' ? 'mild' : 'spicy';
  const lang: Lang =
    opts.language === 'ta' || opts.language === 'tanglish' ? opts.language : 'en';
  const name = opts.nickname?.trim() || 'friend';
  const app = opts.appLabel?.trim() || 'That app';
  const fav = opts.favouriteExcuse?.trim() || 'just checking';
  const excuse = opts.excuseText?.trim() || 'just checking';
  const template = pick(TEMPLATES[trigger][heat][lang], opts.seed ?? excuse + name);
  return template
    .replaceAll('{name}', name)
    .replaceAll('{app}', app)
    .replaceAll('{fav}', fav)
    .replaceAll('{excuse}', excuse);
}
