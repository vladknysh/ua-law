// Penalty ladders: does a more serious form of an offence ever carry a lighter penalty than the form it builds on?
// Reads the Code of Administrative Offences (KUpAP, 8073-10) and the Criminal Code (KK, 2341-14) from the local
// archive (build/ogd), extracts every sanction of every part, finds the parts that refer back to an earlier part
// ("Ті самі дії, вчинені повторно …", "Дії, передбачені частиною першою цієї статті, …") and compares the two.
//   node tools/penalties.ts           extract, check, write build/penalties.json and UaLaw/Rules/Penalties.lean
//   node tools/penalties.ts --check   quote check: every item in Penalties.lean against the archive
// Notes and the hand review of every flag: docs/penalties-notes.md.
import { readFileSync, writeFileSync } from "node:fs";
import { loadAct } from "./rada.ts";
import { readArchived } from "./html.ts";
import { showNo } from "./corpus.ts";

// ---------------------------------------------------------------------------------------------------------------
// Numerals. Ukrainian cardinals in any case ("двохсот", "двісті", "двомастами"), digits ("0,5", "1000").
// Matched on text whose apostrophes are folded to "'" (one character for one, so offsets stay valid).

export const fold = (s: string) => s.replace(/[’ʼ`]/g, "'").replace(/\u00a0/g, " ").replace(/\bC(?=[а-яіїє])/g, "С");

/** Stem → value, longest stems first so "п'ятнадцят" wins over "п'ят". */
const STEMS: [string, number][] = ([
  ["одинадцят", 11], ["дванадцят", 12], ["тринадцят", 13], ["чотирнадцят", 14], ["п'ятнадцят", 15], ["шістнадцят", 16],
  ["сімнадцят", 17], ["вісімнадцят", 18], ["дев'ятнадцят", 19],
  ["двадцят", 20], ["тридцят", 30], ["сорок", 40], ["п'ятдесят", 50], ["п'ятидесят", 50], ["шістдесят", 60],
  ["сімдесят", 70], ["вісімдесят", 80], ["дев'яност", 90],
  ["двісті", 200], ["двохсот", 200], ["двомаст", 200], ["триста", 300], ["трьохсот", 300], ["чотириста", 400],
  ["чотирьохсот", 400], ["п'ятсот", 500], ["п'ятисот", 500], ["шістсот", 600], ["шестисот", 600], ["сімсот", 700],
  ["семисот", 700], ["вісімсот", 800], ["восьмисот", 800], ["дев'ятсот", 900], ["дев'ятисот", 900],
  ["ст", 100], ["один", 1], ["одн", 1], ["дв", 2], ["тр", 3], ["чотир", 4], ["п'ят", 5], ["шіст", 6], ["шест", 6], ["сім", 7],
  ["сем", 7], ["вісім", 8], ["вось", 8], ["дев'ят", 9], ["десят", 10],
] as [string, number][]);

/** A numeral: number words separated by single spaces. Validated word by word in `value`. */
const NUMWORD = `(?:\\d+(?:,\\d+)?|тисяч[а-яіїє]*|${STEMS.map(([s]) => s).sort((a, b) => b.length - a.length).map((s) => `${s}[а-яіїє']*`).join("|")})`;
export const NUM = `${NUMWORD}(?: +${NUMWORD})*`;

/** The value of one number word, or undefined when it is not one ("сторона" starts with "ст"). */
function wordValue(w: string): number | "k" | undefined {
  if (/^\d+(?:,\d+)?$/.test(w)) return Number(w.replace(",", "."));
  if (/^тисяч(?:а|і|у|е|ею|и|ами)?$/.test(w)) return "k";
  for (const [s, v] of [...STEMS].sort((a, b) => b[0].length - a[0].length)) {
    if (!w.startsWith(s)) continue;
    const rest = w.slice(s.length);
    const ok = v >= 200 ? rest === "" || /^(?:ам|ами|ах)$/.test(rest) && s === "двомаст"
      : v === 100 ? /^(?:о|а)$/.test(rest)
      : s === "один" ? /^(?:|ом)$/.test(rest)
      : v === 1 ? /^(?:ого|ієї|а|у|ин|ій|ім|ому|е|ією|ним|ну|ного|ної|ному)$/.test(rest)
      : v === 2 ? /^(?:а|і|ох|ом|ома|ум)$/.test(rest)
      : v === 3 ? /^(?:и|ьох|ьом|ьома)$/.test(rest)
      : v === 4 ? /^(?:и|ьох|ьом|ьма)$/.test(rest)
      : v === 40 ? /^(?:|а)$/.test(rest)
      : v === 90 ? /^(?:о|а)$/.test(rest)
      : v === 7 && s === "сім" ? /^(?:|и|ома)$/.test(rest)
      : v === 8 && s === "вісім" ? /^(?:|ох|ома)$/.test(rest)
      : v === 8 && s === "вось" ? /^(?:ми|ми)$/.test(rest)
      : /десят$/.test(s) && s !== "десят" ? /^(?:|и|ьох|ьом|ьма|ома|ьома|ому)$/.test(rest)
      : /^(?:ь|и|ьох|ьом|ьма|ома|ьома|ому)$/.test(rest);
    if (ok) return v;
  }
  return undefined;
}

/** Value of a numeral ("однієї тисячі чотирьохсот" = 1400), or undefined if any word is not a number word. */
export function value(text: string): number | undefined {
  let total = 0, cur = 0;
  for (const w of text.split(/ +/)) {
    const v = wordValue(w);
    if (v === undefined) return undefined;
    if (v === "k") { total += (cur || 1) * 1000; cur = 0; } else cur += v;
  }
  return total + cur;
}
/** An exact amount ("у розмірі двохсот"): the regex may have taken words before the numeral ("строк"); drop them. */
function exact(text: string): [number, number, boolean] | undefined {
  const ws = text.split(/ +/);
  for (let i = 0; i < ws.length; i++) { const v = value(ws.slice(i).join(" ")); if (v !== undefined) return [v, v, false]; }
  return undefined;
}
const hasThousand = (t: string) => / ?тисяч/.test(t);

/** "від однієї до двох тисяч" is 1,000 to 2,000: a bare low end takes the high end's "тисяч" when it is smaller
 * than the count of thousands. Returns [lo, hi, elided]. */
export function range(loText: string | undefined, hiText: string): [number, number, boolean] | undefined {
  const hi = value(hiText);
  if (hi === undefined) return undefined;
  if (loText === undefined) return [0, hi, false];
  let lo = value(loText);
  if (lo === undefined) return undefined;
  const elided = hasThousand(hiText) && !hasThousand(loText) && lo * 1000 <= hi;
  if (elided) lo *= 1000;
  return [lo, hi, elided];
}

// ---------------------------------------------------------------------------------------------------------------
// Sanctions.

/** Kinds of sanction. KUpAP art. 24 (#n113 to #n2788) lists them, read here as mildest first; KK art. 51 (#n229 to #n240) likewise.
 * `rank` follows those lists within each code; it is used only to say whether a kind that disappears from the
 * aggravated part was replaced by a heavier one. */
export const KINDS = {
  // KUpAP art. 24
  warning: 1, fine: 2, paidSeizure: 3, confiscation: 4, deprivation: 5, officeBan: 5, lobbyBan: 5,
  communityWork: 6, correctionalWork: 7, publicWork: 8, arrest: 9, guardhouse: 10,
  // KK art. 51 (fine, officeBan, communityWork, correctionalWork, arrest, confiscation shared by name)
  serviceRestriction: 7, probation: 8, restraint: 9, disciplinary: 10, prison: 11, life: 12,
} as const;
export type Kind = keyof typeof KINDS;
/** Units: fines in tenths of НМДГ (0,5 НМДГ exists), a multiple of a price ("у десятикратному розмірі вартості
 * проїзду"), durations in hours, days or months (years × 12). `none` for a kind without a quantity. */
export type Unit = "none" | "nmdg10" | "multiple" | "hours" | "days" | "months";
/** Whom a fine is on, when the sanction names several ("на громадян … і на посадових осіб …"). */
export type Who = "any" | "citizens" | "officials" | "entrepreneurs" | "legal";
export type Item = {
  kind: Kind; lo: number; hi: number; unit: Unit; who: Who; optional: boolean;
  /** Paragraph and the exact words the numbers come from (or the kind's own word when it has no quantity). */
  anchor: string; quote: string; elided?: boolean; same?: boolean;
};

const KIND_RE: [Kind, RegExp][] = [
  ["life", /довічн[а-яіїє]* позбавлен[а-яіїє]* волі/g],
  ["prison", /позбавлен[а-яіїє]* волі/g],
  ["restraint", /обмеженн[а-яіїє]* волі/g],
  ["probation", /пробаційн[а-яіїє]* нагляд[а-яіїє]*/g],
  ["disciplinary", /триманн[а-яіїє]* (?:у|в) дисциплінарн[а-яіїє]* батальйон[а-яіїє]*/g],
  ["guardhouse", /арешт[а-яіїє]* з утриманням на гауптвахті/g],
  ["arrest", /(?:адміністративн[а-яіїє]* )?арешт(?:ом|у)?(?![а-яіїє])/g],
  ["officeBan", /позбавленн[а-яіїє]* права обіймати/g],
  ["deprivation", /позбавленн[а-яіїє]* (?:спеціального )?права (?!обіймати)[а-яіїє']+/g],
  ["lobbyBan", /заборон[а-яіїє]* здійснення лобіювання/g],
  ["communityWork", /громадськ[а-яіїє]+ роб[оі]т[а-яіїє]*/g],
  ["correctionalWork", /виправн[а-яіїє]+ роб[оі]т[а-яіїє]*/g],
  ["publicWork", /суспільно корисн[а-яіїє]+ роб[оі]т[а-яіїє]*/g],
  ["serviceRestriction", /службов[а-яіїє]+ обмеженн[а-яіїє]*/g],
  ["fine", /штраф[а-яіїє]*/g],
  ["warning", /попередженн[а-яіїє]*/g],
  ["confiscation", /конфіскаці[а-яіїє]*/g],
  ["paidSeizure", /оплатн[а-яіїє]+ вилученн[а-яіїє]*/g],
];

const NMDG = `неоподатковуван[а-яіїє]* мінімум[а-яіїє]*`;
const FINE_AMOUNT = new RegExp(`(?:від +(${NUM}) +до +(${NUM})|до +(${NUM})|(${NUM})) +${NMDG}`, "g");
const MULTIPLE = /([а-яіїє']+)кратному розмірі (?:від )?вартості ([а-яіїє' ]+?)(?=[,.;]| з | або |$)/g;
const DUR_UNIT = `(годин[а-яіїє]*|діб|доби|дня|днів|місяц[а-яіїє]*|рок[а-яіїє]*|років|рік)`;
const DURATION = new RegExp(`(?:від +(${NUM})(?: +${DUR_UNIT})? +до +(${NUM})|до +(${NUM})|(${NUM})) +${DUR_UNIT}(?![а-яіїє])`);
const SAME_TERM = /на той самий строк|на той же строк/;

const MULT: Record<string, number> = { "дво": 2, "три": 3, "п'яти": 5, "десяти": 10, "двадцяти": 20, "тридцяти": 30, "п'ятдесяти": 50, "сто": 100 };
const durUnit = (u: string): ["hours" | "days" | "months", number] =>
  /^годин/.test(u) ? ["hours", 1] : /^(?:діб|доби|дня|днів)/.test(u) ? ["days", 1] : /^місяц/.test(u) ? ["months", 1] : ["months", 12];

function whoOf(s: string): Who {
  if (/юридичн/.test(s)) return "legal";
  if (/посадов|керівник/.test(s)) return "officials";
  if (/підприєм|суб'єкт/.test(s)) return "entrepreneurs";
  if (/громадян|водії|водія|працівник|фізичн/.test(s)) return "citizens";
  return "any";
}

/** One sanction text (several paragraphs joined by "\n") into items. `src` maps offsets back to paragraphs. */
export function parseSanction(text: string, src: { anchor: string; start: number; orig: string }[]): Item[] {
  const t = fold(text).toLowerCase();
  const where = (i: number) => src.findLast((s) => s.start <= i)!;
  const quoteAt = (i: number, len: number) => { const s = where(i); return { anchor: s.anchor, quote: s.orig.slice(i - s.start, i - s.start + len) }; };
  // Kind keywords, earliest first; a match inside an earlier, longer match ("позбавлення волі" in "довічне
  // позбавлення волі") is dropped.
  const hits: { kind: Kind; at: number; end: number }[] = [];
  for (const [kind, re] of KIND_RE)
    for (const m of t.matchAll(re)) {
      const at = m.index!, end = at + m[0].length;
      if (!hits.some((h) => at < h.end && end > h.at)) hits.push({ kind, at, end });
    }
  hits.sort((a, b) => a.at - b.at);
  const items: Item[] = [];
  let lastTerm: Item | undefined;
  hits.forEach((h, k) => {
    const segEnd = Math.min(hits[k + 1]?.at ?? t.length, t.indexOf("\n", h.end) < 0 ? t.length : t.indexOf("\n", h.end));
    const seg = t.slice(h.end, segEnd);
    // "з конфіскацією … або без такої", "з оплатним вилученням … чи без такого": the court may leave it out.
    const optional = /без так(?:ої|ого)|чи без/.test(t.slice(h.end, hits[k + 2]?.at ?? t.length).slice(0, 400)) && ["confiscation", "paidSeizure", "deprivation", "officeBan"].includes(h.kind);
    const base = { kind: h.kind, who: "any" as Who, optional };
    // Fines are read below, over the whole sanction: a second payer's amount often comes after another kind
    // ("штрафу на громадян від … з конфіскацією … і на посадових осіб - від …").
    if (h.kind === "fine") return;
    if (["warning", "confiscation", "paidSeizure", "life"].includes(h.kind)) {
      items.push({ ...base, lo: 0, hi: 0, unit: "none", ...quoteAt(h.at, h.end - h.at) });
      return;
    }
    // A kind with a term: the first duration in its segment, or "на той самий строк" (the previous term).
    const same = seg.match(SAME_TERM);
    const m = seg.match(DURATION);
    if (same && (!m || same.index! < m.index!) && lastTerm) {
      const it: Item = { ...base, lo: lastTerm.lo, hi: lastTerm.hi, unit: lastTerm.unit, same: true, ...quoteAt(h.end + same.index!, same[0].length) };
      items.push(it); lastTerm = it; return;
    }
    if (m) {
      const [unit, f] = durUnit(m[6]!);
      // "від трьох місяців до одного року": the low end may carry its own unit.
      const loF = m[2] ? durUnit(m[2])[1] : f;
      const r = m[1] !== undefined ? range(m[1], m[3]!) : m[4] !== undefined ? range(undefined, m[4]) : exact(m[5]!);
      if (r) {
        const it: Item = { ...base, lo: Math.round(r[0] * loF), hi: Math.round(r[1] * f), unit, ...quoteAt(h.end + m.index!, m[0].length), ...(r[2] ? { elided: true } : {}) };
        items.push(it); lastTerm = it; return;
      }
    }
    items.push({ ...base, lo: 0, hi: 0, unit: "none", ...quoteAt(h.at, h.end - h.at) });
  });
  // Fines: every amount in НМДГ, or a multiple of a price, after the first "штраф". The payer is the last
  // "на <payer>" between the previous amount and this one ("на громадян", "на посадових осіб").
  const first = hits.find((h) => h.kind === "fine");
  if (first) {
    const fines: Item[] = [];
    let from = first.at;
    const found = (re: RegExp, unit: "nmdg10" | "multiple") => [...t.slice(first.at).matchAll(re)].map((m) => ({ m, at: first.at + m.index!, unit }));
    const amounts = [...found(FINE_AMOUNT, "nmdg10"), ...found(MULTIPLE, "multiple")].sort((a, b) => a.at - b.at);
    for (const { m, at, unit } of amounts) {
      const r: [number, number, boolean] | undefined = unit === "multiple" ? (MULT[m[1]!] === undefined ? undefined : [MULT[m[1]!]!, MULT[m[1]!]!, false])
        : m[1] !== undefined ? range(m[1], m[2]!) : m[3] !== undefined ? range(undefined, m[3]) : exact(m[4]!);
      if (!r) continue;
      const payer = [...t.slice(from, at).matchAll(/(?:^|[ ,])на ((?:посадов|юридичн|фізичн|громадян|водії|водія|працівник|керівник|суб'єкт|інших|осіб|особу)[^-]*)/g)].at(-1)?.[1] ?? "";
      from = at + m[0].length;
      const scale = unit === "nmdg10" ? 10 : 1;
      fines.push({ kind: "fine", who: whoOf(payer), optional: false, lo: Math.round(r[0] * scale), hi: Math.round(r[1] * scale), unit, ...quoteAt(at, m[0].length), ...(r[2] ? { elided: true } : {}) });
    }
    if (!fines.length) fines.push({ kind: "fine", who: "any", optional: false, lo: 0, hi: 0, unit: "none", ...quoteAt(first.at, first.end - first.at) });
    items.push(...fines);
  }
  return items;
}

// ---------------------------------------------------------------------------------------------------------------
// Parts and the parts they refer back to.

const ORD: Record<string, number> = {
  перш: 1, друг: 2, трет: 3, четверт: 4, "п'ят": 5, шост: 6, сьом: 7, восьм: 8, "дев'ят": 9, десят: 10, одинадцят: 11,
  дванадцят: 12, тринадцят: 13, чотирнадцят: 14, "п'ятнадцят": 15, шістнадцят: 16, сімнадцят: 17, вісімнадцят: 18,
  "дев'ятнадцят": 19, двадцят: 20,
};
const ordinal = (w: string) => Object.entries(ORD).sort((a, b) => b[0].length - a[0].length).find(([s]) => w.startsWith(s) && /(?:а|ої|ою|ій|у)$/.test(w))?.[1];

export type RefKind = "explicit" | "same" | "repeat" | "named";
const L = "а-яіїєґ'";
const OFFENCE = `(?:дія|дії|дій|діяння|діянь|порушення|порушень|правопорушення|правопорушень|вчинення)`;
const EXPLICIT = new RegExp(`${OFFENCE},? (?:які |що )?(?:передбачен|зазначен|вказан)[${L}]* (?:у |в )?частин[${L}]* `, "g");

const SAME = /^(?:ті|такі) (?:самі|ж) |^(?:та|те|той) (?:сама|саме|самий|ж) |^така (?:сама|ж) |^таке (?:саме|ж) /;

/** "Дії, передбачені частиною першою [або другою | - третьою] [цієї статті | ,]" → the parts named, or undefined when
 * the words after the list name another article ("частиною першою статті 402 цього Кодексу"). */
function explicitParts(d: string): number[] | undefined {
  for (const m of d.matchAll(EXPLICIT)) {
    // The reference must name the offence itself: at the start ("Дії, передбачені …", "Повторне протягом року
    // вчинення порушення, передбаченого …") or inside a "Ті самі дії, вчинені особою, яку … піддано стягненню за
    // порушення, передбачене …". "Погроза вчинення дій, передбачених частиною першою" (KK 444) is another offence,
    // and "крім порушення, передбаченого частиною шостою" excludes that part.
    const before = d.slice(0, m.index!);
    if (!SAME.test(d) && !/^(?:повторн[^ ]* (?:протягом року )?)?(?:вчинення )?(?:будь-як[^ ]* з |одного з |одн[^ ]* з )?$/.test(before)) continue;
    const words = d.slice(m.index! + m[0].length).split(" ");
    const out: number[] = [];
    let prev: number | undefined, dash = false, k = 0;
    for (; k < words.length; k++) {
      const w = words[k]!.replace(/,$/, "");
      const n = ordinal(w);
      if (n !== undefined) {
        if (dash && prev !== undefined) for (let x = prev + 1; x < n; x++) out.push(x);
        out.push(n); prev = n; dash = false;
      } else if (w === "-" || w === "–") dash = true;
      else if (!["або", "і", "та", "чи"].includes(w)) break;
      // A comma ends the list unless another part follows ("частинами першою, другою або третьою").
      const next = words[k + 1]?.replace(/,$/, "") ?? "";
      if (words[k]!.endsWith(",") && ordinal(next) === undefined && !["або", "і", "та", "чи"].includes(next)) { k++; break; }
    }
    const rest = words.slice(k).join(" ");
    if (out.length && !/^статті \d/.test(rest)) return out;
  }
  return undefined;
}

/** The parts a disposition refers back to, and how. `first` is the article's first live part's disposition. */
function refersTo(disp: string, prev: number | undefined, first: string | undefined, kk: boolean): { to: number[]; kind: RefKind } | undefined {
  // KK numbers its parts ("2. Ті самі дії …").
  const d = fold(disp).toLowerCase().replace(/^\d+(?:\^\d+)?\. /, "");
  const to = explicitParts(d);
  if (to) return { to, kind: "explicit" };
  if (prev === undefined) return undefined;
  if (SAME.test(d)) return { to: [prev], kind: "same" };
  if (/^повторн/.test(d)) return { to: [prev], kind: "repeat" };
  // KK: "Крадіжка, вчинена повторно …" after "Таємне викрадення чужого майна (крадіжка) -": the offence named
  // again by a word of part 1, then qualified. Compared with part 1.
  if (kk && first) {
    const w = d.match(new RegExp(`^([${L}]{5,})(?: [${L}()-]+){0,12}, (?:вчинен|поєднан|що |якщо |які |який |яка |скоєн)`))?.[1];
    if (w && new RegExp(`(?:^|[^${L}])${w}(?![${L}])`).test(fold(first).toLowerCase().replace(/^\d+\. /, ""))) return { to: [1], kind: "named" };
  }
  return undefined;
}

export type PartRow = {
  code: "KUpAP" | "KK"; art: string; part: number; anchor: string; sanctionAnchor: string;
  disposition: string; sanction: string; items: Item[];
};
export type Ladder = { id: string; code: "KUpAP" | "KK"; art: string; from: number; to: number; refKind: RefKind; problems: string[] };

// "не тягнуть за собою кримінальну відповідальність" (KUpAP art. 15) is not a sanction.
const SANCTION = /(?:^|[ -])(?<!не )(тягн(?:е|уть) за собою|кара(?:ється|ються))(?![а-яіїє])/;

async function readCode(code: "KUpAP" | "KK", nreg: string) {
  const { act, whereOf } = await loadAct(code, nreg, true);
  const orig = new Map(readArchived(nreg)!.lines.map((l) => [l.anchor, l.text]));
  const parts: PartRow[] = [];
  const ladders: { code: "KUpAP" | "KK"; art: string; from: number; to: number; refKind: RefKind }[] = [];
  let read = 0, partsRead = 0;
  for (const a of act.arts) {
    if (a.excluded) continue;
    read++;
    const art = showNo(a.no).replace(/-/g, "^");
    const ws = whereOf.get(showNo(a.no))!;
    const live: PartRow[] = [];
    for (const p of a.parts) {
      if (p.excluded) continue;
      partsRead++;
      // The part's paragraphs; editorial notes ("{…}") are not text.
      const ls = p.lines.map((n) => ({ text: a.lines[n - 1]!, anchor: ws[n - 1]! })).filter((l) => !l.text.startsWith("{") && orig.has(l.anchor));
      const k = ls.findIndex((l) => SANCTION.test(fold(l.text)));
      if (k < 0) continue;
      const sm = fold(ls[k]!.text).match(SANCTION)!;
      const cut = sm.index! + sm[0].indexOf(sm[1]!);
      const disposition = [...ls.slice(0, k).map((l) => l.text), ls[k]!.text.slice(0, cut)].join(" ").replace(/\s*-\s*$/, "").trim();
      // Sanction: from the keyword to the end of the part, paragraph by paragraph (offsets map back for quotes).
      const src: { anchor: string; start: number; orig: string }[] = [];
      let text = "";
      ls.slice(k).forEach((l, i) => {
        const o = orig.get(l.anchor)!;
        // The archive line may carry a "{…}" note in front; parseArticle dropped it, so locate the text in it.
        const off = o.length - l.text.length;
        const startIn = (i === 0 ? cut : 0) + off;
        if (i) text += "\n";
        src.push({ anchor: l.anchor, start: text.length - startIn, orig: o });
        text += o.slice(startIn);
      });
      const items = parseSanction(text, src);
      // "тягне за собою" in a general provision (KUpAP art. 9: "якщо ці порушення … не тягнуть за собою кримінальної
      // відповідальності") names no sanction.
      if (!items.length) continue;
      const row: PartRow = { code, art, part: p.no.n, anchor: ls[0]!.anchor, sanctionAnchor: ls[k]!.anchor, disposition, sanction: text, items };
      const ref = refersTo(disposition, live.at(-1)?.part, live[0]?.disposition, code === "KK");
      if (ref) for (const to of ref.to) if (to < row.part && live.some((q) => q.part === to)) ladders.push({ code, art, from: to, to: row.part, refKind: ref.kind });
      live.push(row);
      parts.push(row);
    }
  }
  return { parts, ladders, read, partsRead, edition: readArchived(nreg)!.datred };
}

// ---------------------------------------------------------------------------------------------------------------
// The check. Mirrored by `problems` in UaLaw/Rules/Penalties.lean; Lean re-checks every verdict.

type Agg = { lo: number; hi: number };
/** The fine for one kind of payer: the lowest low end and the highest high end across that payer's amounts. */
function fines(items: Item[], unit: Unit): Map<Who, Agg> {
  const m = new Map<Who, Agg>();
  for (const i of items) if (i.kind === "fine" && i.unit === unit) {
    const a = m.get(i.who);
    m.set(i.who, a ? { lo: Math.min(a.lo, i.lo), hi: Math.max(a.hi, i.hi) } : { lo: i.lo, hi: i.hi });
  }
  return m;
}
function term(items: Item[], kind: Kind): Agg | undefined {
  const xs = items.filter((i) => i.kind === kind && i.unit !== "none");
  return xs.length ? { lo: Math.min(...xs.map((i) => i.lo)), hi: Math.max(...xs.map((i) => i.hi)) } : undefined;
}
const rank = (k: Kind) => KINDS[k];
const allFine = (m: Map<Who, Agg>): Agg | undefined => m.size ? { lo: Math.min(...[...m.values()].map((a) => a.lo)), hi: Math.max(...[...m.values()].map((a) => a.hi)) } : undefined;

/** KUpAP: fine max and min per payer (all payers together when the graver part drops a payer), the term of
 * every kind both parts have, and kinds that vanish with no heavier kind in their place. */
export function problemsKUpAP(basic: Item[], aggr: Item[]): string[] {
  const out: string[] = [];
  for (const unit of ["nmdg10", "multiple"] as const) {
    const b = fines(basic, unit), a = fines(aggr, unit);
    if (!b.size || !a.size) continue;
    // Per payer when every payer of the basic part is named again; a payer the graver part adds is new.
    const same = [...b.keys()].every((w) => a.has(w));
    const pairs: [string, Agg, Agg][] = same ? [...b.keys()].map((w) => [w, b.get(w)!, a.get(w)!]) : [["all", allFine(b)!, allFine(a)!]];
    for (const [w, x, y] of pairs) {
      if (y.hi < x.hi) out.push(`fine max ${w}`);
      if (y.lo < x.lo) out.push(`fine min ${w}`);
    }
  }
  for (const k of Object.keys(KINDS) as Kind[]) {
    if (k === "fine") continue;
    const x = term(basic, k), y = term(aggr, k);
    if (x && y && x.hi > y.hi) out.push(`${k} max`);
    if (x && y && x.lo > y.lo) out.push(`${k} min`);
  }
  const top = Math.max(0, ...aggr.map((i) => rank(i.kind)));
  for (const k of new Set(basic.map((i) => i.kind)))
    if (!aggr.some((i) => i.kind === k) && top <= rank(k)) out.push(`${k} gone`);
  return out;
}

/** KK: the longest imprisonment (life above any term); when neither part has imprisonment, the largest fine. */
export function problemsKK(basic: Item[], aggr: Item[]): string[] {
  const prisonMax = (xs: Item[]) => xs.some((i) => i.kind === "life") ? Infinity : term(xs, "prison")?.hi;
  const b = prisonMax(basic), a = prisonMax(aggr);
  if (b !== undefined) return a === undefined ? ["prison gone"] : a < b ? ["prison max"] : [];
  if (a !== undefined) return [];
  const fb = allFine(fines(basic, "nmdg10")), fa = allFine(fines(aggr, "nmdg10"));
  return fb && fa && fa.hi < fb.hi ? ["fine max"] : [];
}

// ---------------------------------------------------------------------------------------------------------------
// Hand review. Every flag was read against the text (docs/penalties-notes.md). `real` survive; `dismissed` are
// mechanically non-monotone but not a lighter penalty for the graver form, for the reason given.

export const REVIEW: Record<string, { verdict: "real" | "dismissed"; why: string }> = JSON.parse(
  readFileSync(new URL("./penalties-review.json", import.meta.url), "utf8"));

// ---------------------------------------------------------------------------------------------------------------

const LEAN = new URL("../UaLaw/Rules/Penalties.lean", import.meta.url).pathname;
const JSON_OUT = new URL("../build/penalties.json", import.meta.url).pathname;


async function main() {
  const codes = [await readCode("KUpAP", "8073-10"), await readCode("KK", "2341-14")];
  const parts = codes.flatMap((c) => c.parts);
  const key = (p: { code: string; art: string; part: number }) => `${p.code} ${p.art}.${p.part}`;
  const byKey = new Map(parts.map((p) => [key(p), p]));
  const ladders: Ladder[] = codes.flatMap((c) => c.ladders).map((l) => {
    const b = byKey.get(key({ ...l, part: l.from }))!, a = byKey.get(key({ ...l, part: l.to }))!;
    const problems = l.code === "KK" ? problemsKK(b.items, a.items) : problemsKUpAP(b.items, a.items);
    return { id: `${l.code} ${l.art}: ч.${l.to} ← ч.${l.from}`, ...l, problems };
  });
  const flagged = ladders.filter((l) => l.problems.length);
  const unreviewed = flagged.filter((l) => !REVIEW[l.id]);
  const stale = Object.keys(REVIEW).filter((id) => !flagged.some((l) => l.id === id));
  for (const l of flagged) {
    const a = byKey.get(key({ ...l, part: l.to }))!, b = byKey.get(key({ ...l, part: l.from }))!;
    const r = REVIEW[l.id];
    console.log(`${r ? r.verdict.padEnd(9) : "UNREVIEWED"} ${l.id} [${l.refKind}] ${l.problems.join(", ")}  #${b.sanctionAnchor} → #${a.sanctionAnchor}`);
  }
  const stats = codes.map((c, i) => ({
    code: i ? "KK" : "KUpAP", edition: c.edition, articles: c.read, partsRead: c.partsRead, parts: c.parts.length,
    items: c.parts.reduce((s, p) => s + p.items.length, 0),
    unread: c.parts.filter((p) => p.items.some((x) => x.unit === "none" && !["warning", "confiscation", "paidSeizure", "life"].includes(x.kind))).length,
    elided: c.parts.filter((p) => p.items.some((x) => x.elided)).map((p) => key(p)),
    ladders: c.ladders.length,
    byRef: Object.fromEntries((["explicit", "same", "repeat", "named"] as const).map((k) => [k, c.ladders.filter((l) => l.refKind === k).length])),
    flagged: flagged.filter((l) => l.code === (i ? "KK" : "KUpAP")).length,
    real: flagged.filter((l) => l.code === (i ? "KK" : "KUpAP") && REVIEW[l.id]?.verdict === "real").length,
  }));
  console.log(JSON.stringify(stats, null, 1));
  writeFileSync(JSON_OUT, JSON.stringify({ stats, parts, ladders, review: REVIEW }, null, 1));
  if (unreviewed.length || stale.length) {
    console.error(`${unreviewed.length} flags not reviewed; ${stale.length} review entries no longer flagged: ${stale.join("; ")}`);
    if (!process.argv.includes("--draft")) process.exit(1);
  }
  writeFileSync(LEAN, lean(parts, ladders, stats));
  console.log(`wrote ${LEAN}`);
}

// ---------------------------------------------------------------------------------------------------------------
// Lean output.

const str = (s: string) => JSON.stringify(s);
const ident = (p: { code: string; art: string; part: number }) => `${p.code.toLowerCase()}_${p.art.replace(/\^/g, "_")}_${p.part}`;

function lean(parts: PartRow[], ladders: Ladder[], stats: { code: string; edition: string; articles: number; partsRead: number; parts: number; ladders: number }[]): string {
  const used = new Set(ladders.flatMap((l) => [`${l.code} ${l.art}.${l.from}`, `${l.code} ${l.art}.${l.to}`]));
  const item = (i: Item) => `⟨.${i.kind}, ${i.lo}, ${i.hi}, .${i.unit}, .${i.who}, ${i.optional}, ${str(i.anchor)}, ${str(i.quote)}⟩`;
  const partDef = (p: PartRow) =>
    `def ${ident(p)} : Part := ⟨.${p.code}, ${str(p.art)}, ${p.part}, ${str(p.sanctionAnchor)}, [\n${p.items.map((i) => `    ${item(i)}`).join(",\n")}]⟩`;
  const ld = (l: Ladder) => `⟨${str(l.id)}, ${ident({ ...l, part: l.from })}, ${ident({ ...l, part: l.to })}⟩`;
  const ok = ladders.filter((l) => !l.problems.length);
  const real = ladders.filter((l) => l.problems.length && REVIEW[l.id]?.verdict === "real");
  const dismissed = ladders.filter((l) => l.problems.length && REVIEW[l.id]?.verdict === "dismissed");
  const chunks: Ladder[][] = [];
  for (let i = 0; i < ok.length; i += 40) chunks.push(ok.slice(i, i + 40));
  const kuS = stats[0]!, kkS = stats[1]!;
  return `-- Generated by tools/penalties.ts from the Rada archive (KUpAP edition ${kuS.edition}, KK edition ${kkS.edition}). Do not edit.
set_option maxRecDepth 100000

/-!
# Penalty ladders: KUpAP (8073-10) and KK (2341-14)

A part that refers back to an earlier part ("Ті самі дії, вчинені повторно протягом року …", "Дії, передбачені
частиною першою цієї статті, що спричинили …") is a graver form of it. This module holds the sanction of every part
on a ladder, as extracted by tools/penalties.ts, and proves which ladders are monotone.

* KUpAP: ${kuS.articles} articles in force, ${kuS.partsRead} parts read, ${kuS.parts} with a sanction, ${kuS.ladders} ladders.
* KK: ${kkS.articles} articles in force, ${kkS.partsRead} parts read, ${kkS.parts} with a sanction, ${kkS.ladders} ladders.

Units: fines in tenths of НМДГ (KUpAP has fines of 0,5 НМДГ), or a multiple of a price ("у десятикратному розмірі
від вартості проїзду"); terms in hours, days or months. Each item keeps the paragraph anchor and the exact words its
numbers come from; \`node tools/penalties.ts --check\` re-reads the archive and re-parses every quote.

The check (\`problem\`) for KUpAP: the graver part's largest and smallest fine, per kind of payer when every payer of
the basic part is named again, otherwise over all payers, must not be below the basic part's; the same for every term both
parts have; and a kind of sanction the basic part has must not vanish unless the graver part has a kind ranked
above it in art. 24 (попередження, штраф, оплатне вилучення, конфіскація, позбавлення права, громадські роботи,
виправні роботи, суспільно корисні роботи, адміністративний арешт, арешт з утриманням на гауптвахті).
For KK: the longest imprisonment (life above any term); with no imprisonment on either side, the largest fine.
-/
namespace UaLaw.Rules.Penalties

inductive Code where | KUpAP | KK
  deriving DecidableEq, Repr

/-- Kinds of sanction with their rank in KUpAP art. 24 or KK art. 51 (mildest first). -/
inductive Kind where
  | ${(Object.keys(KINDS) as Kind[]).join(" | ")}
  deriving DecidableEq, Repr

def Kind.rank : Kind → Nat
${(Object.entries(KINDS)).map(([k, v]) => `  | .${k} => ${v}`).join("\n")}

inductive Unit where | none | nmdg10 | multiple | hours | days | months
  deriving DecidableEq, Repr

inductive Who where | any | citizens | officials | entrepreneurs | legal
  deriving DecidableEq, Repr

structure Item where
  kind : Kind
  lo : Nat
  hi : Nat
  unit : Unit
  who : Who
  /-- "з конфіскацією … або без такої": the court may leave it out. -/
  optional : Bool
  anchor : String
  quote : String
  deriving Repr

structure Part where
  code : Code
  art : String
  part : Nat
  /-- The paragraph that holds the sanction ("тягне за собою …", "карається …"). -/
  anchor : String
  items : List Item
  deriving Repr

structure Ladder where
  id : String
  basic : Part
  graver : Part
  deriving Repr

/-! ## The check -/

structure Agg where
  lo : Nat
  hi : Nat
  deriving DecidableEq, Repr

def Agg.join (a b : Agg) : Agg := ⟨Nat.min a.lo b.lo, Nat.max a.hi b.hi⟩

def aggOf (xs : List Item) : Option Agg :=
  xs.foldl (fun acc i => some (match acc with | none => ⟨i.lo, i.hi⟩ | some a => a.join ⟨i.lo, i.hi⟩)) none

def fineItems (xs : List Item) (u : Unit) : List Item := xs.filter (fun i => i.kind == .fine && i.unit == u)

def whos (xs : List Item) : List Who := (xs.map (·.who)).eraseDups

def fineFor (xs : List Item) (w : Who) : Option Agg := aggOf (xs.filter (·.who == w))

def termOf (xs : List Item) (k : Kind) : Option Agg := aggOf (xs.filter (fun i => i.kind == k && i.unit != .none))

def lower (x y : Agg) : Bool := y.hi < x.hi || y.lo < x.lo

/-- Fines in one unit: per payer when every payer of the basic part is named in the graver part, else over all
payers together. -/
def fineProblem (b a : List Item) (u : Unit) : Bool :=
  let fb := fineItems b u
  let fa := fineItems a u
  if fb.isEmpty || fa.isEmpty then false
  else
    let wb := whos fb
    let wa := whos fa
    if wb.all (wa.contains ·) then
      wb.any (fun w => match fineFor fb w, fineFor fa w with
        | some x, some y => lower x y
        | _, _ => false)
    else match aggOf fb, aggOf fa with
      | some x, some y => lower x y
      | _, _ => false

def allKinds : List Kind := [${(Object.keys(KINDS) as Kind[]).map((k) => `.${k}`).join(", ")}]

def termProblem (b a : List Item) : Bool :=
  allKinds.any (fun k => k != .fine && match termOf b k, termOf a k with
    | some x, some y => lower x y
    | _, _ => false)

/-- A kind of the basic part that the graver part lacks, with nothing ranked above it in its place. -/
def goneProblem (b a : List Item) : Bool :=
  let top := (a.map (·.kind.rank)).foldl Nat.max 0
  b.any (fun i => !(a.any (·.kind == i.kind)) && top ≤ i.kind.rank)

def problemKUpAP (b a : List Item) : Bool :=
  fineProblem b a .nmdg10 || fineProblem b a .multiple || termProblem b a || goneProblem b a

/-- Longest imprisonment in months; life is above every term. -/
def prisonMax (xs : List Item) : Option Nat :=
  if xs.any (·.kind == .life) then some 1000000 else (termOf xs .prison).map (·.hi)

def problemKK (b a : List Item) : Bool :=
  match prisonMax b, prisonMax a with
  | some x, some y => y < x
  | some _, none => true
  | none, some _ => false
  | none, none => match aggOf (fineItems b .nmdg10), aggOf (fineItems a .nmdg10) with
    | some x, some y => y.hi < x.hi
    | _, _ => false

/-- The graver part carries a lighter penalty somewhere. -/
def Ladder.problem (l : Ladder) : Bool :=
  match l.basic.code with
  | .KUpAP => problemKUpAP l.basic.items l.graver.items
  | .KK => problemKK l.basic.items l.graver.items

/-! ## Sanctions per part (only parts on a ladder) -/

${parts.filter((p) => used.has(`${p.code} ${p.art}.${p.part}`)).map(partDef).join("\n\n")}

/-! ## Ladders -/

${chunks.map((c, i) => `def monotone${i} : List Ladder := [\n  ${c.map(ld).join(",\n  ")}]\n\ntheorem monotone${i}_ok : monotone${i}.all (fun l => !l.problem) = true := by decide +kernel`).join("\n\n")}

/-- Flags that survived the hand review: the graver form can be punished more lightly. -/
def exceptions : List Ladder := [
  ${real.map(ld).join(",\n  ")}]

theorem exceptions_not_monotone : exceptions.all (·.problem) = true := by decide +kernel

/-- Flagged mechanically, dismissed by hand (reasons in docs/penalties-notes.md and tools/penalties-review.json). -/
def dismissed : List Ladder := [
  ${dismissed.map(ld).join(",\n  ")}]

theorem dismissed_not_monotone : dismissed.all (·.problem) = true := by decide +kernel

${real.map((l, i) => `/-- ${l.id}: ${REVIEW[l.id]!.why.replace(/-\//g, "- /")} -/\ntheorem exception${i} : (${ld(l)} : Ladder).problem = true := by decide +kernel`).join("\n\n")}

theorem counts : ${chunks.map((_, i) => `monotone${i}.length`).join(" + ")} = ${ok.length} ∧ exceptions.length = ${real.length} ∧ dismissed.length = ${dismissed.length} := by decide

end UaLaw.Rules.Penalties
`;
}

// ---------------------------------------------------------------------------------------------------------------
// Quote check: every item of Penalties.lean against the archive.

/** The numbers a quote states on its own: an amount in НМДГ, a multiple of a price, or a term. */
function readQuote(unit: Unit, quote: string): [number, number] | undefined {
  const q = fold(quote).toLowerCase();
  const whole = (re: RegExp) => { const m = q.match(new RegExp(`^(?:${re.source})$`)); return m; };
  if (unit === "nmdg10") {
    const m = whole(new RegExp(FINE_AMOUNT.source));
    const r = m && (m[1] !== undefined ? range(m[1], m[2]!) : m[3] !== undefined ? range(undefined, m[3]) : exact(m[4]!));
    return r ? [Math.round(r[0] * 10), Math.round(r[1] * 10)] : undefined;
  }
  if (unit === "multiple") {
    const m = q.match(new RegExp(`^${MULTIPLE.source}`));
    const v = m && MULT[m[1]!];
    return v ? [v, v] : undefined;
  }
  // A term may carry leading words the regex took for a numeral ("строк один рік"); match it at the end.
  const m = q.match(new RegExp(`(?:^| )(?:${DURATION.source})$`));
  if (!m) return undefined;
  const f = durUnit(m[6]!)[1], loF = m[2] ? durUnit(m[2])[1] : f;
  const r = m[1] !== undefined ? range(m[1], m[3]!) : m[4] !== undefined ? range(undefined, m[4]) : exact(m[5]!);
  return r ? [Math.round(r[0] * loF), Math.round(r[1] * f)] : undefined;
}

/** Quote check for Penalties.lean. Each item's quote must sit word for word in the paragraph its anchor names, and
 * the numbers must read back from the quote alone (a kind without numbers: its quote must be that kind's words).
 * Then the extractor runs again on the archive and must give the same items for every part in the file. */
async function checkQuotes() {
  const src = readFileSync(LEAN, "utf8");
  const paras = new Map<string, Map<string, string>>();
  for (const [c, n] of [["KUpAP", "8073-10"], ["KK", "2341-14"]] as const) paras.set(c, new Map(readArchived(n)!.lines.map((l) => [l.anchor, l.text])));
  const fresh = new Map((await Promise.all([readCode("KUpAP", "8073-10"), readCode("KK", "2341-14")])).flatMap((c) => c.parts).map((p) => [ident(p), p]));
  const bad: string[] = [];
  let n = 0, parts = 0;
  const ITEM = /⟨\.(\w+), (\d+), (\d+), \.(\w+), \.(\w+), (true|false), "(n\d+)", ("(?:[^"\\]|\\.)*")⟩/g;
  for (const d of src.matchAll(/^def (\w+) : Part := ⟨\.(\w+), "([^"]+)", (\d+), "(n\d+)", \[\n([\s\S]*?)\]⟩/gm)) {
    parts++;
    const [, name, code, , , , body] = d as unknown as string[];
    const items = [...body!.matchAll(ITEM)].map((m) => ({ kind: m[1] as Kind, lo: Number(m[2]), hi: Number(m[3]), unit: m[4] as Unit, who: m[5] as Who, optional: m[6] === "true", anchor: m[7]!, quote: JSON.parse(m[8]!) as string }));
    for (const it of items) {
      n++;
      const where = `${name} ${it.kind} #${it.anchor}`;
      const para = paras.get(code!)!.get(it.anchor);
      if (!para) { bad.push(`${where}: no paragraph`); continue; }
      if (!para.includes(it.quote)) { bad.push(`${where}: quote not in its paragraph: ${it.quote}`); continue; }
      if (it.unit === "none") {
        const re = KIND_RE.find(([k]) => k === it.kind)![1];
        if (!new RegExp(`^(?:${re.source})$`).test(fold(it.quote).toLowerCase())) bad.push(`${where}: quote does not name the kind: ${it.quote}`);
        continue;
      }
      if (SAME_TERM.test(fold(it.quote))) continue; // "на той самий строк": the term of the alternative before it
      const r = readQuote(it.unit, it.quote);
      if (!r || r[0] !== it.lo || r[1] !== it.hi) bad.push(`${where}: quote reads ${r ? r.join(" to ") : "nothing"}, Lean has ${it.lo} to ${it.hi}: ${it.quote}`);
    }
    const f = fresh.get(name!);
    const key = (xs: { kind: string; lo: number; hi: number; unit: string; who: string; optional: boolean; anchor: string; quote: string }[]) =>
      JSON.stringify(xs.map(({ kind, lo, hi, unit, who, optional, anchor, quote }) => [kind, lo, hi, unit, who, optional, anchor, quote]));
    if (!f) bad.push(`${name}: no such part in the archive now`);
    else if (key(f.items) !== key(items)) bad.push(`${name}: the extractor now reads different items (rerun node tools/penalties.ts)`);
  }
  if (bad.length) { console.error(bad.join("\n")); process.exit(1); }
  console.log(`${parts} parts, ${n} items: every quote found in its paragraph, every number read back from its quote, extractor agrees`);
}

if (import.meta.url === `file://${process.argv[1]}`) {
  if (process.argv.includes("--check")) await checkQuotes();
  else await main();
}
