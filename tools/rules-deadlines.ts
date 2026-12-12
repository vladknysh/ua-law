// Quote fidelity for UaLaw/Rules/Deadlines.lean: appeal, cassation and review terms in ЦПК (1618-15), ГПК (1798-12),
// КАС (2747-15), КПК (4651-17) and КУпАП (8073-10).
// 1. Every row `r .<code> .<step> <n> .<unit> "<art>" "<anchor>" "<quote>"` of `table` in Deadlines.lean: the quote must
//    appear word for word in the paragraph with that anchor, the paragraph must sit under "Стаття <art>.", and the
//    quote must state exactly one time limit (tools/terms.ts `limitsOf`), equal to the row's number and unit.
// 2. CONTEXT: quotes for the non-numeric facts the model rests on (who the cap binds, what starts the clock), each with
//    the Lean snippet that encodes it, which must appear verbatim in Deadlines.lean.
// Reads only the local archive (build/ogd).
//   node tools/rules-deadlines.ts
import { readFileSync } from "node:fs";
import { readArchived, type Line } from "./html.ts";
import { limitsOf } from "./terms.ts";

const NREG = { tspk: "1618-15", hpk: "1798-12", kas: "2747-15", kpk: "4651-17", kupap: "8073-10" } as const;
type CodeId = keyof typeof NREG;
const isCode = (c: string): c is CodeId => c in NREG;

type Context = { code: CodeId; art: string; anchor: string; quote: string; lean: string };
const C = (code: CodeId) => (art: string, anchor: string, quote: string, lean: string): Context => ({ code, art, anchor, quote, lean });
const TS = C("tspk"), HP = C("hpk"), KA = C("kas"), KP = C("kpk"), KU = C("kupap");

const CONTEXT: Context[] = [
  // Counting: the day of the event is not counted.
  TS("123", "n6868", "Перебіг процесуального строку починається з наступного дня після відповідної календарної дати або настання події", "the day of the event\n  is not counted"),
  HP("116", "n2314", "Перебіг процесуального строку починається з наступного дня після відповідної календарної дати або настання події", "the day of the event\n  is not counted"),
  KA("120", "n10384", "Перебіг процесуального строку починається з наступного дня після відповідної календарної дати або настання події", "the day of the event\n  is not counted"),
  // The term runs from the full text.
  TS("354", "n8571", "або якщо розгляд справи (вирішення питання) здійснювався без повідомлення (виклику) учасників справи, зазначений строк обчислюється з дня складення повного судового рішення", "def Decision.start (d : Decision) : Nat := if d.fullLater then d.fullMade else d.announced"),
  HP("256", "n3545", "або якщо розгляд справи (вирішення питання) здійснювався без повідомлення (виклику) учасників справи, зазначений строк обчислюється з дня складення повного судового рішення", "def Decision.start (d : Decision) : Nat := if d.fullLater then d.fullMade else d.announced"),
  KA("295", "n11905", "або якщо розгляд справи здійснювався в порядку письмового провадження, зазначений строк обчислюється з дня складення повного судового рішення", "| .kas, .judgment | .kas, .ruling => .writtenCase"),
  KA("329", "n12143", "або якщо розгляд справи (вирішення питання) здійснювався без повідомлення (виклику) учасників справи, зазначений строк обчислюється з дня складення повного судового рішення", "| _, _ => .noNoticeCaseOrQuestion"),
  TS("390", "n8811", "або якщо розгляд справи (вирішення питання) здійснювався без повідомлення (виклику) учасників справи", "| _, _ => .noNoticeCaseOrQuestion"),
  // Late service gives a right to renewal.
  TS("354", "n8572", "Учасник справи, якому повне рішення або ухвала суду не були вручені у день його (її) проголошення або складення, має право на поновлення пропущеного строку на апеляційне оскарження", "decide (d.start < d.served) && decide (f.day ≤ d.served + num c st.late)"),
  HP("256", "n3546", "Учасник справи, якому повне рішення або ухвала суду не були вручені у день його (її) проголошення або складення, має право на поновлення пропущеного строку на апеляційне оскарження", "decide (d.start < d.served) && decide (f.day ≤ d.served + num c st.late)"),
  KA("295", "n11906", "Учасник справи, якому повне рішення або ухвала суду не були вручені у день його (її) проголошення або складення, має право на поновлення пропущеного строку на апеляційне оскарження", "decide (d.start < d.served) && decide (f.day ≤ d.served + num c st.late)"),
  // Other good reasons.
  TS("354", "n8575", "Строк на апеляційне оскарження може бути також поновлений в разі пропуску з інших поважних причин", "| goodReason"),
  // The cap: whom it binds and its exceptions.
  TS("358", "n8617", "Незалежно від поважності причин пропуску строку на апеляційне оскарження суд апеляційної інстанції відмовляє у відкритті апеляційного провадження", "| .tspk, _ | .hpk, _ => true"),
  TS("358", "n8618", "подання апеляційної скарги особою, не повідомленою про розгляд справи або не залученою до участі в ній, якщо суд ухвалив рішення про її права, свободи, інтереси та (або) обов’язки", "| _, f => f.notNotified || f.forceMajeure"),
  TS("358", "n8619", "пропуску строку на апеляційне оскарження внаслідок виникнення обставин непереборної сили", "| _, f => f.notNotified || f.forceMajeure"),
  HP("261", "n3594", "пропуску строку на апеляційне оскарження внаслідок виникнення обставин непереборної сили", "| _, f => f.notNotified || f.forceMajeure"),
  TS("394", "n8858", "пропуску строку на касаційне оскарження внаслідок виникнення обставин непереборної сили", "| _, f => f.notNotified || f.forceMajeure"),
  HP("293", "n3834", "пропуску строку на касаційне оскарження внаслідок виникнення обставин непереборної сили", "| _, f => f.notNotified || f.forceMajeure"),
  KA("299", "n11950", "крім випадків подання апеляційної скарги суб’єктом владних повноважень у справі, про розгляд якої він не був повідомлений або до участі в якій він не був залучений", "| .kas, f => f.notNotified"),
  KA("333", "n12187", "крім випадків подання касаційної скарги суб’єктом владних повноважень у справі, про розгляд якої він не був повідомлений або до участі в якій він не був залучений", "| .kas, p => p == .authority"),
  // КАС 363: two knowledge standards for the same event.
  KA("363", "n13924", "дізналася або повинна була дізнатися про набуття цим рішенням статусу остаточного", "| .kas, .reviewIntl | .kas, .reviewNew => .should"),
  KA("363", "n13928", "коли така особа дізналася або могла дізнатися про набуття цим рішенням статусу остаточного", "| _, _ => .could"),
  // КПК: the clock starts at service; renewal without a cap.
  KP("395", "n3287", "Для особи, яка перебуває під вартою, строк подачі апеляційної скарги обчислюється з моменту вручення їй копії судового рішення.", "def kpkStart (k : KpkCase) : Nat := if k.custody || k.noSummons then k.copyServed else k.announced"),
  KP("395", "n3288", "строк апеляційного оскарження для такої особи обчислюється з дня отримання нею копії судового рішення", "def kpkStart (k : KpkCase) : Nat := if k.custody || k.noSummons then k.copyServed else k.announced"),
  KP("426", "n3508", "засудженим, який тримається під вартою, - в той самий строк з дня вручення йому копії судового рішення", "def kpkStart"),
  KP("117", "n1314", "Пропущений із поважних причин строк має бути поновлений за клопотанням заінтересованої особи ухвалою слідчого судді, суду.", "term? .kpk .appealCap,"),
  // КУпАП 289/291 vs КАС 286: which rulings count from entry into force, and when that is.
  KU("289", "n4503", "щодо постанов по справі про адміністративні правопорушення у сфері забезпечення безпеки дорожнього руху, зафіксовані в автоматичному режимі, безпеки на автомобільному транспорті, зафіксовані за допомогою засобів фото- і кінозйомки, відеозапису, у тому числі в автоматичному режимі, постанов у справі про адміністративні правопорушення, передбачені статтею 132^2 цього Кодексу, та/або про порушення правил зупинки, стоянки, паркування транспортних засобів, зафіксовані в режимі фотозйомки (відеозапису)", "| .roadAuto | .autoTransportPhoto | .art132_2 | .parkingPhoto => true"),
  KU("291", "n4508", "набирає законної сили після її вручення особі або отримання поштового повідомлення про вручення або про відмову в її отриманні, або повернення поштового відправлення з позначкою про невручення", "served : Bool := true"),
  KU("291", "n4990", "передбачені статтею 132^2 цього Кодексу, набирає законної сили після її вручення особі", "kupapLast .art132_2 o = 25"),
  KU("294", "n4524", "Апеляційна скарга, подана після закінчення цього строку, повертається апеляційним судом особі, яка її подала, якщо вона не заявляє клопотання про поновлення цього строку", "term? .kupap .appealCap]"),
  KU("294", "n4537", "Постанова апеляційного суду набирає законної сили негайно після її винесення, є остаточною й оскарженню не підлягає.", "term? .kupap .cassation,"),
  // ГПК 273: no extension of the appeal hearing (the article ends at part 3).
  HP("273", "n3682", "Апеляційна скарга на ухвалу, постанову суду першої інстанції у справах про банкрутство", "term? .hpk .hearAppealExtra = none"),
];

const UNIT = { day: "day", month: "month", year: "year" } as const;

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

/** The nearest "Стаття N." heading above a paragraph, as "297^2"; handles "Стаття 422^1.". */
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
  console.log(`ok  ${at.padEnd(26)} "${quote.length > 80 ? quote.slice(0, 77) + "..." : quote}"${extra}`);
};
/** The paragraph with this anchor under this article, if the quote is in it; else pushes the reason. */
const locate = (nreg: string, art: string, anchor: string, quote: string, at: string): boolean => {
  const { lines } = srcOf(nreg);
  const hits = lines.flatMap((l, i) => (l.anchor === anchor ? [i] : []));
  if (!hits.length) { bad.push(`${at}: no such anchor`); return false; }
  const inArt = hits.filter((i) => artOf(lines, i) === art);
  if (!inArt.length) { bad.push(`${at}: paragraph is under ст. ${artOf(lines, hits[0]!)}`); return false; }
  if (!inArt.some((i) => lines[i]!.text.replace(/\s+/g, " ").includes(quote))) { bad.push(`${at}: quote not found: ${quote}`); return false; }
  return true;
};

const lean = readFileSync(new URL("../UaLaw/Rules/Deadlines.lean", import.meta.url).pathname, "utf8");

// 1. The rows of `table`.
const ROW = /^\s*r \.(\w+) \.(\w+) (\d+) \.(\w+) "([^"]+)" "(n\d+)" "([^"]+)"/gm;
const rows = [...lean.matchAll(ROW)];
const declared = Number(lean.match(/theorem table_size : table\.length = (\d+)/)?.[1]);
if (rows.length !== declared) bad.push(`Deadlines.lean: parsed ${rows.length} rows, table_size says ${declared}`);
for (const [, code, step, n, unit, art, anchor, quote] of rows) {
  if (!isCode(code!)) { bad.push(`row ${code}.${step}: unknown code`); continue; }
  const nreg = NREG[code];
  const at = `${nreg} ст. ${art} #${anchor}`;
  if (!locate(nreg, art!, anchor!, quote!, at)) continue;
  const lims = limitsOf(quote!);
  const want = `${n} ${UNIT[unit as keyof typeof UNIT]}`;
  if (lims.length !== 1) bad.push(`${at} ${step}: quote states ${lims.length} limits (${lims.map((l) => l.key).join(", ")}), expected exactly ${want}`);
  else if (lims[0]!.key !== want) bad.push(`${at} ${step}: quote says ${lims[0]!.key}, Lean says ${want}`);
  else ok(nreg, at, quote!, `  ⇒ ${code}.${step} = ${want}`);
}

// 2. Context quotes and the Lean that encodes them.
for (const x of CONTEXT) {
  const nreg = NREG[x.code];
  const at = `${nreg} ст. ${x.art} #${x.anchor}`;
  if (!locate(nreg, x.art, x.anchor, x.quote, at)) continue;
  if (!lean.includes(x.lean)) { bad.push(`${at}: Lean has no "${x.lean}"`); continue; }
  ok(nreg, at, x.quote, "  (context)");
}

// ГПК 273 has three parts and no extension clause; ЦПК 371 and КАС 309 have one.
{
  const { lines } = srcOf(NREG.hpk);
  const from = lines.findIndex((l) => l.text.startsWith("Стаття 273. "));
  const to = lines.findIndex((l, j) => j > from && /^Стаття \d/.test(l.text));
  const ext = lines.slice(from, to).some((l) => /продовжити строк розгляду/.test(l.text));
  if (ext) bad.push(`${NREG.hpk} ст. 273 now has an extension clause: update hearAppealExtra`);
  else console.log(`ok  ${NREG.hpk} ст. 273 has no extension of the hearing`);
}

if (bad.length) { console.error(bad.join("\n")); process.exit(1); }
for (const [nreg, k] of found) console.log(`${k} quotes found word for word in ${nreg} (edition ${srcs.get(nreg)!.datred})`);
