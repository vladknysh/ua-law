// Penalty ladders in the Customs Code (MK, 4495-17, arts. 468 to 485) and the Tax Code (PK, 2755-17, chapter 11,
// arts. 116 to 128^1): does a graver form of an offence ever carry a lighter penalty than the form it builds on?
// The same question as tools/penalties.ts asks of KUpAP and KK, for the two codes with their own penalty chapters.
// Their sanctions are in hryvnias, minimum wages (МЗП), subsistence minimums (ПМ), НМДГ or a percentage of some
// base (the value of the goods, the tax), so amounts are compared only in the same unit and base.
//   node tools/penalties2.ts           extract, check, write build/penalties2.json and UaLaw/Rules/Penalties2.lean
//   node tools/penalties2.ts --check   quote check: every item in Penalties2.lean against the archive
// Notes and the hand review of every flag: docs/penalties2-notes.md.
import { readFileSync, writeFileSync } from "node:fs";
import { readArchived, type Line } from "./html.ts";
import { fold, NUM, range, value } from "./penalties.ts";

// ---------------------------------------------------------------------------------------------------------------
// Amounts. Matched on folded, lower-cased text (one character for one, so offsets map back to the archive).

/** A numeral: digits with spaces between thousands ("100 000"), digits ("0,5"), or Ukrainian number words. */
const N = `(?:\\d{1,3}(?: \\d{3})+(?![\\d,])|${NUM})`;
/** The value of a numeral; leading words the regex took for number words ("статтею") are dropped. */
function num(text: string): number | undefined {
  if (/^\d{1,3}(?: \d{3})+$/.test(text)) return Number(text.replace(/ /g, ""));
  const ws = text.split(/ +/);
  for (let i = 0; i < ws.length; i++) { const v = value(ws.slice(i).join(" ")); if (v !== undefined) return v; }
  return undefined;
}
function span(lo: string | undefined, hi: string): [number, number] | undefined {
  if (lo === undefined) { const v = num(hi); return v === undefined ? undefined : [v, v]; }
  // "від восьми до дванадцяти тисяч" is 8,000 to 12,000 (penalties.ts `range`); digits need no elision.
  if (/\d/.test(hi)) { const a = num(lo), b = num(hi); return a === undefined || b === undefined ? undefined : [a, b]; }
  const r = range(lo, hi);
  return r && [r[0], r[1]];
}

export type Unit = "nmdg" | "uah" | "mzp" | "pm" | "pct";
const UNIT_RE: [Unit, string][] = [
  ["nmdg", `неоподатковуван[а-яіїє]* мінімум[а-яіїє]*`],
  ["uah", `гривень|гривні|гривня`],
  ["mzp", `(?:розмір[а-яіїє]* )?мінімальн[а-яіїє]* заробітн[а-яіїє]* плат[а-яіїє]*`],
  ["pm", `(?:розмір[а-яіїє]* )?прожитков[а-яіїє]* мінімум[а-яіїє]*`],
];
const unitOf = (u: string): Unit => UNIT_RE.find(([, re]) => new RegExp(`^(?:${re})$`).test(u))![0];
const ABS = new RegExp(`(?:від (${N}) до )?(${N}) (${UNIT_RE.map(([, r]) => r).join("|")})`, "g");
/** A percentage and the words after it that name its base ("вартості цих товарів"): up to nine words, ending
 * before a bound ("але не більше …"), an alternative ("або 25 відсотків …"), "з конфіскацією" or the clause's end. */
const PCT = new RegExp(`(?:від (${N}) до )?(${N}) відсот[а-яіїє]*(?=((?: (?!але |або |не |за кожн|з конфіскац)[^ ;:\\n]+){1,9}))`, "g");
/** A multiple of a sum: "у подвійному розмірі сум, що були використані …", "в розмірі вартості відчуженого майна". */
const TIMES = /(?:у |в )(подвійному |потрійному )?розмірі (сум,? що були використані|вартості відчуженого майна)/g;

/** What a percentage is of. Ladders compare percentages only of the same base. First match wins. */
export const BASES = [
  ["supply", /обсягу постачання/], ["vat", /податку на додану вартість/], ["excise", /акцизного податку з відповідних обсягів/],
  ["duty", /митних платежів/], ["excess", /що перевищує/], ["ops", /суми всіх операцій/], ["balance", /залишку/],
  ["reward", /винагороди/], ["revenue", /доходу \(виручки\)/], ["cto", /контрольованих операцій/],
  ["cfcProfit", /скоригованого прибутку/], ["cfcIncome", /доходу контрольован/], ["singleTax", /ставки єдиного податку/],
  ["fuelSales", /реалізованого пального/], ["alienated", /відчуженого майна/], ["value", /вартості/], ["misused", /використані/],
  ["tax", /податк|зобов'язан|боргу|недоплати/],
] as const satisfies readonly (readonly [string, RegExp])[];
export type Base = "none" | "other" | (typeof BASES)[number][0];
const baseOf = (words: string): Base => BASES.find(([, re]) => re.test(words))?.[0] ?? "other";

/** Whom a fine is on, when the sanction names several ("на самозайнятих осіб … , на юридичних осіб … -"). */
export type Who = "any" | "selfEmployed" | "legal";
export type Kind = "fine" | "warning" | "confiscation";
/** One alternative of a sanction. Fines in tenths of their unit (0,5 МЗП exists). `hi` undefined: no upper limit
 * ("0,5 розміру МЗП … за кожний календарний день", "але не менш як 1700 гривень"). A floor or cap attached to a
 * percentage ("5 відсотків …, але не менше … однієї МЗП та не більше 200 МЗП") is an item of its own in that unit. */
export type Item = {
  kind: Kind; unit: Unit | "none"; base: Base; lo: number; hi: number | undefined; who: Who;
  /** Confiscation the authority may leave out: "або без такої", or an alternative ("або конфіскацію"). */
  optional: boolean; perDay: boolean;
  /** Paragraph and the exact words the numbers come from; `readItem` reads the numbers back from the quote alone. */
  anchor: string; quote: string;
};

const PER_DAY = /за (?:кожн[а-яіїє]*|кожен) (?:календарн[а-яіїє]* )?день/;

/** The numbers a fine's quote states: an amount (a range, a percentage of a base, a multiple of a sum), an amount
 * per day with its cap, or a bound ("не менше … та не більше …"). The extractor builds every fine through this. */
export function readItem(quote: string): Pick<Item, "unit" | "base" | "lo" | "hi" | "perDay"> | undefined {
  const q = fold(quote).toLowerCase();
  const t = q.match(new RegExp(`^${TIMES.source}$`));
  if (t) {
    // A sum once, twice ("подвійному") or three times ("потрійному"): 100, 200 or 300 per cent of it.
    const pct = 10 * (!t[1] ? 100 : t[1].startsWith("подв") ? 200 : 300);
    return { unit: "pct", base: baseOf(t[2]!), lo: pct, hi: pct, perDay: false };
  }
  const abs = [...q.matchAll(ABS)];
  if (/^не (?:менш|більше)/.test(q)) {
    // A bound: the floor after "не менш…", the cap after "не більше"; both in one unit.
    let lo = 0, hi: number | undefined, unit: Unit | undefined;
    for (const m of abs) {
      const v = span(m[1], m[2]!);
      if (!v || m[1] !== undefined) return undefined;
      const u = unitOf(m[3]!);
      if (unit && u !== unit) return undefined;
      unit = u;
      if (/не більше (?:розміру )?$/.test(q.slice(0, m.index))) hi = v[0] * 10; else lo = v[0] * 10;
    }
    return unit && { unit, base: "none", lo, hi, perDay: false };
  }
  const p = q.match(new RegExp(`^${PCT.source}`));
  if (p && p.index === 0 && !abs.some((m) => m.index === 0)) {
    const v = span(p[1], p[2]!);
    const words = q.slice(p[0].length);
    return v && words === (p[3] ?? "") ? { unit: "pct", base: baseOf(words), lo: Math.round(v[0] * 10), hi: Math.round(v[1] * 10), perDay: false } : undefined;
  }
  const first = abs[0];
  if (!first || first.index !== 0) return undefined;
  const v = span(first[1], first[2]!);
  if (!v) return undefined;
  const unit = unitOf(first[3]!);
  if (first[0].length === q.length) return { unit, base: "none", lo: Math.round(v[0] * 10), hi: Math.round(v[1] * 10), perDay: false };
  // An amount per day, with its cap if the quote goes on to one.
  if (!PER_DAY.test(q)) return undefined;
  const cap = abs.length === 2 && /не більше (?:розміру )?$/.test(q.slice(0, abs[1]!.index)) && q.endsWith(abs[1]![0]) && unitOf(abs[1]![3]!) === unit ? num(abs[1]![2]!) : undefined;
  if (abs.length > 1 && cap === undefined) return undefined;
  return { unit, base: "none", lo: Math.round(v[0] * 10), hi: cap === undefined ? undefined : Math.round(cap * 10), perDay: true };
}

/** One sanction text (several paragraphs joined by "\n") into items. `src` maps offsets back to paragraphs. */
export function parseSanction(text: string, src: { anchor: string; start: number; orig: string }[]): Item[] {
  const t = fold(text).toLowerCase();
  const where = (i: number) => src.findLast((s) => s.start <= i)!;
  const quoteAt = (i: number, len: number) => { const s = where(i); return { anchor: s.anchor, quote: s.orig.slice(i - s.start, i - s.start + len) }; };
  const items: Item[] = [];
  for (const [kind, re] of [["warning", /попередженн[а-яіїє]*/g], ["confiscation", /конфіскаці[а-яіїє]*/g]] as const)
    for (const m of t.matchAll(re)) {
      const at = m.index!, next = t.slice(at + m[0].length).search(/конфіскаці|\n/);
      const seg = t.slice(at, next < 0 ? t.length : at + m[0].length + next);
      const optional = kind === "confiscation" && (/без так(?:ої|ого)/.test(seg) || /або (?:з )?$/.test(t.slice(Math.max(0, at - 6), at)));
      items.push({ kind, unit: "none", base: "none", lo: 0, hi: 0, who: "any", optional, perDay: false, ...quoteAt(at, m[0].length) });
    }
  // Every amount, in order. A bound ("не менш як …", "не більше …") belongs to the amount before it; an amount
  // "за кожний календарний день" takes the cap that follows it in its own unit.
  const ms = [
    ...[...t.matchAll(ABS)].map((m) => ({ at: m.index!, end: m.index! + m[0].length, abs: true })),
    ...[...t.matchAll(PCT)].map((m) => ({ at: m.index!, end: m.index! + m[0].length + m[3]!.length, abs: false })),
    ...[...t.matchAll(TIMES)].map((m) => ({ at: m.index!, end: m.index! + m[0].length, abs: false })),
  ].sort((a, b) => a.at - b.at);
  let from = 0, who: Who = "any";
  for (let k = 0; k < ms.length; k++) {
    const m = ms[k]!;
    if (m.at < from) continue; // inside an earlier quote (a percentage's base words)
    const before = t.slice(from, m.at);
    const bound = before.match(/не (?:менш[а-яіїє]* (?:як |ніж )?|більше )(?:розміру )?$/);
    let at = m.at, end = m.end;
    if (bound) {
      at = m.at - bound[0].length;
      // "не менше … та не більше …": one bound item.
      const n = ms[k + 1];
      if (n && n.abs && /^ (?:та|і) не більше (?:розміру )?$/.test(t.slice(m.end, n.at))) { end = n.end; k++; }
    } else {
      const payer = [...before.matchAll(/(?:^|[ ,])на (самозайнят|юридичн)/g)].at(-1)?.[1];
      if (payer) who = payer === "юридичн" ? "legal" : "selfEmployed";
      const n = ms[k + 1];
      const clause = t.slice(m.end, n ? n.at : t.length);
      if (m.abs && PER_DAY.test(clause) && !clause.includes("\n")) {
        if (n && n.abs && /не більше (?:розміру )?$/.test(clause) && !/[;\n]/.test(clause)) { end = n.end; k++; }
        else { const e = clause.search(PER_DAY); end = m.end + e + clause.slice(e).match(PER_DAY)![0].length; }
      }
    }
    const q = quoteAt(at, end - at);
    const r = readItem(q.quote);
    if (!r) throw new Error(`unreadable amount #${q.anchor}: ${q.quote}`);
    items.push({ kind: "fine", ...r, who, optional: false, ...q });
    from = end;
  }
  return items;
}

// ---------------------------------------------------------------------------------------------------------------
// Sanction units and the units they refer back to.

export type CodeId = "MK" | "PK";
const CODES: { code: CodeId; nreg: string; from: RegExp }[] = [
  { code: "MK", nreg: "4495-17", from: /^Стаття 468\. / },
  { code: "PK", nreg: "2755-17", from: /^Стаття 116\. / },
];
/** "тягне за собою …"; the Tax Code also writes "притягується до відповідальності у вигляді штрафу". */
const SANCTION = /(?:^|[ \-–])(тягн(?:е|уть) за собою|притягується до відповідальності у вигляді)(?![а-яіїє])/;

export type Unit2 = {
  code: CodeId; art: string;
  /** "ч.2" (Customs Code part) or "117.1" (Tax Code point); `abz` is the disposition's paragraph in it (1-based). */
  part: string; abz: number; label: string;
  anchor: string; sanctionAnchor: string; disposition: string; sanction: string; items: Item[];
};
export type RefKind = "explicit" | "same" | "abzac" | "followOn" | "band" | "hand";
export type Ladder = {
  id: string; code: CodeId; basic: string; graver: string; refKind: RefKind;
  problems: string[]; compared: string[]; uncompared: string[];
};

const ORD: Record<string, number> = { перш: 1, друг: 2, трет: 3, четверт: 4, "п'ят": 5, шост: 6, сьом: 7, восьм: 8 };
const ordinal = (w: string) => Object.entries(ORD).find(([s]) => w.startsWith(s))?.[1];
const POINT = `\\d+(?:\\^\\d+)?\\.\\d+(?:\\^\\d+)?`;

/** Article by article, part by part: every sanction with its disposition. */
function readCode(code: CodeId, nreg: string, from: RegExp) {
  const { lines, datred } = readArchived(nreg)!;
  const start = lines.findIndex((l) => from.test(l.text));
  const stop = lines.findIndex((l, i) => i > start && /^(?:Розділ|ГЛАВА|Глава) /.test(l.text));
  const units: Unit2[] = [];
  let articles = 0, parts = 0;
  let art = "", part = "", paras: Line[] = [];
  const flush = () => {
    if (!part) return;
    parts++;
    paras.forEach((p, i) => {
      const m = fold(p.text).match(SANCTION);
      if (!m) return;
      const cut = m.index! + m[0].indexOf(m[1]!);
      const own = p.text.slice(0, cut).replace(new RegExp(`^(?:\\d+|${POINT})\\. `), "").replace(/\s*[-–]\s*$/, "").trim();
      const k = own.length > 15 || i === 0 ? i : i - 1;
      const disposition = k === i ? own : paras[k]!.text.replace(new RegExp(`^(?:\\d+|${POINT})\\. `), "").replace(/\s*[-–]\s*$/, "").trim();
      // The sanction: from the keyword on, and the paragraphs it runs on into (a list after ":" or ";").
      const src: { anchor: string; start: number; orig: string }[] = [];
      let text = "";
      for (let j = i; j < paras.length; j++) {
        if (j > i && (SANCTION.test(fold(paras[j]!.text)) || !/[:;]$/.test(paras[j - 1]!.text.trim()))) break;
        const o = paras[j]!.text, s0 = j === i ? cut : 0;
        if (j > i) text += "\n";
        src.push({ anchor: paras[j]!.anchor, start: text.length - s0, orig: o });
        text += o.slice(s0);
      }
      const items = parseSanction(text, src);
      if (!items.some((x) => x.kind === "fine" || x.kind === "confiscation")) return; // "тягне за собою відповідальність, встановлену законом"
      const abz = k + 1;
      const label = code === "MK" ? `ч.${part}` : abz === 1 ? part : `${part} абз.${abz}`;
      units.push({ code, art, part, abz, label, anchor: paras[k]!.anchor, sanctionAnchor: p.anchor, disposition, sanction: text, items });
    });
  };
  for (const l of lines.slice(start, stop)) {
    if (l.text.startsWith("{")) continue;
    const a = l.text.match(/^Стаття (\d+(?:\^\d+)?)\. (.*)$/);
    if (a) {
      flush(); part = ""; paras = [];
      art = a[1]!;
      if (!a[2]!.startsWith("{")) articles++;
      continue;
    }
    const pm = code === "MK" ? l.text.match(/^(\d+)\. /) : l.text.match(new RegExp(`^(${art.replace("^", "\\^")}\\.\\d+(?:\\^\\d+)?)\\. `));
    if (pm) { flush(); part = pm[1]!; paras = []; }
    if (/^Примітка/.test(l.text)) { flush(); part = ""; paras = []; continue; }
    if (part) paras.push(l);
  }
  flush();
  return { units, articles, parts, edition: datred, ladders: ladders(units) };
}

/** Pairs (basic, graver): a unit whose disposition refers back to an earlier unit of the same article. */
function ladders(units: Unit2[]): { code: CodeId; basic: Unit2; graver: Unit2; refKind: RefKind }[] {
  const out: { code: CodeId; basic: Unit2; graver: Unit2; refKind: RefKind }[] = [];
  units.forEach((u, i) => {
    const earlier = units.slice(0, i).filter((x) => x.art === u.art);
    const firstOf = (part: string) => earlier.find((x) => x.part === part);
    const add = (b: Unit2 | undefined, refKind: RefKind) => {
      if (b && !out.some((l) => l.basic === b && l.graver === u)) out.push({ code: u.code, basic: b, graver: u, refKind });
    };
    const d = fold(u.disposition).toLowerCase();
    // "Дії, передбачені частиною першою цієї статті, вчинені особою, яка протягом року …" (MK).
    const ex = d.match(/^(?:вчинення )?(?:правопорушення|дії|діяння|порушення),? (?:передбачен|зазначен)[а-яіїє]* частин[а-яіїє]* ([а-яіїє' ,]+?),? цієї статті/);
    if (ex) for (const w of ex[1]!.split(/,? (?:або|і|та) |, /)) { const n = ordinal(w); if (n) add(firstOf(String(n)), "explicit"); }
    // "Діяння, передбачені пунктом 123.1 (крім …) цієї статті, вчинені умисно" (PK).
    const pt = d.replace(/\([^)]*\)/g, "").match(new RegExp(`^(?:дії|діяння|порушення),? (?:передбачен|зазначен)[а-яіїє]* пункт[а-яіїє]* ((?:${POINT}(?:,? (?:і |та )?)?)+) *цієї статті`));
    if (pt) for (const p of pt[1]!.match(new RegExp(POINT, "g"))!) add(firstOf(p), "explicit");
    // "Ті самі дії, вчинені умисно", "У разі неусунення таких порушень або за ті самі дії, вчинені протягом року …".
    if (!ex && !pt && /^(?:[^,]{0,40} )?(?:ті самі|та сама|те саме) (?:дії|діяння|порушення)/.test(d)) add(earlier.at(-1), "same");
    // "Повторне протягом року вчинення … будь-якого з порушень, передбачених абзацом першим цього пункту".
    const ab = d.match(/(?:передбачен|зазначен)[а-яіїє]* (?:в |у )?абзац[а-яіїє]* ([а-яіїє']+) цього пункту/);
    if (ab) add(earlier.find((x) => x.part === u.part && x.abz === ordinal(ab[1]!)), "abzac");
    // Still not done after the fine: "… після спливу 30 календарних днів, наступних за останнім днем граничного
    // строку сплати штрафу (штрафів), передбаченого цим пунктом", "… про застосування штрафу відповідно до пункту 120^2.1".
    const fo = d.match(new RegExp(`(?:сплати|застосування) (?:штрафу|фінансових санкцій)(?: \\([^)]*\\))?,? (?:передбачен[а-яіїє]* цим пунктом|відповідно до пункту (${POINT}) цієї статті)`));
    if (fo) add(fo[1] ? firstOf(fo[1]) : firstOf(u.part), "followOn");
    // MK: a longer delay than an earlier part's band: "більше ніж на десять діб" after "не більше ніж на десять діб".
    const band = [...d.matchAll(/(?<!не )більше ніж на ([а-яіїє' ]+?(?:доби|добу|діб))/g)][0];
    if (band) add(earlier.find((x) => fold(x.disposition).toLowerCase().includes(`не більше ніж на ${band[1]}`)), "band");
  });
  return out;
}

// ---------------------------------------------------------------------------------------------------------------
// The check. Mirrored by `Ladder.problem` in UaLaw/Rules/Penalties2.lean; Lean re-checks every verdict.

type Agg = { lo: number; hi: number | undefined };
const join = (a: Agg, b: Agg): Agg => ({ lo: Math.min(a.lo, b.lo), hi: a.hi === undefined || b.hi === undefined ? undefined : Math.max(a.hi, b.hi) });
const aggOf = (xs: Item[]): Agg | undefined => xs.reduce<Agg | undefined>((a, i) => (a ? join(a, i) : { lo: i.lo, hi: i.hi }), undefined);
/** a < b, where undefined is no limit. */
const hiLt = (a: number | undefined, b: number | undefined) => a !== undefined && (b === undefined || a < b);
const keyOf = (i: Item) => `${i.unit}${i.base === "none" ? "" : `:${i.base}`}`;
const fineKeys = (xs: Item[]) => [...new Set(xs.filter((i) => i.kind === "fine").map(keyOf))];

/** Fines in each unit (and base) both units have: the graver one's largest and smallest amount must not be below the
 * basic one's, per payer when every payer of the basic unit is named again, else over all payers. Confiscation the
 * basic unit imposes must not turn optional or vanish; a warning must not appear. */
export function problems(b: Item[], a: Item[]): { problems: string[]; compared: string[]; uncompared: string[] } {
  const out: string[] = [];
  const kb = fineKeys(b), ka = fineKeys(a);
  const compared = kb.filter((k) => ka.includes(k));
  for (const k of compared) {
    const fb = b.filter((i) => i.kind === "fine" && keyOf(i) === k), fa = a.filter((i) => i.kind === "fine" && keyOf(i) === k);
    const wb = [...new Set(fb.map((i) => i.who))], wa = new Set(fa.map((i) => i.who));
    const pairs: [string, Agg, Agg][] = wb.every((w) => wa.has(w))
      ? wb.map((w) => [w, aggOf(fb.filter((i) => i.who === w))!, aggOf(fa.filter((i) => i.who === w))!])
      : [["all", aggOf(fb)!, aggOf(fa)!]];
    for (const [w, x, y] of pairs) {
      if (hiLt(y.hi, x.hi)) out.push(`${k} max ${w}`);
      if (y.lo < x.lo) out.push(`${k} min ${w}`);
    }
  }
  const mandatory = (xs: Item[]) => xs.some((i) => i.kind === "confiscation" && !i.optional);
  if (mandatory(b) && !mandatory(a)) out.push("confiscation gone");
  if (a.some((i) => i.kind === "warning") && !b.some((i) => i.kind === "warning")) out.push("warning added");
  return { problems: out, compared, uncompared: [...kb.filter((k) => !ka.includes(k)).map((k) => `basic ${k}`), ...ka.filter((k) => !kb.includes(k)).map((k) => `graver ${k}`)] };
}

// ---------------------------------------------------------------------------------------------------------------
// Hand review. Every flag, and every ladder with no unit in common, was read against the text
// (docs/penalties2-notes.md). `real` survive; `dismissed` are mechanically non-monotone but not a lighter penalty.

export const REVIEW: Record<string, { verdict: "real" | "dismissed"; why: string }> = JSON.parse(
  readFileSync(new URL("./penalties2-review.json", import.meta.url), "utf8"));

const LEAN = new URL("../UaLaw/Rules/Penalties2.lean", import.meta.url).pathname;
const JSON_OUT = new URL("../build/penalties2.json", import.meta.url).pathname;
const key = (u: { code: string; art: string; label: string }) => `${u.code} ${u.art} ${u.label}`;

/** Graver forms that restate the offence instead of referring back, named by hand (basic, graver, why). */
const HAND: [string, string, string][] = [
  ["PK 120^1 120^1.1", "PK 120^1 120^1.2", "no registration at all (120^1.2) against late registration (120^1.1), same invoices"],
  ["PK 120^1 120^1.1 абз.7", "PK 120^1 120^1.2 абз.4", "the same two for invoices on exempt and zero-rated supplies"],
  ["MK 472 ч.1", "MK 483 ч.1", "moving goods with concealment or false documents (483) against not declaring them (472)"],
];

function readAll() {
  const codes = CODES.map((c) => ({ ...c, ...readCode(c.code, c.nreg, c.from) }));
  const byKey = new Map(codes.flatMap((c) => c.units).map((u) => [key(u), u]));
  for (const [b, g] of HAND) {
    const basic = byKey.get(b), graver = byKey.get(g);
    if (!basic || !graver) throw new Error(`hand ladder ${b} → ${g}: no such sanction`);
    codes.find((c) => c.code === basic.code)!.ladders.push({ code: basic.code, basic, graver, refKind: "hand" });
  }
  return codes;
}

async function main() {
  const codes = readAll();
  const ladders: Ladder[] = codes.flatMap((c) => c.ladders).map((l) => ({
    id: `${l.code} ${l.graver.art}: ${l.graver.label} ← ${l.basic.art === l.graver.art ? "" : `${l.basic.art} `}${l.basic.label}`, code: l.code, basic: key(l.basic), graver: key(l.graver),
    refKind: l.refKind, ...problems(l.basic.items, l.graver.items),
  }));
  const byKey = new Map(codes.flatMap((c) => c.units).map((u) => [key(u), u]));
  const flagged = ladders.filter((l) => l.problems.length);
  const unreviewed = flagged.filter((l) => !REVIEW[l.id]);
  const stale = Object.keys(REVIEW).filter((id) => !flagged.some((l) => l.id === id));
  for (const l of ladders) {
    const b = byKey.get(l.basic)!, a = byKey.get(l.graver)!;
    const r = l.problems.length ? (REVIEW[l.id]?.verdict ?? "UNREVIEWED") : l.compared.length ? "ok" : "no-common";
    console.log(`${r.padEnd(10)} ${l.id} [${l.refKind}] ${l.problems.join(", ")}  compared: ${l.compared.join(" ") || "-"}; not: ${l.uncompared.join(" ") || "-"}  #${b.sanctionAnchor} → #${a.sanctionAnchor}`);
  }
  const stats = codes.map((c) => ({
    code: c.code, nreg: c.nreg, edition: c.edition, articles: c.articles, partsRead: c.parts, units: c.units.length,
    items: c.units.reduce((s, u) => s + u.items.length, 0),
    ladders: c.ladders.length,
    byRef: Object.fromEntries((["explicit", "same", "abzac", "followOn", "band", "hand"] as const).map((k) => [k, c.ladders.filter((l) => l.refKind === k).length])),
    noCommonUnit: ladders.filter((l) => l.code === c.code && !l.compared.length && !l.problems.length).length,
    flagged: flagged.filter((l) => l.code === c.code).length,
    real: flagged.filter((l) => l.code === c.code && REVIEW[l.id]?.verdict === "real").length,
  }));
  console.log(JSON.stringify(stats, null, 1));
  writeFileSync(JSON_OUT, JSON.stringify({ stats, units: codes.flatMap((c) => c.units), ladders, review: REVIEW }, null, 1));
  if (unreviewed.length || stale.length) {
    console.error(`${unreviewed.length} flags not reviewed: ${unreviewed.map((l) => l.id).join("; ")}; ${stale.length} review entries no longer flagged: ${stale.join("; ")}`);
    if (!process.argv.includes("--draft")) process.exit(1);
  }
  writeFileSync(LEAN, lean(codes.flatMap((c) => c.units), ladders, stats));
  console.log(`wrote ${LEAN}`);
}

// ---------------------------------------------------------------------------------------------------------------
// Lean output.

const str = (s: string) => JSON.stringify(s);
/** mk_470_2 (art. 470 ч. 2), pk_117_1_a3 (п. 117.1 абз. 3), pk_125s1_2 (п. 125^1.2). */
const ident = (u: { code: string; art: string; part: string; abz: number }) =>
  `${u.code.toLowerCase()}_${(u.code === "MK" ? `${u.art}.${u.part}` : u.part).replace(/\^/g, "s").replace(/\./g, "_")}${u.code === "PK" && u.abz !== 1 ? `_a${u.abz}` : ""}`;
const opt = (n: number | undefined) => (n === undefined ? "none" : `some ${n}`);

function lean(units: Unit2[], ladders: Ladder[], stats: { code: string; nreg: string; edition: string; articles: number; partsRead: number; units: number; ladders: number }[]): string {
  const byKey = new Map(units.map((u) => [key(u), u]));
  const used = new Set(ladders.flatMap((l) => [l.basic, l.graver]));
  const item = (i: Item) => `⟨.${i.kind}, .${i.unit}, .${i.base}, ${i.lo}, ${opt(i.hi)}, .${i.who}, ${i.optional}, ${i.perDay}, ${str(i.anchor)}, ${str(i.quote)}⟩`;
  const unitDef = (u: Unit2) =>
    `def ${ident(u)} : Part := ⟨.${u.code}, ${str(u.art)}, ${str(u.label)}, ${str(u.sanctionAnchor)}, [\n${u.items.map((i) => `    ${item(i)}`).join(",\n")}]⟩`;
  const ld = (l: Ladder) => `⟨${str(l.id)}, ${ident(byKey.get(l.basic)!)}, ${ident(byKey.get(l.graver)!)}⟩`;
  const ok = ladders.filter((l) => !l.problems.length && l.compared.length);
  const apart = ladders.filter((l) => !l.problems.length && !l.compared.length);
  const real = ladders.filter((l) => l.problems.length && REVIEW[l.id]?.verdict === "real");
  const dismissed = ladders.filter((l) => l.problems.length && REVIEW[l.id]?.verdict === "dismissed");
  const list = (name: string, doc: string, xs: Ladder[]) => `/-- ${doc} -/\ndef ${name} : List Ladder := [${xs.length ? `\n  ${xs.map(ld).join(",\n  ")}` : ""}]`;
  const [mk, pk] = [stats[0]!, stats[1]!];
  return `-- Generated by tools/penalties2.ts from the Rada archive (MK edition ${mk.edition}, PK edition ${pk.edition}). Do not edit.
set_option maxRecDepth 100000

/-!
# Penalty ladders: the Customs Code (4495-17) and the Tax Code (2755-17)

A sanction that refers back to an earlier one of the same article ("Дії, передбачені частиною першою цієї статті,
вчинені особою, яка протягом року …", "Діяння, передбачені пунктом 123.2 цієї статті, вчинені повторно протягом 1095
календарних днів", "Ті самі дії, вчинені умисно") is a graver form of it. This module holds the sanction of every
unit on a ladder, as extracted by tools/penalties2.ts, and proves which ladders are monotone.

* MK (arts. 468 to 485): ${mk.articles} articles, ${mk.partsRead} parts, ${mk.units} sanctions, ${mk.ladders} ladders.
* PK (chapter 11, arts. 116 to 128^1): ${pk.articles} articles in force, ${pk.partsRead} points, ${pk.units} sanctions, ${pk.ladders} ladders.

Amounts are in tenths of their unit (0,5 МЗП exists): НМДГ, hryvnias, МЗП and ПМ "встановленого законом на 1 січня",
or a percentage of a base (the value of the goods, the tax, the VAT in the invoice). \`hi = none\` is no upper limit
(an amount per day without a cap, a floor without a cap). Each item keeps the paragraph anchor and the exact words its
numbers come from; \`node tools/penalties2.ts --check\` re-reads the archive and re-reads every number from its quote.

The check (\`Ladder.problem\`): for every unit and base both sanctions have, the graver one's largest and smallest
amount must not be below the basic one's (per payer when every payer of the basic sanction is named again); a
mandatory confiscation must not vanish; a warning must not appear. Units are never converted into each other.
-/
namespace UaLaw.Rules.Penalties2

inductive Code where | MK | PK
  deriving DecidableEq, Repr

inductive Kind where | fine | warning | confiscation
  deriving DecidableEq, Repr

inductive Unit where | none | nmdg | uah | mzp | pm | pct
  deriving DecidableEq, Repr

/-- What a percentage is of (\`none\` for other units). -/
inductive Base where
  | none | other | ${BASES.map(([b]) => b).join(" | ")}
  deriving DecidableEq, Repr

inductive Who where | any | selfEmployed | legal
  deriving DecidableEq, Repr

structure Item where
  kind : Kind
  unit : Unit
  base : Base
  lo : Nat
  /-- \`none\`: no upper limit. -/
  hi : Option Nat
  who : Who
  /-- Confiscation the authority may leave out ("або без такої", "або конфіскацію"). -/
  optional : Bool
  /-- "за кожний календарний день": \`lo\` is the amount for one day, \`hi\` the cap. -/
  perDay : Bool
  anchor : String
  quote : String
  deriving Repr

structure Part where
  code : Code
  art : String
  label : String
  /-- The paragraph that holds the sanction ("тягне за собою …"). -/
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
  hi : Option Nat
  deriving DecidableEq, Repr

def maxHi : Option Nat → Option Nat → Option Nat
  | some a, some b => some (Nat.max a b)
  | _, _ => none

def Agg.join (a b : Agg) : Agg := ⟨Nat.min a.lo b.lo, maxHi a.hi b.hi⟩

def aggOf (xs : List Item) : Option Agg :=
  xs.foldl (fun acc i => some (match acc with | none => ⟨i.lo, i.hi⟩ | some a => a.join ⟨i.lo, i.hi⟩)) none

/-- \`a < b\` where \`none\` is no limit. -/
def hiLt : Option Nat → Option Nat → Bool
  | some a, some b => a < b
  | some _, none => true
  | none, _ => false

def lower (x y : Agg) : Bool := hiLt y.hi x.hi || y.lo < x.lo

def fines (xs : List Item) : List Item := xs.filter (·.kind == .fine)

def keys (xs : List Item) : List (Unit × Base) := ((fines xs).map (fun i => (i.unit, i.base))).eraseDups

def ofKey (xs : List Item) (k : Unit × Base) : List Item := (fines xs).filter (fun i => i.unit == k.1 && i.base == k.2)

def whos (xs : List Item) : List Who := (xs.map (·.who)).eraseDups

/-- The keys both sanctions have: only these are compared. -/
def common (b a : List Item) : List (Unit × Base) := (keys b).filter ((keys a).contains ·)

def keyProblem (b a : List Item) (k : Unit × Base) : Bool :=
  let fb := ofKey b k
  let fa := ofKey a k
  let wb := whos fb
  if wb.all ((whos fa).contains ·) then
    wb.any (fun w => match aggOf (fb.filter (·.who == w)), aggOf (fa.filter (·.who == w)) with
      | some x, some y => lower x y
      | _, _ => false)
  else match aggOf fb, aggOf fa with
    | some x, some y => lower x y
    | _, _ => false

def mandatoryConfiscation (xs : List Item) : Bool := xs.any (fun i => i.kind == .confiscation && !i.optional)

def Ladder.problem (l : Ladder) : Bool :=
  let b := l.basic.items
  let a := l.graver.items
  (common b a).any (keyProblem b a) || (mandatoryConfiscation b && !mandatoryConfiscation a)
    || (a.any (·.kind == .warning) && !b.any (·.kind == .warning))

/-- At least one unit and base in common, so the amounts were compared at all. -/
def Ladder.comparable (l : Ladder) : Bool := !(common l.basic.items l.graver.items).isEmpty

/-! ## Sanctions (only those on a ladder) -/

${units.filter((u) => used.has(key(u))).map(unitDef).join("\n\n")}

/-! ## Ladders -/

${list("monotone", "Compared in at least one unit, and nowhere lighter.", ok)}

theorem monotone_ok : monotone.all (fun l => l.comparable && !l.problem) = true := by decide +kernel

${list("noCommonUnit", "Nothing to compare: the two sanctions share no unit and base (read by hand: docs/penalties2-notes.md).", apart)}

theorem noCommonUnit_ok : noCommonUnit.all (fun l => !l.comparable && !l.problem) = true := by decide +kernel

${list("exceptions", "Flags that survived the hand review: the graver form can be punished more lightly.", real)}

theorem exceptions_not_monotone : exceptions.all (·.problem) = true := by decide +kernel

${list("dismissed", "Flagged mechanically, dismissed by hand (reasons in docs/penalties2-notes.md and tools/penalties2-review.json).", dismissed)}

theorem dismissed_not_monotone : dismissed.all (·.problem) = true := by decide +kernel

${real.map((l, i) => `/-- ${l.id}: ${REVIEW[l.id]!.why.replace(/-\//g, "- /")} -/\ntheorem exception${i} : (${ld(l)} : Ladder).problem = true := by decide +kernel`).join("\n\n")}

theorem counts : monotone.length = ${ok.length} ∧ noCommonUnit.length = ${apart.length} ∧ exceptions.length = ${real.length} ∧ dismissed.length = ${dismissed.length} := by decide

end UaLaw.Rules.Penalties2
`;
}

// ---------------------------------------------------------------------------------------------------------------
// Quote check: every item of Penalties2.lean against the archive.

/** Each item's quote must sit word for word in the paragraph its anchor names; a fine's numbers must read back from
 * the quote alone (`readItem`), and a warning's or confiscation's quote must be that word. Then the extractor runs
 * again on the archive and must give the same items for every unit in the file. */
function checkQuotes() {
  const src = readFileSync(LEAN, "utf8");
  const paras = new Map(CODES.map((c) => [c.code, new Map(readArchived(c.nreg)!.lines.map((l) => [l.anchor, l.text]))]));
  const fresh = new Map(readAll().flatMap((c) => c.units).map((u) => [ident(u), u]));
  const bad: string[] = [];
  let n = 0, parts = 0;
  const ITEM = /⟨\.(\w+), \.(\w+), \.(\w+), (\d+), (none|some \d+), \.(\w+), (true|false), (true|false), "(n\d+)", ("(?:[^"\\]|\\.)*")⟩/g;
  for (const d of src.matchAll(/^def (\w+) : Part := ⟨\.(\w+), "([^"]+)", "([^"]+)", "(n\d+)", \[\n([\s\S]*?)\]⟩/gm)) {
    parts++;
    const [, name, code, , , , body] = d as unknown as string[];
    const items: Item[] = [...body!.matchAll(ITEM)].map((m) => ({
      kind: m[1] as Kind, unit: m[2] as Unit | "none", base: m[3] as Base, lo: Number(m[4]), hi: m[5] === "none" ? undefined : Number(m[5]!.slice(5)),
      who: m[6] as Who, optional: m[7] === "true", perDay: m[8] === "true", anchor: m[9]!, quote: JSON.parse(m[10]!) as string,
    }));
    for (const it of items) {
      n++;
      const where = `${name} ${it.kind} #${it.anchor}`;
      const para = paras.get(code as CodeId)!.get(it.anchor);
      if (!para) { bad.push(`${where}: no paragraph`); continue; }
      if (!para.includes(it.quote)) { bad.push(`${where}: quote not in its paragraph: ${it.quote}`); continue; }
      if (it.kind !== "fine") {
        if (!new RegExp(`^${it.kind === "warning" ? "попередженн" : "конфіскаці"}[а-яіїє]*$`).test(fold(it.quote).toLowerCase())) bad.push(`${where}: quote does not name the kind: ${it.quote}`);
        continue;
      }
      const r = readItem(it.quote);
      if (!r || r.unit !== it.unit || r.base !== it.base || r.lo !== it.lo || r.hi !== it.hi || r.perDay !== it.perDay)
        bad.push(`${where}: quote reads ${r ? `${r.unit} ${r.base} ${r.lo} to ${r.hi ?? "∞"}${r.perDay ? " per day" : ""}` : "nothing"}, Lean has ${it.unit} ${it.base} ${it.lo} to ${it.hi ?? "∞"}: ${it.quote}`);
    }
    const f = fresh.get(name!);
    const k = (xs: Item[]) => JSON.stringify(xs.map((i) => [i.kind, i.unit, i.base, i.lo, i.hi ?? null, i.who, i.optional, i.perDay, i.anchor, i.quote]));
    if (!f) bad.push(`${name}: no such sanction in the archive now`);
    else if (k(f.items) !== k(items)) bad.push(`${name}: the extractor now reads different items (rerun node tools/penalties2.ts)`);
  }
  if (bad.length) { console.error(bad.join("\n")); process.exit(1); }
  console.log(`${parts} sanctions, ${n} items: every quote found in its paragraph, every number read back from its quote, extractor agrees`);
}

if (import.meta.url === `file://${process.argv[1]}`) {
  if (process.argv.includes("--check")) checkQuotes();
  else await main();
}
