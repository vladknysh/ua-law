// Quote fidelity for UaLaw/Rules/BudgetShares.lean: the Budget Code's (2456-17) percentage splits of taxes and fees
// between the state budget and local budgets.
// 1. Every row `r .<src> .<scope> .<level> .<fund> <bp> .<how> "<art>" "<anchor>" "<quote>"` of `table`: the quote must
//    appear word for word in the paragraph with that anchor, under "Стаття <art>.", and
//    .pct:  state exactly one percentage, equal to the row's basis points / 100;
//    .full: state no percentage and say "у/в повному обсязі" (the row must be 10000);
//    .rest: state no percentage and say "крім" (what the other rows leave; Lean's sum theorem fixes the number).
// 2. Every umbrella `u .<src> <bp> "<art>" "<anchor>" "<quote>"`: the same as .pct.
// 3. Every override `o "<punkt>" "<anchor>" "<quote>"` and the пункт 60 spending rows: the paragraph must sit in
//    розділ VI under that пункт; spending rows must state exactly their percentage.
// 4. CONTEXT: quotes for the facts the model rests on, each with the Lean snippet that encodes it.
// Reads only the local archive (build/ogd).
//   node tools/rules-budgetshares.ts
import { readFileSync } from "node:fs";
import { readArchived, type Line } from "./html.ts";

const NREG = "2456-17";

type Context = { art: string; anchor: string; quote: string; lean: string };
const CONTEXT: Context[] = [
  // The state takes whatever the Code does not assign to local budgets: the reading behind `gaps`.
  { art: "29", anchor: "n572", quote: "До доходів Державного бюджету України включаються доходи бюджету, за винятком тих, що згідно із статтями 64, 64^1, 66, 69^1 та 71 цього Кодексу закріплені за місцевими бюджетами.", lean: "def gaps" },
  // Kyiv's budget is a hromada budget with the revenues of ст. 64 and 69^1 (and none of ст. 66).
  { art: "67", anchor: "n3885", quote: "до доходів бюджету міста Києва належать доходи, визначені статтями 64, 69^1 цього Кодексу, та трансферти з інших бюджетів.", lean: "inductive Terr | oblast | kyiv" },
  // Crimea and Sevastopol: every state revenue to the Crimean budget in full; left out of the model.
  { art: "67^1", anchor: "n2001", quote: "зараховуються в повному обсязі до бюджету Автономної Республіки Крим", lean: "Crimea and Sevastopol are left out" },
  // The general fund's catch-alls exclude the fines and fees whose other part the Code leaves unplaced.
  { art: "29", anchor: "n596", quote: "кошти від санкцій (штрафи, пеня тощо), що застосовуються відповідно до закону (крім штрафів, визначених пунктами 6^3, 6^4, 6^9, і 13^5 частини третьої цієї статті", lean: "(.autoFixedFines, .oblast, 5000)" },
  { art: "29", anchor: "n597", quote: "плата за надання адміністративних послуг (крім плати, визначеної пунктом 7^6 частини третьої цієї статті, пунктами 36 і 36^5 частини першої статті 64 та пунктом 14 частини першої статті 64^1 цього Кодексу)", lean: "(.idDocServices, .oblast, 7000)" },
  // The annual budget law may move state revenues between the general and special funds.
  { art: "29", anchor: "n649", quote: "Закон про Державний бюджет України може відносити на відповідний бюджетний період окремі види доходів загального (спеціального) фонду Державного бюджету України", lean: "annual budget law may move a state" },
  // Fuel excise: the hromada share is split by retail sales, so every hromada (Kyiv too) gets it.
  { art: "64", anchor: "n4250", quote: "до загального фонду бюджетів місцевого самоврядування автоматично відповідно до часток", lean: "r .fuelExciseDomestic .all .hromada" },
];

const srcs = readArchived(NREG);
if (!srcs) throw new Error(`${NREG}: not in build/ogd (link build/ogd to the main checkout's archive)`);
const { lines, datred } = srcs;

/** The nearest "Стаття N." heading above a paragraph, as "64^1". */
const artOf = (i: number): string | undefined => {
  for (let j = i; j >= 0; j--) {
    const m = lines[j]!.text.match(/^Стаття (\d+(?:\^\d+)?)\.(?:\s|$)/);
    if (m) return m[1];
  }
};
const sectionVI = lines.findIndex((l) => /^Розділ VI\. ПРИКІНЦЕВІ/.test(l.text));
/** The пункт of розділ VI a paragraph sits under ("22^7"), or undefined outside розділ VI. */
const punktOf = (i: number): string | undefined => {
  if (sectionVI < 0 || i < sectionVI) return;
  for (let j = i; j > sectionVI; j--) {
    const m = lines[j]!.text.match(/^(\d+(?:\^\d+)?)\. /);
    if (m) return m[1];
  }
};

/** Percentages stated in a quote, in basis points: "13,44 відсотка" is 1344, "1 відсоток" is 100. */
const pctsOf = (q: string): number[] =>
  [...q.matchAll(/(\d+)(?:,(\d+))?\s+відсот(?:ків|ка|ок|ки)(?![а-яіїєґ’])/g)].map(([, i, f]) => Number(i) * 100 + Number((f ?? "").padEnd(2, "0").slice(0, 2)));

const norm = (s: string) => s.replace(/\s+/g, " ");
const bad: string[] = [];
let okCount = 0;
const ok = (at: string, quote: string, extra = "") => {
  okCount++;
  console.log(`ok  ${at.padEnd(20)} "${quote.length > 80 ? quote.slice(0, 77) + "..." : quote}"${extra}`);
};
/** Paragraphs with this anchor that contain the quote and pass `where`; pushes the reason when there are none. */
const locate = (anchor: string, quote: string, at: string, where: (i: number) => string | undefined, want: string): boolean => {
  const hits = lines.flatMap((l: Line, i) => (l.anchor === anchor ? [i] : []));
  if (!hits.length) { bad.push(`${at}: no such anchor`); return false; }
  const inPlace = hits.filter((i) => where(i) === want);
  if (!inPlace.length) { bad.push(`${at}: paragraph is under ${where(hits[0]!) ?? "nothing"}`); return false; }
  if (!inPlace.some((i) => norm(lines[i]!.text).includes(quote))) { bad.push(`${at}: quote not found: ${quote}`); return false; }
  return true;
};

const lean = readFileSync(new URL("../UaLaw/Rules/BudgetShares.lean", import.meta.url).pathname, "utf8");

// 1. The rows of `table`.
const ROW = /^\s*r \.(\w+) \.(\w+) \.(\w+) \.(\w+) (\d+) \.(\w+) "([^"]+)" "(n\d+)" "([^"]+)"/gm;
const rows = [...lean.matchAll(ROW)];
const declared = Number(lean.match(/theorem table_size : table\.length = (\d+)/)?.[1]);
if (rows.length !== declared) bad.push(`BudgetShares.lean: parsed ${rows.length} rows, table_size says ${declared}`);
for (const [, src, , level, fund, bpS, how, art, anchor, quote] of rows) {
  const bp = Number(bpS);
  const at = `ст. ${art} #${anchor}`;
  if (!locate(anchor!, quote!, at, artOf, art!)) continue;
  const p = pctsOf(quote!);
  const what = `${src} ${level}/${fund} = ${bp / 100}%`;
  if (how === "pct") {
    if (p.length !== 1) bad.push(`${at} ${src}: quote states ${p.length} percentages (${p.map((x) => x / 100).join(", ")}), expected exactly ${bp / 100}`);
    else if (p[0] !== bp) bad.push(`${at} ${src}: quote says ${p[0]! / 100}%, Lean says ${bp / 100}%`);
    else ok(at, quote!, `  ⇒ ${what}`);
  } else if (how === "full") {
    if (p.length) bad.push(`${at} ${src}: .full quote states a percentage`);
    else if (!/[ув] повному обсязі/.test(quote!)) bad.push(`${at} ${src}: .full quote lacks "у/в повному обсязі"`);
    else if (bp !== 10000) bad.push(`${at} ${src}: .full row is ${bp}, not 10000`);
    else ok(at, quote!, `  ⇒ ${what} (in full)`);
  } else if (how === "rest") {
    if (p.length) bad.push(`${at} ${src}: .rest quote states a percentage`);
    else if (!/крім/.test(quote!)) bad.push(`${at} ${src}: .rest quote lacks "крім"`);
    else ok(at, quote!, `  ⇒ ${what} (the rest)`);
  } else bad.push(`${at}: unknown how .${how}`);
}

// 2. Umbrellas.
for (const [, src, bpS, art, anchor, quote] of lean.matchAll(/^\s*u \.(\w+) (\d+) "([^"]+)" "(n\d+)" "([^"]+)"/gm)) {
  const at = `ст. ${art} #${anchor}`;
  if (!locate(anchor!, quote!, at, artOf, art!)) continue;
  const p = pctsOf(quote!);
  if (p.length !== 1 || p[0] !== Number(bpS)) bad.push(`${at} ${src}: umbrella quote states ${p.map((x) => x / 100).join(", ") || "nothing"}, Lean says ${Number(bpS) / 100}%`);
  else ok(at, quote!, `  ⇒ ${src} local total = ${Number(bpS) / 100}%`);
}

// 3. Overrides in розділ VI and the пункт 60 spending split.
for (const [, punkt, anchor, quote] of lean.matchAll(/^\s*o "([^"]+)" "(n\d+)" "([^"]+)"/gm)) {
  const at = `VI п. ${punkt} #${anchor}`;
  if (locate(anchor!, quote!, at, punktOf, punkt!)) ok(at, quote!, "  (override)");
}
for (const [, bpS, anchor, quote] of lean.matchAll(/^\s*\((\d+), "(n\d+)", "([^"]+)"\)/gm)) {
  const at = `VI п. 60 #${anchor}`;
  if (!locate(anchor!, quote!, at, punktOf, "60")) continue;
  const p = pctsOf(quote!);
  if (p.length !== 1 || p[0] !== Number(bpS)) bad.push(`${at}: quote states ${p.map((x) => x / 100).join(", ") || "nothing"}, Lean says ${Number(bpS) / 100}%`);
  else ok(at, quote!, `  ⇒ ${Number(bpS) / 100}%`);
}

// 4. Context quotes and the Lean that encodes them.
for (const x of CONTEXT) {
  const at = `ст. ${x.art} #${x.anchor}`;
  if (!locate(x.anchor, x.quote, at, artOf, x.art)) continue;
  if (!lean.includes(x.lean)) { bad.push(`${at}: Lean has no "${x.lean}"`); continue; }
  ok(at, x.quote, "  (context)");
}

if (bad.length) { console.error(bad.join("\n")); process.exit(1); }
console.log(`${okCount} quotes found word for word in ${NREG} (edition ${datred})`);
