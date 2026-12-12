// Quote fidelity for UaLaw/Rules/Election.lean (seats from votes): the Electoral Code (396-IX, register 396-20) and
// the Constitution (254к/96-вр) for the size of the Rada.
// 1. Each quote must appear word for word in the paragraph it cites (by anchor), under the article it names.
// 2. Each number the Lean model uses is tied to its quotes: the Lean line must be in the file as written here.
// 3. Every Cyrillic "..." quote in Election.lean must appear word for word in one of the cited paragraphs
//    (a quote split by "..." is checked piece by piece).
// 4. The card of 396-20 must list the 805-IX edition (20200723), which rewrote ст. 182 to 186.
//   node tools/rules-election.ts
import { readFileSync } from "node:fs";
import { readArchived, type Line } from "./html.ts";

type Quote = { nreg: string; where: string; anchor: string; quote: string };

const EK = "396-20";
const KU = "254к/96-вр";
const E = (where: string, anchor: string, quote: string): Quote => ({ nreg: EK, where, anchor, quote });

const Q = {
  house: { nreg: KU, where: "ст. 76", anchor: "n4406", quote: "чотириста п’ятдесят народних депутатів України" },
  threshold: E("ст. 182", "n2412", "подано 5 і більше відсотків загальної кількості голосів виборців, які підтримали виборчі списки кандидатів у депутати від усіх партій"),
  nine: E("ст. 186", "n2445", "Партія, яка набрала 5 і більше відсотків голосів виборців, гарантовано отримує дев’ять депутатських мандатів"),
  quota: E("ст. 183", "n2417", "Виборча квота обчислюється як ціла частина результату ділення"),
  quotaHouse: E("ст. 183", "n2417", "шляхом віднімання від кількісного складу Верховної Ради України, визначеного Конституцією України, сумарної кількості депутатських мандатів, які гарантовано отримують усі партії"),
  regional: E("ст. 184", "n2421", "Ціла частина отриманої частки становить кількість депутатських мандатів"),
  unused: E("ст. 184", "n2422", "шляхом віднімання від кількості голосів виборців, поданих на підтримку відповідного регіонального виборчого списку, добутку виборчої квоти на кількість мандатів"),
  exhausted: E("ст. 184", "n5259", "весь залишок невикористаних голосів (у тому числі тих, що становить цілу частину від виборчої квоти)"),
  passOn: E("ст. 185", "n5262", "черговість отримання мандата передається загальнодержавному виборчому списку цієї партії"),
  pool: E("ст. 186", "n2446", "шляхом віднімання від кількісного складу Верховної Ради України, визначеного Конституцією України, кількості мандатів, отриманих регіональними виборчими списками партій, які мають право на участь у розподілі мандатів, та сумарної кількості гарантованих для кожної партії мандатів"),
  natFloor: E("ст. 186", "n2448", "Ціла частина отриманої частки становить кількість депутатських мандатів"),
  four: E("ст. 186", "n2448", "Дробові залишки до чотирьох знаків після коми"),
  extra: E("ст. 186", "n2449", "отримують по одному додатковому депутатському мандату починаючи із загальнодержавного виборчого списку кандидатів від партії, що має найбільший дробовий залишок"),
  tieRada: E("ст. 186", "n2449", "першим додатковий депутатський мандат отримує виборчий список тієї партії, за кандидатів у депутати від якої віддано більшу кількість голосів виборців у загальнодержавному окрузі"),
  ends: E("ст. 186", "n2450", "Розподіл додаткових депутатських мандатів закінчується після вичерпання загальної кількості депутатських мандатів"),
  natOrder: E("ст. 186", "n2451", "кандидати, визнані обраними у відповідних виборчих регіонах, не враховуються"),
  quarter: E("ст. 185", "n2432", "дорівнює або перевищує 25 відсотків розміру виборчої квоти"),
  quarterTie: E("ст. 185", "n2432", "При рівній кількості голосів вище місце займає кандидат, розміщений вище"),
  // Local councils (communities of 10 000 voters or more).
  thresholdLocal: E("ст. 256", "n3712", "подано 5 і більше відсотків загальної кількості голосів виборців, які підтримали територіальні виборчі списки від усіх організацій партій"),
  rawSums: E("ст. 256", "n3712", "на підставі відомостей, зазначених у пункті 12"),
  hundredths: E("ст. 256", "n3711", "з точністю до сотих часток відсотка"),
  quotaLocal: E("ст. 257", "n3716", "Виборча квота обчислюється як ціла частина результату ділення"),
  quotaLocalSeats: E("ст. 257", "n3716", "сумарної кількості гарантованих для кожної партії мандатів відповідно до частини першої статті 260"),
  regionalLocal: E("ст. 258", "n3720", "Ціла частина отриманої частки становить кількість депутатських мандатів"),
  unusedLocal: E("ст. 258", "n3721", "добутку виборчої квоти на кількість мандатів"),
  exhaustedLocal: E("ст. 258", "n5963", "весь залишок невикористаних голосів (в тому числі тих, що складають цілу частину від виборчої квоти)"),
  poolLocal: E("ст. 260", "n3744", "Шляхом віднімання кількості мандатів, розподілених у територіальних виборчих округах, від загальної кількості депутатських мандатів"),
  one: E("ст. 260", "n5968", "гарантовано отримує один депутатський мандат"),
  three: E("ст. 260", "n3746", "Дробові залишки до трьох знаків після коми"),
  tieLocal: E("ст. 260", "n3747", "віддано більшу кількість голосів виборців у єдиному багатомандатному окрузі"),
  endsLocal: E("ст. 260", "n3748", "закінчується після вичерпання загальної кількості депутатських мандатів"),
  quarterLocal: E("ст. 259", "n3731", "дорівнює або перевищує 25 відсотків розміру виборчої квоти"),
  quarterTieLocal: E("ст. 259", "n3731", "При рівній кількості голосів кандидати розміщуються у черговості, визначеній організацією партії"),
} satisfies Record<string, Quote>;

// Each line of the Lean model that carries a number or a rule, and the quotes it rests on.
const NUMBERS: { lean: string; quotes: (keyof typeof Q)[] }[] = [
  { lean: "def passes (total v : Nat) : Bool := 5 * total ≤ 100 * v", quotes: ["threshold", "thresholdLocal"] },
  { lean: "def parliament : Params := { house := 450, guaranteed := 9, digits := 4 }", quotes: ["house", "nine", "four"] },
  { lean: "def council (seats : Nat) : Params := { house := seats, guaranteed := 1, digits := 3 }", quotes: ["one", "three"] },
  { lean: "(passing.map Party.votes).sum / (P.house - P.guaranteed * passing.length)", quotes: ["quota", "quotaHouse", "quotaLocal", "quotaLocalSeats"] },
  { lean: "let won := r.1 / q", quotes: ["regional", "regionalLocal"] },
  { lean: "unused := r.1 - q * kept", quotes: ["unused", "unusedLocal", "exhausted", "exhaustedLocal"] },
  { lean: "passed := if e = .alsoKeepSeats then won - kept else 0", quotes: ["passOn"] },
  { lean: "natFloor := unused / q, key := unused % q * 10 ^ P.digits / q", quotes: ["natFloor", "four", "three"] },
  { lean: "let guar := if P.poolMinusGuaranteed then P.guaranteed * k else 0", quotes: ["pool", "poolLocal"] },
  { lean: "def Calc.above (d c : Calc) : Bool := c.key < d.key || (c.key == d.key && c.votes < d.votes)", quotes: ["extra", "tieRada", "tieLocal"] },
  { lean: "let extras := P.house - won - guar - floors", quotes: ["ends", "endsLocal"] },
  { lean: "def topped (q v : Nat) : Bool := q ≤ 4 * v", quotes: ["quarter", "quarterLocal"] },
  { lean: "if y.2 < x.2 then x :: y :: ys else y :: insertDesc x ys", quotes: ["quarterTie", "quarterTieLocal"] },
  { lean: "def pctHundredths (total v : Nat) : Nat := (20000 * v + total) / (2 * total)", quotes: ["hundredths"] },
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

// The nearest "Стаття N." heading at or above a paragraph.
const unitOf = (lines: Line[], i: number): string => {
  for (let j = i; j >= 0; j--) {
    const a = lines[j]!.text.match(/^Стаття ([\d^]+)\./);
    if (a) return `ст. ${a[1]}`;
  }
  return "заголовок";
};

const norm = (t: string) => t.replace(/\s+/g, " ");
const bad: string[] = [];
const cited: string[] = [];
let ok = 0;
for (const q of Object.values(Q) as Quote[]) {
  const { lines } = srcOf(q.nreg);
  const at = `${q.nreg} ${q.where} #${q.anchor}`;
  const hits = lines.flatMap((l, i) => (l.anchor === q.anchor ? [i] : []));
  if (!hits.length) { bad.push(`${at}: no such anchor`); continue; }
  const inUnit = hits.filter((i) => unitOf(lines, i) === q.where);
  if (!inUnit.length) { bad.push(`${at}: paragraph is under ${unitOf(lines, hits[0]!)}`); continue; }
  const text = inUnit.map((i) => norm(lines[i]!.text)).find((t) => t.includes(q.quote));
  if (!text) { bad.push(`${at}: quote not found: ${q.quote}`); continue; }
  cited.push(text);
  ok++;
  console.log(`ok  ${at.padEnd(28)} "${q.quote.length > 90 ? q.quote.slice(0, 87) + "..." : q.quote}"`);
}

const lean = readFileSync(new URL("../UaLaw/Rules/Election.lean", import.meta.url).pathname, "utf8");
const leanFlat = norm(lean);
for (const n of NUMBERS) {
  if (!leanFlat.includes(n.lean)) bad.push(`Election.lean: line not found: ${n.lean}`);
  else console.log(`ok  lean ${n.lean.slice(0, 70).padEnd(70)} <- ${n.quotes.join(", ")}`);
}

// Every Cyrillic quote in the Lean file sits in a cited paragraph.
let inLean = 0;
for (const m of leanFlat.matchAll(/"([^"]*)"/g)) {
  const s = m[1]!;
  if (!/[а-яіїєґ]/i.test(s)) continue;
  for (const piece of s.split(/\s*\.\.\.\s*/).filter(Boolean)) {
    if (!cited.some((t) => t.includes(piece))) bad.push(`Election.lean quote not in any cited paragraph: ${piece}`);
    else inLean++;
  }
}
console.log(`ok  ${inLean} Cyrillic quotes in Election.lean found in the cited paragraphs`);

const cards = readFileSync(new URL("../build/ogd/cards.csv", import.meta.url).pathname, "utf8");
const card = cards.split("\n").find((r) => r.includes(`,${EK},`));
if (!card) bad.push(`${EK}: no card in build/ogd/cards.csv`);
else if (!card.includes("20200723:0:805-20")) bad.push(`${EK}: card history has no 20200723:0:805-20`);
else console.log(`ok  ${EK} card history has edition 20200723:0:805-20`);

if (bad.length) { console.error(bad.join("\n")); process.exit(1); }
for (const [nreg, s] of srcs) console.log(`${nreg}: archive edition ${s.datred}`);
console.log(`${ok} quotes found word for word`);
