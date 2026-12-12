// Quote fidelity for UaLaw/Rules/DoubleSanction.lean: the same act fined by КУпАП (or the Customs Code) and by the Tax
// Code, the cash register law (265/95-вр) or the alcohol, tobacco and fuel law (3817-IX).
// 1. Every row `r .<act> .<key> .<unit> <n> "<art>" "<anchor>" "<quote>"` (or `r2 … <lo> <hi> …`) of `table`: the quote
//    must appear word for word in the paragraph with that anchor, under "Стаття <art>." (or "Підрозділ N." of розділ XX
//    for "XX-N"), the numbers it states (`numbersOf`) must be exactly [n] or [lo, hi], and the unit it names exactly
//    the row's.
// 2. CONTEXT: quotes for the non-numeric facts (who each article reaches, the kind of liability, the rules on double
//    liability), each with the Lean snippet that encodes it, which must appear verbatim in DoubleSanction.lean.
// 3. Absences the verdicts rest on: no "незалежно від" or "не звільняє" link in 265/95-вр or 3817-IX, none in КУпАП
//    155^1 or 164, and ПК 127 still repealed.
// Reads only the local archive (build/ogd).
//   node tools/rules-double.ts
import { readFileSync } from "node:fs";
import { readArchived, type Line } from "./html.ts";

const NREG = {
  kupap: "8073-10", pk: "2755-17", mk: "4495-17", rro: "265/95-вр", alco: "3817-20", budget: "4695-20",
  constitution: "254к/96-вр",
} as const;
type ActId = keyof typeof NREG;
const isAct = (a: string): a is ActId => a in NREG;

// ---- Numbers stated in a quote ----
// Digits, or a run of number words ("однієї тисячі", "п'ятнадцяти", "тисячу"). "у подвійному розмірі сум" is 200
// (per cent) and "в розмірі сум" with no number is 100: ПК 123.4 and 123.5 state their fines only in words.
const WORDS: [string, number][] = [
  ["двохсот|двісті", 200], ["трьохсот|триста", 300], ["п'ятисот|п'ятсот", 500], ["ста|сто", 100],
  ["п'ятдесяти|п'ятдесят", 50], ["двадцяти|двадцять", 20], ["тридцяти|тридцять", 30], ["сорока|сорок", 40],
  ["п'ятнадцяти|п'ятнадцять", 15], ["десяти|десять", 10], ["тисячі|тисячу|тисяч|тисяча", 1000],
  ["однієї|одного|одна|один", 1], ["двох|два|дві", 2], ["трьох|три", 3], ["чотирьох|чотири", 4], ["п'яти|п'ять", 5],
];
const WORD = WORDS.map(([w]) => w).join("|");
const NUMRUN = new RegExp(`(?<![\\p{L}\\d'])(?:\\d+(?:,\\d+)?|(?:(?:${WORD})(?![\\p{L}'])\\s*)+)`, "gu");

const wordValue = (run: string): number => {
  let total = 0, cur = 0;
  for (const w of run.trim().split(/\s+/)) {
    const v = WORDS.find(([re]) => new RegExp(`^(?:${re})$`, "u").test(w))?.[1];
    if (v === undefined) return NaN;
    if (v === 1000) { total += (cur || 1) * 1000; cur = 0; } else cur += v;
  }
  return total + cur;
};

/** The numbers a quote states, in order. */
export const numbersOf = (quote: string): number[] => {
  const q = quote.replace(/[’ʼ]/g, "'");
  if (/у подвійному розмірі сум/.test(q)) return [200];
  const out: number[] = [];
  for (const m of q.matchAll(NUMRUN)) {
    const t = m[0].trim();
    out.push(/^\d/.test(t) ? Number(t.replace(",", ".")) : wordValue(t));
  }
  if (!out.length && /в розмірі сум/.test(q)) return [100];
  return out;
};

const UNITS: [string, RegExp][] = [
  ["nmdg", /неоподатковуван\p{L}* мінімум/u], ["mzp", /мінімальної заробітної плати/u],
  ["pct", /відсот|розмірі сум/u], ["uah", /гривень/u],
];
/** The units a quote names. */
const unitsOf = (quote: string) => UNITS.filter(([, re]) => re.test(quote)).map(([u]) => u);

// ---- Context ----
type Context = { act: ActId; art: string; anchor: string; quote: string; lean: string };
const C = (act: ActId) => (art: string, anchor: string, quote: string, lean: string): Context => ({ act, art, anchor, quote, lean });
const KU = C("kupap"), PK = C("pk"), MK = C("mk"), RRO = C("rro"), AL = C("alco");

const CONTEXT: Context[] = [
  // The rules on double liability.
  C("constitution")("61", "n4371", "Ніхто не може бути двічі притягнений до юридичної відповідальності одного виду за одне й те саме правопорушення.", "def barsDouble (a b : Kind) : Bool := a == b"),
  PK("112", "n17923", "Особа не може бути притягнута двічі до відповідальності одного виду за вчинення одного і того самого податкового правопорушення.", "def barsDouble (a b : Kind) : Bool := a == b"),
  PK("111", "n2356", "застосовуються такі види юридичної відповідальності:", "inductive Kind | admin | financial"),
  PK("111", "n2357", "111.1.1. фінансова;", "inductive Kind | admin | financial"),
  PK("111", "n2358", "111.1.2. адміністративна;", "inductive Kind | admin | financial"),
  PK("111", "n17914", "Притягнення фізичної або юридичної особи до фінансової відповідальності за податкове правопорушення не звільняє фізичну особу чи посадових (службових) осіб юридичної особи у передбачених законом випадках від юридичної відповідальності інших видів.", "def expressAllowance (p : Pair) : Bool := (fin p).act == .pk"),
  PK("109", "n2351", "Податковим правопорушенням є протиправне, винне (у випадках, прямо передбачених цим Кодексом) діяння", "It speaks of tax offences, that is of the Tax Code's own sanctions"),
  PK("113", "n17959", "За одне податкове правопорушення контролюючий орган може застосувати тільки один вид штрафної (фінансової) санкції (штрафу)", "inductive Kind | admin | financial"),
  MK("282", "n2364", "незалежно від притягнення їх посадових осіб до адміністративної відповідальності, передбаченої цим Кодексом, застосовуються норми пункту 30.8 статті 30 та статті 123 Податкового кодексу України", "МК 282 ч. 3 says the\nsame for МК 485 against ПК 123"),
  KU("9", "n61", "якщо ці порушення за своїм характером не тягнуть за собою відповідно до закону кримінальної відповідальності", "inductive Kind | admin | financial"),
  KU("2", "n33", "Питання щодо адміністративної відповідальності за порушення митних правил регулюються Митним кодексом України.", "| .customsBenefit => ⟨.mk, \"485\", .admin"),
  // Kinds.
  MK("458", "n3708", "Порушення митних правил є адміністративним правопорушенням", "| .customsBenefit => ⟨.mk, \"485\", .admin"),
  RRO("17", "n182", "до суб'єктів господарювання, які здійснюють розрахункові операції, за рішенням відповідних контролюючих органів застосовуються фінансові санкції", "| .cashRegister => ⟨.rro, \"17\", .financial, [.entity, .fop]"),
  RRO("26", "n224", "Посадові особи та працівники торгівлі, громадського харчування та сфери послуг", "| .cashRegister => ⟨.kupap, \"155^1\", .admin, [.citizen, .fop]"),
  RRO("26", "n224", "притягуються контролюючими органами до адміністративної відповідальності згідно із законом", "| .cashRegister => ⟨.kupap, \"155^1\", .admin, [.citizen, .fop]"),
  AL("73", "n2084", "До суб’єктів господарювання за вчинені правопорушення застосовуються фінансові санкції у вигляді штрафу", "| .licenceAlcohol => ⟨.alco, \"73\", .financial, [.entity, .fop]"),
  AL("73", "n2084", "До суб’єктів господарювання за вчинені правопорушення застосовуються фінансові санкції у вигляді штрафу", "| .licenceFuel => ⟨.alco, \"73\", .financial, [.entity, .fop]"),
  AL("73", "n2083", "використовується розмір мінімальної заробітної плати, встановлений законом на 1 січня звітного (податкового) року, в якому виявлено порушення", "def mzp : Nat := hiN .mzp2026 * 100"),
  // Who each article reaches, and what it describes.
  KU("163^4", "n1332", "неповідомлення або несвоєчасне повідомлення державним податковим інспекціям за встановленою формою відомостей про доходи громадян", "| .incomeReport => ⟨.kupap, \"163^4\", .admin, [.official, .fop]"),
  KU("163^4", "n1333", "на посадових осіб підприємств, установ і організацій, а також на громадян - суб'єктів підприємницької діяльності", "| .incomeReport => ⟨.kupap, \"163^4\", .admin, [.official, .fop]"),
  PK("119", "n2388", "Порушення платником податків порядку подання інформації про фізичних осіб - платників податків", "| .incomeReport => ⟨.pk, \"119\", .financial, [.entity, .fop]"),
  PK("119", "n2389", "Неподання, подання з порушенням встановлених строків, подання не в повному обсязі, з недостовірними відомостями або з помилками податкової звітності про суми доходів, нарахованих (сплачених) на користь платника податків", "| .incomeReport => ⟨.pk, \"119\", .financial, [.entity, .fop]"),
  KU("163^1", "n1314", "Відсутність податкового обліку, порушення керівниками та іншими посадовими особами підприємств, установ, організацій встановленого законом порядку ведення податкового обліку", "if rd == .loose then anyone else [.official]"),
  PK("121", "n2409", "Незабезпечення платником податків зберігання первинних документів, облікових та інших регістрів", "| .taxRecords => ⟨.pk, \"121\", .financial, [.entity, .fop]"),
  KU("163^2", "n1320", "Неподання або несвоєчасне подання посадовими особами підприємств, установ та організацій платіжних доручень на перерахування належних до сплати податків та зборів", "| .nonPayment => ⟨.kupap, \"163^2\", .admin, [.official]"),
  PK("124", "n2425", "У разі якщо платник податків не сплачує узгоджену суму грошового зобов’язання", "| .nonPayment => ⟨.pk, \"124\", .financial, [.entity, .fop]"),
  KU("155^1", "n1222", "Порушення встановленого законом порядку проведення розрахунків у сфері торгівлі, громадського харчування та послуг", "| .cashRegister => ⟨.kupap, \"155^1\", .admin, [.citizen, .fop]"),
  RRO("17", "n183", "невидача (в паперовому вигляді та/або електронній формі) відповідного розрахункового документа", "| .cashRegister => ⟨.rro, \"17\", .financial, [.entity, .fop]"),
  KU("164", "n1388", "Провадження господарської діяльності без державної реєстрації як суб'єкта господарювання", "| .licenceAlcohol => ⟨.kupap, \"164\", .admin, anyone"),
  KU("164", "n1388", "або без отримання ліцензії на провадження виду господарської діяльності, що підлягає ліцензуванню відповідно до закону", "| .licenceFuel => ⟨.kupap, \"164\", .admin, anyone"),
  KU("164", "n1390", "або пов'язані з отриманням доходу у великих розмірах", "theorem licence_alcohol_large"),
  AL("73", "n2097", "оптова або роздрібна торгівля алкогольними напоями, тютюновими виробами, рідинами, що використовуються в електронних сигаретах, без наявності відповідної ліцензії", "| .licenceAlcohol => ⟨.alco, \"73\", .financial, [.entity, .fop]"),
  KU("164", "n3187", "Зберігання та/або реалізація на митній території України пального або спирту етилового на акцизному складі, не зареєстрованому у системі електронного адміністрування реалізації пального та спирту етилового", "| .exciseWarehouse => ⟨.kupap, \"164\", .admin, anyone"),
  PK("128^1", "n15517", "Відсутність з вини платника податку реєстрації акцизних складів у системі електронного адміністрування реалізації пального та спирту етилового платником податку - розпорядником акцизного складу", "| .exciseWarehouse => ⟨.pk, \"128^1\", .financial, [.entity, .fop]"),
  PK("14", "n714", "розпорядник акцизного складу - суб’єкт господарювання", "| .exciseWarehouse => ⟨.pk, \"128^1\", .financial, [.entity, .fop]"),
  MK("459", "n3712", "Суб’єктами адміністративної відповідальності за порушення митних правил можуть бути громадяни, які на момент вчинення такого правопорушення досягли 16-річного віку, а при вчиненні порушень митних правил підприємствами - посадові особи цих підприємств.", "| .customsBenefit => ⟨.mk, \"485\", .admin, [.citizen, .official]"),
  MK("485", "n4574", "а так само використання товарів, стосовно яких надано пільги щодо сплати митних платежів, в інших цілях, ніж ті, у зв’язку з якими було надано такі пільги", "| .customsBenefit => ⟨.mk, \"485\", .admin, [.citizen, .official]"),
  MK("485", "n4574", "Заявлення в митній декларації з метою неправомірного звільнення від сплати митних платежів", "МК 485 needs intent (\"з метою\")"),
  PK("123", "n17978", "Використання платником податків (посадовими особами платника податків) сум, що не сплачені до бюджету внаслідок отримання (застосування) податкової пільги, не за призначенням", "| .customsBenefit => ⟨.pk, \"123\", .financial, [.entity, .fop]"),
  PK("123", "n17980", "вчинені умисно", "ПК 123.5 when intentional"),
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

/** The nearest heading above a paragraph: "Стаття N." as "N", or "Підрозділ N." of розділ XX as "XX-N". */
const artOf = (lines: Line[], i: number): string | undefined => {
  for (let j = i; j >= 0; j--) {
    const m = lines[j]!.text.match(/^Стаття (\d+(?:\^\d+)?)\.(?:\s|$)/);
    if (m) return m[1];
    const s = lines[j]!.text.match(/^Підрозділ (\d+)\.(?:\s|$)/);
    if (s) return `XX-${s[1]}`;
  }
};

const bad: string[] = [];
const found = new Map<string, number>();
const ok = (nreg: string, at: string, quote: string, extra = "") => {
  found.set(nreg, (found.get(nreg) ?? 0) + 1);
  console.log(`ok  ${at.padEnd(30)} "${quote.length > 80 ? quote.slice(0, 77) + "..." : quote}"${extra}`);
};
/** The paragraphs with this anchor under this article that hold the quote; pushes the reason when there are none. */
const locate = (nreg: string, art: string, anchor: string, quote: string, at: string): Line[] => {
  const { lines } = srcOf(nreg);
  const hits = lines.flatMap((l, i) => (l.anchor === anchor ? [i] : []));
  if (!hits.length) { bad.push(`${at}: no such anchor`); return []; }
  const inArt = hits.filter((i) => artOf(lines, i) === art);
  if (!inArt.length) { bad.push(`${at}: paragraph is under ${artOf(lines, hits[0]!)}`); return []; }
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

const lean = readFileSync(new URL("../UaLaw/Rules/DoubleSanction.lean", import.meta.url).pathname, "utf8");

// 1. The rows of `table`.
const ROW = /^\s*(r2?) \.(\w+) \.(\w+) \.(\w+) (\d+)(?: (\d+))? "([^"]+)" "(n\d+)" "([^"]+)"/gm;
const rows = [...lean.matchAll(ROW)];
const declared = Number(lean.match(/theorem table_size : table\.length = (\d+)/)?.[1]);
if (rows.length !== declared) bad.push(`DoubleSanction.lean: parsed ${rows.length} rows, table_size says ${declared}`);
for (const [, kind, act, key, unit, n, hi, art, anchor, quote] of rows) {
  if (!isAct(act!)) { bad.push(`row ${act}.${key}: unknown act`); continue; }
  if ((kind === "r2") !== (hi !== undefined)) { bad.push(`row ${key}: ${kind} with ${hi === undefined ? "one number" : "two numbers"}`); continue; }
  const nreg = NREG[act];
  const at = `${nreg} ${art!.startsWith("XX-") ? "розд. XX підр. " + art!.slice(3) : "ст. " + art} #${anchor}`;
  if (!locate(nreg, art!, anchor!, quote!, at).length) continue;
  const want = hi === undefined ? [Number(n)] : [Number(n), Number(hi)];
  const got = numbersOf(quote!);
  const units = unitsOf(quote!);
  if (got.join(",") !== want.join(",")) bad.push(`${at} ${key}: quote states [${got.join(", ")}], Lean says [${want.join(", ")}]`);
  else if (units.join() !== unit) bad.push(`${at} ${key}: quote names units [${units.join(", ")}], Lean says ${unit}`);
  else ok(nreg, at, quote!, `  ⇒ ${key} = ${want.join(" to ")} ${unit}`);
}

// 2. Context quotes and the Lean that encodes them.
for (const x of CONTEXT) {
  const nreg = NREG[x.act];
  const at = `${nreg} ст. ${x.art} #${x.anchor}`;
  if (!locate(nreg, x.art, x.anchor, x.quote, at).length) continue;
  if (!lean.includes(x.lean)) { bad.push(`${at}: Lean has no "${x.lean}"`); continue; }
  ok(nreg, at, x.quote, "  (context)");
}

// 3. Absences the verdicts rest on.
{
  // The candidates: no text links the two fines. A link would say the one applies "незалежно від" the other, or that
  // one "не звільняє" from the other, or name the other act.
  const LINK = /незалежно від притягнення|не звільняє[^.]*відповідальност|адміністративн\p{L}* відповідальн/u;
  const rro = [...["17", "20", "25"].flatMap((a) => article(NREG.rro, a))].filter((l) => LINK.test(l.text));
  if (rro.length) bad.push(`${NREG.rro} ст. 17, 20, 25 now link the two fines (#${rro[0]!.anchor}): recheck verdict .cashRegister`);
  else console.log(`ok  ${NREG.rro} ст. 17, 20, 25: no link to administrative liability (ст. 26 covers officials and workers only)`);
  const al = article(NREG.alco, "73").filter((l) => LINK.test(l.text));
  if (al.length) bad.push(`${NREG.alco} ст. 73 now links the two fines (#${al[0]!.anchor}): recheck the licence verdicts`);
  else console.log(`ok  ${NREG.alco} ст. 73: no link to administrative liability`);
  for (const a of ["155^1", "164"]) {
    const k = article(NREG.kupap, a).filter((l) => /фінансов|Податков\p{L}* кодекс|265\/95|незалежно від/u.test(l.text) && !l.text.startsWith("{"));
    if (k.length) bad.push(`${NREG.kupap} ст. ${a} now mentions the financial regime (#${k[0]!.anchor}): recheck`);
    else console.log(`ok  ${NREG.kupap} ст. ${a}: no mention of the financial fine`);
  }
  // ПК 127 (the old withholding fine) is still repealed: 163^4's withholding clause has no Tax Code twin of its own.
  const p127 = srcOf(NREG.pk).lines.find((l) => l.anchor === "n2441")?.text ?? "";
  if (!/Статтю 127 виключено/.test(p127)) bad.push(`${NREG.pk} ст. 127 is back: add a withholding pair`);
  else console.log(`ok  ${NREG.pk} ст. 127 still repealed (466-IX)`);
}

if (bad.length) { console.error(bad.join("\n")); process.exit(1); }
for (const [nreg, k] of found) console.log(`${k} quotes found word for word in ${nreg} (edition ${srcs.get(nreg)!.datred})`);
