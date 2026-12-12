// Quote fidelity for UaLaw/Rules/Ages.lean: age thresholds in ЦК, СК, КК, КУпАП, КЗпП, the childhood law, the military
// duty and mobilisation laws, the Constitution, the Electoral Code, the civil service law and the road traffic law.
// 1. Every row `r .<act> .<key> <n> "<art>" "<anchor>" "<quote>"` (or `r2 .<act> .<key> <lo> <hi> …`) of `table` in
//    Ages.lean: the quote must appear word for word in the paragraph with that anchor, the paragraph must sit under
//    "Стаття <art>.", and the ages the quote states (`agesOf`) must be exactly [n], or [lo, hi] for a band.
// 2. CONTEXT: quotes for the non-numeric facts the model rests on (which crimes are listed, which categories a licence
//    covers, which parts of a name may change), each with the Lean snippet that encodes it, which must appear verbatim
//    in Ages.lean.
// Reads only the local archive (build/ogd).
//   node tools/rules-ages.ts
import { readFileSync } from "node:fs";
import { readArchived, type Line } from "./html.ts";

const NREG = {
  cc: "435-15", fc: "2947-14", kk: "2341-14", kupap: "8073-10", kzpp: "322-08", child: "2402-14", mil: "2232-12",
  mob: "3543-12", constitution: "254к/96-вр", ec: "396-20", cs: "889-19", road: "3353-12",
} as const;
type ActId = keyof typeof NREG;
const isAct = (a: string): a is ActId => a in NREG;

// ---- Ages stated in a quote ----
// A number (digits or words, "двадцяти одного") followed by "років"/"року"/"рік" or glued to "-річного"/"річного";
// "від N до M років" is one band. Durations look the same ("трьох років"), so quotes are cut to hold only ages.
const UNITS: [string, number][] = [
  ["одного|один|одна", 1], ["двох|два|дві", 2], ["трьох|три", 3], ["чотирьох|чотири", 4], ["п'яти|п'ять", 5],
  ["шести|шість", 6], ["семи|сім", 7], ["восьми|вісім", 8], ["дев'яти|дев'ять", 9],
];
const TEENS: [string, number][] = [
  ["десят", 10], ["одинадцят", 11], ["дванадцят", 12], ["тринадцят", 13], ["чотирнадцят", 14], ["п'ятнадцят", 15],
  ["шістнадцят", 16], ["сімнадцят", 17], ["вісімнадцят", 18], ["дев'ятнадцят", 19],
];
const TENS: [string, number][] = [
  ["двадцят", 20], ["тридцят", 30], ["сорок", 40], ["п'ятдесят", 50], ["шістдесят", 60], ["сімдесят", 70],
];
const alt = (xs: [string, number][]) => xs.map(([w]) => w).join("|");
const WORD = `(?:(?:${alt(TENS)})(?:и|ь|а)?(?:\\s+(?:${alt(UNITS)}))?|(?:${alt(TEENS)})(?:и|ь)?|(?:${alt(UNITS)}))`;
const NUM = `(\\d+|${WORD})`;
const TAIL = `(?:\\s+(?:років|року|рік)(?![\\p{L}])|-?річн\\p{L}*)`;
const START = `(?<![\\p{L}\\d'])`;
const BAND = new RegExp(`${START}від\\s+${NUM}\\s+до\\s+${NUM}${TAIL}`, "gu");
const ONE = new RegExp(`${START}${NUM}${TAIL}`, "gu");

const lookup = (xs: [string, number][], w: string) => xs.find(([re]) => new RegExp(`^(?:${re})`, "u").test(w))?.[1];
/** "двадцяти одного" → 21, "шістнадцяти" → 16, "16" → 16. */
const valueOf = (s: string): number => {
  if (/^\d+$/.test(s)) return Number(s);
  const [first, second] = s.split(/\s+/);
  const ten = lookup(TENS, first!);
  if (ten !== undefined) return ten + (second ? lookup(UNITS, second) ?? NaN : 0);
  return lookup(TEENS, first!) ?? lookup(UNITS, first!) ?? NaN;
};

/** The ages a quote states, in order; a band "від N до M років" gives N and M. */
export const agesOf = (quote: string): number[] => {
  const q = quote.replace(/[’ʼ]/g, "'");
  const found: { at: number; end: number; ages: number[] }[] = [];
  for (const m of q.matchAll(BAND)) found.push({ at: m.index, end: m.index + m[0].length, ages: [valueOf(m[1]!), valueOf(m[2]!)] });
  for (const m of q.matchAll(ONE))
    if (!found.some((f) => m.index >= f.at && m.index < f.end)) found.push({ at: m.index, end: m.index + m[0].length, ages: [valueOf(m[1]!)] });
  return found.sort((a, b) => a.at - b.at).flatMap((f) => f.ages);
};

// ---- Context ----
type Context = { act: ActId; art: string; anchor: string; quote: string; lean: string };
const C = (act: ActId) => (art: string, anchor: string, quote: string, lean: string): Context => ({ act, art, anchor, quote, lean });
const CC = C("cc"), FC = C("fc"), KK = C("kk"), KU = C("kupap"), KZ = C("kzpp"), RD = C("road");

const CONTEXT: Context[] = [
  // Marriage gives full capacity whatever the age; a minor parent may be granted it.
  CC("34", "n215", "У разі реєстрації шлюбу фізичної особи, яка не досягла повноліття, вона набуває повної цивільної дієздатності з моменту реєстрації шлюбу.", "decide (age .cc .majority ≤ y.age) || y.married"),
  CC("35", "n219", "а також неповнолітній особі, яка записана матір'ю або батьком дитини", "(y.parent && decide (age .cc .minorBand ≤ y.age))"),
  // From 14: earnings.
  CC("32", "n195", "самостійно розпоряджатися своїм заробітком, стипендією або іншими доходами", "def disposesEarnings (a : Nat) : Bool := decide (age .cc .minorBand ≤ a)"),
  // Name change with consent: ЦК all three parts, СК the patronymic (parents) or all three (curator).
  CC("295", "n1614", "змінити своє прізвище та (або) власне ім’я, та (або) по батькові за згодою батьків", "| .cc, .parents | .cc, .curator => allParts"),
  CC("295", "n1615", "зміна прізвища та (або) власного імені, та (або) по батькові такої особи здійснюється за згодою піклувальника", "| .cc, .parents | .cc, .curator => allParts"),
  CC("295", "n6483", "{Частина друга статті 295 в редакції Закону № 942-IX від 03.11.2020}", "942-IX of 03.11.2020"),
  FC("149", "n1611", "має право змінити своє по батькові за згодою батьків", "| .fc, .parents => [.patronymic]"),
  FC("149", "n1612", "зміна прізвища та (або) власного імені, та (або) по батькові такої дитини здійснюється за згодою піклувальника", "| .fc, .curator => allParts"),
  FC("149", "n1610", "{Стаття 149 в редакції Закону № 942-IX від 03.11.2020}", "942-IX of 03.11.2020"),
  // КК 22 ч. 2 lists theft and hooliganism (fraud is checked absent below).
  KK("22", "n102", "крадіжку (стаття 185, частина перша статей 262, 308)", "| .theft | .hooliganism => true"),
  KK("22", "n102", "хуліганство (стаття 296)", "| .theft | .hooliganism => true"),
  // КУпАП 13 ч. 2 puts 51 and 173 (and the traffic offences) on general grounds from 16.
  KU("13", "n71", "передбачених статтями 44, 51, 89, 121-127, 130, статтею 139", "| .pettyTheft | .pettyFraud | .pettyHooliganism => true"),
  KU("13", "n71", "статтями 173, 173^2", "| .pettyTheft | .pettyFraud | .pettyHooliganism => true"),
  KU("13", "n71", "вони підлягають адміністративній відповідальності на загальних підставах", "if kupapGeneral d then .admin else .measures"),
  KU("51", "n293", "Дрібне викрадення чужого майна шляхом крадіжки, шахрайства", "inductive Deed | theft | pettyTheft | fraud | pettyFraud"),
  KU("173", "n1726", "Дрібне хуліганство", "| hooliganism | pettyHooliganism"),
  KU("184", "n1821", "Вчинення неповнолітніми діянь, що містять ознаки кримінального правопорушення, відповідальність за які передбачена Кримінальним кодексом України, якщо вони не досягли віку, з якого настає кримінальна відповідальність", "else if broad || decide (age .cc .minorBand ≤ a) then .parentsCrime"),
  // КЗпП 188 ч. 3: students, light work.
  KZ("188", "n1038", "для виконання легкої роботи, що не завдає шкоди здоров’ю і не порушує процесу навчання", "h.parentConsent && h.student && h.light"),
  C("child")("21", "n227", "Порядок застосування праці дітей визначається законодавством України про працю.", "\"порядок\nзастосування праці дітей\" to labour law"),
  // 3353-12 ст. 15: the categories in each bracket.
  RD("15", "n206", "(категорії A1, A)", "| .catA => [.A1, .A]"),
  RD("15", "n207", "(категорії B1, B, C1, C, T)", "| .catB => [.B1, .B, .C1, .C, .T]"),
  RD("15", "n208", "(категорії BE, C1E, CE)", "| .catBE => [.BE, .C1E, .CE]"),
  RD("15", "n209", "(категорії D1, D, D1E, DE, T)", "| .catD => [.D1, .D, .D1E, .DE, .T]"),
];

const srcs = new Map<string, { lines: Line[]; datred: string }>();
const srcOf = (nreg: string) => {
  let s = srcs.get(nreg);
  if (!s) {
    s = readArchived(nreg);
    if (!s) throw new Error(`${nreg}: not in build/ogd (link build/ogd to the main checkout's archive)`);
    srcs.set(nreg, s);
  }
  return s;
};

/** The nearest "Стаття N." heading above a paragraph, as "173^2". */
const artOf = (lines: Line[], i: number): string | undefined => {
  for (let j = i; j >= 0; j--) {
    const m = lines[j]!.text.match(/^Стаття (\d+(?:\^\d+)?)\.(?:\s|$)/);
    if (m) return m[1];
  }
};

const bad: string[] = [];
const found = new Map<string, number>();
const ok = (nreg: string, at: string, quote: string, extra = "") => {
  found.set(nreg, (found.get(nreg) ?? 0) + 1);
  console.log(`ok  ${at.padEnd(28)} "${quote.length > 80 ? quote.slice(0, 77) + "..." : quote}"${extra}`);
};
/** The paragraphs with this anchor under this article that hold the quote; pushes the reason when there are none. */
const locate = (nreg: string, art: string, anchor: string, quote: string, at: string): Line[] => {
  const { lines } = srcOf(nreg);
  const hits = lines.flatMap((l, i) => (l.anchor === anchor ? [i] : []));
  if (!hits.length) { bad.push(`${at}: no such anchor`); return []; }
  const inArt = hits.filter((i) => artOf(lines, i) === art);
  if (!inArt.length) { bad.push(`${at}: paragraph is under ст. ${artOf(lines, hits[0]!)}`); return []; }
  const withQuote = inArt.map((i) => lines[i]!).filter((l) => l.text.replace(/\s+/g, " ").includes(quote));
  if (!withQuote.length) bad.push(`${at}: quote not found: ${quote}`);
  return withQuote;
};
/** The lines of one article, heading included. */
const article = (nreg: string, art: string): Line[] => {
  const { lines } = srcOf(nreg);
  const from = lines.findIndex((l) => l.text.startsWith(`Стаття ${art}. `));
  const to = lines.findIndex((l, j) => j > from && /^Стаття \d/.test(l.text));
  return from < 0 ? [] : lines.slice(from, to < 0 ? undefined : to);
};

const lean = readFileSync(new URL("../UaLaw/Rules/Ages.lean", import.meta.url).pathname, "utf8");

// 1. The rows of `table`.
const ROW = /^\s*(r2?) \.(\w+) \.(\w+) (\d+)(?: (\d+))? "([^"]+)" "(n\d+)" "([^"]+)"/gm;
const rows = [...lean.matchAll(ROW)];
const declared = Number(lean.match(/theorem table_size : table\.length = (\d+)/)?.[1]);
if (rows.length !== declared) bad.push(`Ages.lean: parsed ${rows.length} rows, table_size says ${declared}`);
for (const [, kind, act, key, n, hi, art, anchor, quote] of rows) {
  if (!isAct(act!)) { bad.push(`row ${act}.${key}: unknown act`); continue; }
  if ((kind === "r2") !== (hi !== undefined)) { bad.push(`row ${act}.${key}: ${kind} with ${hi === undefined ? "one age" : "two ages"}`); continue; }
  const nreg = NREG[act];
  const at = `${nreg} ст. ${art} #${anchor}`;
  if (!locate(nreg, art!, anchor!, quote!, at).length) continue;
  const want = hi === undefined ? [Number(n)] : [Number(n), Number(hi)];
  const got = agesOf(quote!);
  if (got.join(",") !== want.join(",")) bad.push(`${at} ${key}: quote states ages [${got.join(", ")}], Lean says [${want.join(", ")}]`);
  else ok(nreg, at, quote!, `  ⇒ ${act}.${key} = ${want.join(" to ")}`);
}

// 2. Context quotes and the Lean that encodes them.
for (const x of CONTEXT) {
  const nreg = NREG[x.act];
  const at = `${nreg} ст. ${x.art} #${x.anchor}`;
  if (!locate(nreg, x.art, x.anchor, x.quote, at).length) continue;
  if (!lean.includes(x.lean)) { bad.push(`${at}: Lean has no "${x.lean}"`); continue; }
  ok(nreg, at, x.quote, "  (context)");
}

// 3. Absences the model rests on.
{
  // КК 22 ч. 2 does not list fraud (ст. 190): `kkListed .fraud = false`.
  const p = srcOf(NREG.kk).lines.find((l) => l.anchor === "n102")?.text ?? "";
  if (/шахрайств|статт[яі] 190\b/.test(p)) bad.push(`${NREG.kk} ст. 22 #n102 now lists fraud: update kkListed`);
  else console.log(`ok  ${NREG.kk} ст. 22 #n102 does not list fraud (ст. 190)`);
  // СК 149: no paragraph lets a 14 year old change her surname or first name with the parents' consent.
  const fc = article(NREG.fc, "149").filter((l) => /чотирнадцяти років/.test(l.text) && /за згодою (батьків|одного з батьків)/.test(l.text));
  if (!fc.length || fc.some((l) => /змінити своє прізвище|власне ім/.test(l.text))) bad.push(`${NREG.fc} ст. 149: the consent clauses changed, recheck withConsent`);
  else console.log(`ok  ${NREG.fc} ст. 149: with the parents' consent, a 14 year old may change only the patronymic (${fc.length} paragraphs)`);
  // 2402-14 ст. 21 names no hiring age below 15 (no 14-year exception as in КЗпП 188 ч. 3).
  const ch = article(NREG.child, "21").filter((l) => /14-річн|чотирнадцят/.test(l.text));
  if (ch.length) bad.push(`${NREG.child} ст. 21 now mentions 14: update childLawMayHire`);
  else console.log(`ok  ${NREG.child} ст. 21 names no hiring age below 15`);
}

if (bad.length) { console.error(bad.join("\n")); process.exit(1); }
for (const [nreg, k] of found) console.log(`${k} quotes found word for word in ${nreg} (edition ${srcs.get(nreg)!.datred})`);
