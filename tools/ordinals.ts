// Ukrainian ordinal words ("першої", "двадцять другою") to numbers, in any case form.
const STEMS: [string, number][] = [
  ["перш", 1], ["друг", 2], ["трет", 3], ["четверт", 4], ["п'ятнадцят", 15], ["п'ят", 5],
  ["шістнадцят", 16], ["шост", 6], ["сімнадцят", 17], ["сьом", 7], ["вісімнадцят", 18], ["восьм", 8],
  ["дев'ятнадцят", 19], ["дев'ят", 9], ["десят", 10], ["одинадцят", 11], ["дванадцят", 12],
  ["тринадцят", 13], ["чотирнадцят", 14], ["двадцят", 20], ["тридцят", 30],
];
const TENS: Record<string, number> = { "двадцять": 20, "тридцять": 30 };

/** One ordinal word, e.g. "другою" → 2. */
export const ordinalWord = (w: string): number | undefined =>
  STEMS.find(([stem]) => w.toLowerCase().startsWith(stem))?.[1];

/** A full ordinal phrase, e.g. "двадцять першої" → 21, "третю" → 3. */
export function ordinal(phrase: string): number | undefined {
  const ws = phrase.trim().toLowerCase().split(/\s+/);
  if (ws.length === 2 && ws[0]! in TENS) {
    const u = ordinalWord(ws[1]!);
    return u && u < 10 ? TENS[ws[0]!]! + u : undefined;
  }
  return ws.length === 1 ? ordinalWord(ws[0]!) : undefined;
}

export const isTens = (w: string) => w.toLowerCase() in TENS;
export const tensValue = (w: string) => TENS[w.toLowerCase()];
