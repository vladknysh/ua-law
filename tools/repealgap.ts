// Lexifina E1, "repeal before replacement": an act or provision stops on D1 while the rules meant to replace it start
// only on D2 > D1, so for a while nothing governs the matter. Two passes:
//   text: a law (or code) in force whose final provisions repeal something ("Визнати такими, що втратили чинність") and
//         time that repeal earlier than the law's own commencement: the repeal point is named among the "крім"
//         exceptions that take effect on publication, or the repeal paragraph carries its own earlier date.
//   register: build/ogd/cards.csv `history` ("yyyymmdd:3:<nreg>" = lost force on that day by that act, ":1:" = entered
//         into force; codes inferred from known acts, the event dictionary is not in the archive). An act that lost force
//         on D1 by X where X entered into force on D2 > D1 + 1.
// A third, broad kind in the text pass ("delayed-part"): the old act goes at commencement while parts of the new one
// start later. Read on a sample of 20, it found transitional bridges, new duties and funding steps, no gap.
// Writes build/repealgap.json and checks the quotes and dates in UaLaw/Cases/RepealGap.lean (exits non-zero on a
// mismatch). Notes and hand verdicts: docs/repealgap-notes.md.
//   node tools/repealgap.ts
import { readFileSync, writeFileSync } from "node:fs";
import { ACTS, laws } from "./acts.ts";
import { readArchived, readArchivedOld, type Line } from "./html.ts";

const ROOT = new URL("../", import.meta.url).pathname;
const MONTHS = ["січня", "лютого", "березня", "квітня", "травня", "червня", "липня", "серпня", "вересня", "жовтня", "листопада", "грудня"];
const DATE = String.raw`(\d{1,2})\s+(${MONTHS.join("|")})\s+(\d{4})\s+(?:року|р\.)`;
const ymd = (d: string, m: string, y: string) => `${y}${String(MONTHS.indexOf(m) + 1).padStart(2, "0")}${d.padStart(2, "0")}`;

/** When a provision takes effect: a calendar day, an offset from publication, the act's own commencement, or an event
 * no date can be put on (the end of martial law, another law's adoption). */
type When =
  | { kind: "date"; d: string }
  | { kind: "pub"; days: number; months: number }
  | { kind: "main" }
  | { kind: "event"; text: string };

const NUM: Record<string, number> = {
  один: 1, одного: 1, одна: 1, два: 2, двох: 2, три: 3, трьох: 3, чотири: 4, "п'ять": 5, шість: 6, шести: 6, сім: 7,
  вісім: 8, "дев'ять": 9, десять: 10, дванадцять: 12, п: 0, вісімнадцять: 18, "двадцять чотири": 24, тридцять: 30,
  "сорок п'ять": 45, шістдесят: 60, дев: 0, "дев'яносто": 90, "сто вісімдесят": 180,
};
const num = (w: string) => (/^\d+$/.test(w) ? +w : NUM[w.replace(/[’ʼ`]/g, "'")]);

/** The timing a clause states, or undefined when it states none. */
function whenOf(t: string): When | undefined {
  t = t.replace(/[’ʼ`]/g, "'");
  const d = t.match(new RegExp(String.raw`(?:з|із)\s+${DATE}`, "u"));
  // "через шість місяців з дня його опублікування", "через рік після опублікування", "через 90 днів з дня …"
  const rel = t.match(/через\s+((?:\d+|[а-яіїєґ']+(?:\s+(?:чотири|п'ять|вісімдесят))?))?\s*(дн\S*|місяц\S*|рок\S*|рік)\s+(?:з дня|після|від дня)\s+(?:(?:його|її|цього\s+\S+)\s+)?(опублікування|набрання\s+(?:ним\s+)?чинності\s+(?:цим\s+\S+)?)/u);
  if (/воєнного стану|надзвичайного стану|набрання чинності законом|прийняття закону|набрання чинності Законом України/u.test(t) && !d && !rel)
    return { kind: "event", text: t.slice(0, 160) };
  if (d) return { kind: "date", d: ymd(d[1]!, d[2]!, d[3]!) };
  if (rel) {
    const n = rel[1] ? num(rel[1]) : 1;
    if (n === undefined) return { kind: "event", text: rel[0] };
    const unit = rel[2]!;
    const days = /^дн/.test(unit) ? n : 0, months = /^місяц/.test(unit) ? n : /^(рок|рік)/.test(unit) ? 12 * n : 0;
    if (/набрання/.test(rel[3]!)) return { kind: "event", text: rel[0] }; // relative to commencement: rare, not compared
    return { kind: "pub", days, months };
  }
  if (/з дня,?\s+наступного за днем (?:його\s+)?опублікування/u.test(t)) return { kind: "pub", days: 1, months: 0 };
  if (/з дня (?:його\s+)?опублікування/u.test(t)) return { kind: "pub", days: 0, months: 0 };
  if (/з дня набрання чинності цим (?:Законом|Кодексом)|одночасно з набранням чинності цим/u.test(t)) return { kind: "main" };
  return undefined;
}

/** Calendar day of a timing, given the publication day (yyyymmdd); undefined for an event. */
function dayOf(w: When, pub: string | undefined, main?: string): string | undefined {
  if (w.kind === "date") return w.d;
  if (w.kind === "main") return main;
  if (w.kind === "event" || !pub) return undefined;
  const t = new Date(Date.UTC(+pub.slice(0, 4), +pub.slice(4, 6) - 1 + w.months, +pub.slice(6) + w.days));
  return t.toISOString().slice(0, 10).replaceAll("-", "");
}

// ---- register -------------------------------------------------------------------------------------------------------
function parseCsv(text: string): Record<string, string>[] {
  const rows: string[][] = [];
  let row: string[] = [], cell = "", q = false;
  for (let i = 0; i < text.length; i++) {
    const c = text[i]!;
    if (q) { if (c === '"' && text[i + 1] === '"') { cell += '"'; i++; } else if (c === '"') q = false; else cell += c; }
    else if (c === '"') q = true;
    else if (c === ",") { row.push(cell); cell = ""; }
    else if (c === "\n") { row.push(cell.replace(/\r$/, "")); rows.push(row); row = []; cell = ""; }
    else cell += c;
  }
  const [head, ...rest] = rows;
  return rest.map((r) => Object.fromEntries(head!.map((h, i) => [h, r[i] ?? ""])));
}
const cards = parseCsv(readFileSync(`${ROOT}build/ogd/cards.csv`, "utf8"));
const card = new Map(cards.map((c) => [c.nreg!, c]));
type Ev = { d: string; k: string; by: string[] };
const events = (nreg: string): Ev[] =>
  (card.get(nreg)?.history ?? "").split("|").filter(Boolean).map((h) => { const [d, k, a] = h.split(":"); return { d: d!, k: k!, by: (a ?? "").split(",").filter(Boolean) }; });
const inForce = (nreg: string) => events(nreg).filter((e) => e.k === "1").map((e) => e.d).sort()[0];
/** First official publication (yyyymmdd): the earliest dated entry of the card's `publics`. */
const published = (nreg: string) => (card.get(nreg)?.publics ?? "").split("|").map((p) => p.split(":")[0]!).filter((d) => /^\d{8}$/.test(d) && d > "1900").sort()[0];
const plus1 = (d: string) => new Date(Date.UTC(+d.slice(0, 4), +d.slice(4, 6) - 1, +d.slice(6) + 1)).toISOString().slice(0, 10).replaceAll("-", "");

type RegHit = { lost: string; lostTitle: string; on: string; by: string; byInForce: string; everInForce: boolean };
const register: RegHit[] = [];
// Same-title successors were tried too ("Про Митний тариф України" 2001, 2013, 2020, 2022): 6 flags, all false. The
// card list holds only acts in force and some repealed ones, so the successor in between is often missing.
for (const c of cards) for (const e of events(c.nreg!)) {
  if (e.k !== "3" || e.d >= "29990101") continue; // 30000101: "after martial law ends", no date yet
  const everInForce = events(c.nreg!).some((x) => x.k === "1" && x.d <= e.d);
  for (const x of e.by) {
    const d2 = inForce(x);
    // One day apart is the register's convention (the last day in force, then the successor), not a gap.
    if (d2 && d2 > plus1(e.d) && d2 < "29990101") register.push({ lost: c.nreg!, lostTitle: c.nazva!, on: e.d, by: x, byInForce: d2, everInForce });
  }
}

// ---- text -----------------------------------------------------------------------------------------------------------
type Quote = { anchor: string; text: string };
type TextHit = {
  rada: string; title: string; pub?: string;
  commence: Quote; main: When; mainDay?: string;   // the act's own commencement
  repeal: Quote; repealed: string; whenRepeal: When; repealDay?: string; via: string; // the repeal and its timing
  kind: "repeal-first" | "delayed-part";
  gapDays?: number;                                 // repeal-first: days between the repeal and the commencement
  later?: { anchor: string; text: string; day?: string }[]; // delayed-part: this act's provisions that start later
};
const COMMENCE = /^(?:\d+(?:\^\d+)?\.\s+)?(?:Цей|Даний)\s+(?:Закон|Кодекс)\s+набирає\s+чинності/u;
const REPEAL = /(?:[Вв]изнати|вважати)\s+так\S+,\s+що\s+втрат\S+\s+чинн\S+/u;
const POINT = /^(\d+)(?:\^(\d+))?\.\s/;
const SUB = /^(\d+)(?:\^(\d+))?\)\s/;
const END = /^(?:Президент України|Голова Верховної Ради|РОЗДІЛ|Розділ\s+[IVXLC]+|ПЕРЕХІДНІ|Перехідні положення|Додаток)/u;

/** "пунктів 2 і 3", "пункту 5", "підпункту 3 пункту 2", "підпунктів 1 і 2 пункту 15" in one exception item, as
 * point/sub-point pairs ("2", "2.3"). Only points of "this section" or with no section named. */
function targetsOf(item: string): string[] {
  const out: string[] = [];
  // "2 і 3", "18, 19", "4-9" (a range: every number in it)
  const list = (s: string) => s.split(/,\s*|\s+(?:і|та|й)\s+/u).flatMap((x) => {
    const r = x.match(/^(\d+)\s*[-–]\s*(\d+)$/);
    return r ? Array.from({ length: Math.max(0, +r[2]! - +r[1]! + 1) }, (_, i) => String(+r[1]! + i)) : [x];
  }).filter((x) => /^\d+(\^\d+)?$/.test(x));
  for (const m of item.matchAll(/підпункт(?:у|ів|и)\s+([\d^,\sіта-]+?)\s+пункт(?:у|ів)\s+(\d+(?:\^\d+)?)(?![\d^])(\s+розділу\s+[IVXLC]+)?/gu))
    if (!m[3] || /цього/.test(item)) for (const s of list(m[1]!.trim())) out.push(`${m[2]}.${s}`);
  const rest = item.replace(/підпункт\S*\s+[\d^,\sіта-]+?\s+пункт\S*\s+\d+(?:\^\d+)?/gu, "");
  for (const m of rest.matchAll(/(?<![\p{L}])пункт(?:у|ів|и)\s+([\d^,\sіта-]+?)(?=\s+(?:цього|цієї|розділу|які|який|що|набира|вводит|$)|[,;:.]?$)/gu)) {
    const after = rest.slice(m.index! + m[0].length, m.index! + m[0].length + 40);
    if (/^\s*розділу\s+[IVXLC]+/u.test(after) && !/^\s*розділу\s+[IVXLC]+\s+цього/u.test(after)) continue;
    for (const s of list(m[1]!.trim())) out.push(s);
  }
  return out;
}

const hits: TextHit[] = [];
let commencing = 0, withExceptions = 0, withRepeal = 0;
const corpus = new Map<string, Line[]>();
for (const spec of [...ACTS, ...laws()]) {
  const src = readArchived(spec.rada) ?? readArchivedOld(spec.rada);
  if (!src) continue;
  const ls = src.lines;
  corpus.set(spec.rada, ls);
  const ci = ls.findIndex((l) => COMMENCE.test(l.text));
  if (ci < 0) continue;
  commencing++;
  // The final section: back to its heading, forward to the signature or the next section.
  let from = ci; while (from > 0 && !/ПРИКІНЦЕВІ|Прикінцеві|ЗАКЛЮЧНІ|Заключні/u.test(ls[from]!.text) && !/^Розділ|^РОЗДІЛ/u.test(ls[from]!.text)) from--;
  let to = ci + 1; while (to < ls.length && !END.test(ls[to]!.text)) to++;
  const c = ls[ci]!.text;
  const mainClause = c.split(/,?\s+крім/u)[0]!;
  const main = whenOf(mainClause) ?? { kind: "event", text: mainClause };
  // Exceptions: inline after "крім", or one per following paragraph until the next numbered point.
  const exc: { targets: string[]; when?: When; text: Quote }[] = [];
  if (/крім/u.test(c)) {
    withExceptions++;
    const inline = c.slice(c.search(/крім/u));
    const items: Quote[] = inline.replace(/^крім:?\s*/u, "").length > 3 ? [{ anchor: ls[ci]!.anchor, text: inline }] : [];
    for (let j = ci + 1; j < to && !POINT.test(ls[j]!.text); j++) if (!ls[j]!.text.startsWith("{")) items.push({ anchor: ls[j]!.anchor, text: ls[j]!.text });
    // Several targets can share one timing ("пунктів 2 і 3 …, які набирають чинності з дня опублікування"); an item
    // without its own timing takes the next one ("пункту 4; пункту 7, які набирають чинності …").
    let pending: string[] = [];
    for (const it of items) for (const part of it.text.split(/;\s*/u)) {
      const tg = targetsOf(part);
      const w = whenOf(part.replace(/^.*?(набира|вводит)/u, "$1"));
      pending.push(...tg);
      if (w && /набира|вводит/u.test(part)) { exc.push({ targets: pending, when: w, text: it }); pending = []; }
    }
  }
  // Repeal points of the final section, each with its sub-points.
  for (let j = from; j < to; j++) {
    const t = ls[j]!.text;
    if (!REPEAL.test(t) || t.startsWith("{")) continue;
    const p = t.match(POINT);
    const point = p ? (p[2] ? `${p[1]}^${p[2]}` : p[1]!) : undefined;
    // A repeal clause inside a sub-point ("3) визнати таким, що втратив чинність …") belongs to the point above it.
    let parent = point;
    if (!parent && SUB.test(t)) for (let k = j - 1; k >= from; k--) { const q = ls[k]!.text.match(POINT); if (q) { parent = q[2] ? `${q[1]}^${q[2]}` : q[1]!; break; } }
    if (!parent) continue;
    withRepeal++;
    const own = whenOf(t.slice(t.search(REPEAL)));
    const subs: { sub?: string; line: Line }[] = [];
    if (point && /:\s*$/u.test(t)) for (let k = j + 1; k < to && !POINT.test(ls[k]!.text); k++) {
      const s = ls[k]!.text.match(SUB);
      if (s) subs.push({ sub: s[2] ? `${s[1]}^${s[2]}` : s[1]!, line: ls[k]! });
      else if (!ls[k]!.text.startsWith("{") && !subs.length) subs.push({ line: ls[k]! }); // unnumbered list lines
    }
    if (!subs.length) subs.push({ sub: point ? undefined : t.match(SUB)?.[1], line: ls[j]! });
    const pub = published(spec.rada);
    const mainDay = dayOf(main, pub);
    for (const s of subs) {
      const key = s.sub ? `${parent}.${s.sub}` : parent;
      const ex = exc.find((e) => e.targets.includes(key)) ?? exc.find((e) => e.targets.includes(parent!));
      // A dated list item ("5) з 1 січня 2013 року Закон України …") carries its own timing.
      const item = s.line !== ls[j] ? s.line.text.match(new RegExp(String.raw`^\d+(?:\^\d+)?\)\s+((?:з|із)\s+${DATE})`, "u"))?.[1] : undefined;
      const mine = item ? whenOf(item) : own;
      const w: When = mine ?? ex?.when ?? { kind: "main" };
      const via = mine ? "own date" : ex ? `exception ${key}` : "main";
      const repealDay = dayOf(w, pub, mainDay);
      const earlier = repealDay && mainDay ? repealDay < mainDay : w.kind !== "main" && w.kind !== "event" && main.kind === "event";
      const base = { rada: spec.rada, title: spec.title, pub, commence: { anchor: ls[ci]!.anchor, text: c }, main, mainDay, repeal: { anchor: s.line.anchor, text: s.line.text }, repealed: s.line.text.slice(0, 200), whenRepeal: w, repealDay, via };
      if (!earlier) {
        // Broad kind: the old act goes when this one starts, but parts of this one start later (a date after the
        // commencement, or an event), and the repeal keeps nothing of the old act ("крім") to bridge them.
        const atMain = w.kind === "main" || (repealDay !== undefined && repealDay === mainDay);
        const anAct = /(Закон|Кодекс|Декрет)\S*\s+(?:України\s+)?["«“]|кодекс України/u.test(s.line.text) && !/Про внесення змін|Про внесення доповнень|Про введення в дію/u.test(s.line.text);
        const later = exc.filter((e) => e.when && (e.when.kind === "event" ? main.kind !== "event" : (dayOf(e.when, pub, mainDay) ?? "") > (mainDay ?? "99999999")));
        if (atMain && anAct && !/крім/u.test(s.line.text + t) && later.length)
          hits.push({ ...base, kind: "delayed-part", later: later.map((e) => ({ anchor: e.text.anchor, text: e.text.text.slice(0, 300), day: e.when!.kind === "event" ? undefined : dayOf(e.when!, pub, mainDay) })) });
        continue;
      }
      const gapDays = repealDay && mainDay ? (Date.parse(`${mainDay.slice(0, 4)}-${mainDay.slice(4, 6)}-${mainDay.slice(6)}`) - Date.parse(`${repealDay.slice(0, 4)}-${repealDay.slice(4, 6)}-${repealDay.slice(6)}`)) / 864e5 : undefined;
      hits.push({ ...base, kind: "repeal-first", gapDays });
    }
  }
}

// ---- Lean quotes ----------------------------------------------------------------------------------------------------
// UaLaw/Cases/RepealGap.lean quotes the official text as ⟨"rada", "anchor", "text"⟩; a quote followed by a date
// (⟨…⟩, 20160501) must state that date in its words.
const LEAN = readFileSync(`${ROOT}UaLaw/Cases/RepealGap.lean`, "utf8");
const para = new Map([...corpus].flatMap(([rada, ls]) => ls.map((l) => [`${rada}#${l.anchor}`, l.text] as const)));
const leanErrors: string[] = [];
let leanQuotes = 0;
for (const m of LEAN.matchAll(/⟨"([^"]+)", "([^"]+)",\s*"((?:[^"\\]|\\.)*)"⟩(?:, (\d{8}))?/g)) {
  leanQuotes++;
  const [, rada, anchor, raw, day] = m, text = raw!.replace(/\\(.)/g, "$1"), src = para.get(`${rada}#${anchor}`);
  if (!src?.includes(text)) leanErrors.push(`${rada}#${anchor}: quote not in the official paragraph: ${text.slice(0, 80)}`);
  const d = text.match(new RegExp(DATE, "u"));
  if (day && (!d || ymd(d[1]!, d[2]!, d[3]!) !== day)) leanErrors.push(`${rada}#${anchor}: row says ${day}, quote says ${d?.[0] ?? "no date"}`);
}
// Values the Lean file takes from the register: `-- register <nreg> published|inForce yyyymmdd` (a day) or
// `-- register <nreg> events` followed by a `def … := [(day, event), …]` that must equal the card's history.
for (const m of LEAN.matchAll(/-- register (\S+) (published|inForce) (\d{8})/g)) {
  leanQuotes++;
  const [, nreg, field, day] = m;
  const got = field === "published" ? published(nreg!) : inForce(nreg!);
  if (got !== day) leanErrors.push(`register ${nreg} ${field}: Lean says ${day}, cards.csv says ${got}`);
}
for (const m of LEAN.matchAll(/-- register (\S+) events\n[\s\S]*?:=\s*\[([^\]]*)\]/g)) {
  leanQuotes++;
  const lean = [...m[2]!.matchAll(/\((\d{8}), (\d+)\)/g)].map((p) => `${p[1]}:${p[2]}`).join(" ");
  const card = events(m[1]!).map((e) => `${e.d}:${e.k}`).join(" ");
  if (lean !== card) leanErrors.push(`register ${m[1]} events: Lean says ${lean}, cards.csv says ${card}`);
}

writeFileSync(`${ROOT}build/repealgap.json`, JSON.stringify({ commencing, withExceptions, withRepeal, text: hits, register }, null, 1));
console.log(`${commencing} acts state their commencement, ${withExceptions} with exceptions; ${withRepeal} repeal clauses in final provisions`);
const first = hits.filter((h) => h.kind === "repeal-first"), delayed = hits.filter((h) => h.kind === "delayed-part");
console.log(`text, repeal-first: ${first.length} repeals timed before the act's own commencement, in ${new Set(first.map((h) => h.rada)).size} acts`);
for (const h of first) console.log(`  ${h.rada}#${h.repeal.anchor} ${h.via}: repeal ${h.repealDay ?? JSON.stringify(h.whenRepeal)} < act ${h.mainDay ?? JSON.stringify(h.main).slice(0, 80)} (${h.gapDays ?? "?"} days) | ${h.repealed.slice(0, 110)}`);
console.log(`text, delayed-part: ${delayed.length} acts repealed at commencement while parts of the repealing act start later, in ${new Set(delayed.map((h) => h.rada)).size} acts`);
for (const h of delayed) console.log(`  ${h.rada}#${h.repeal.anchor} | ${h.repealed.slice(0, 90)} | later: ${h.later!.map((l) => `#${l.anchor} ${l.day ?? "event"}`).join(", ")}`);
console.log(`register: ${register.length} acts lost force more than a day before the act that repealed them entered into force`);
for (const r of register) console.log(`  ${r.lost} "${r.lostTitle.slice(0, 60)}" lost ${r.on} by ${r.by}, in force ${r.byInForce}${r.everInForce ? "" : " (the repealed act never entered into force)"}`);
console.log(`UaLaw/Cases/RepealGap.lean: ${leanQuotes} quotes and register dates checked`);
for (const e of leanErrors) console.error(`  ${e}`);
if (leanErrors.length) process.exit(1);
