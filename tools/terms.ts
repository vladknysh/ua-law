// Procedural deadlines that diverge across the three procedure codes restated together in 2017:
// Civil (ЦПК 1618-15), Commercial (ГПК 1798-12) and Administrative (КАС 2747-15).
// 1. Extracts every time limit ("протягом п'яти днів", "у десятиденний строк", "не пізніше ніж за 3 робочі дні",
//    "двох місяців") with its paragraph anchor, also from the Criminal Procedure Code and the Administrative
//    Offences Code for context.
// 2. Pairs parallel paragraphs across ЦПК/ГПК/КАС (mutual best match on word stems, as in parallel.ts/dupes.ts)
//    and reports pairs whose limits differ in value or unit (calendar vs working days, days vs доби).
// Writes build/terms.json. Every reported pair needs a human read (docs/terms-notes.md).
//   node tools/terms.ts
import { writeFileSync } from "node:fs";
import { loadAct } from "./rada.ts";
import { norm, showNo } from "./corpus.ts";

const CODES = [
  { id: "TsPK", rada: "1618-15", pair: true },
  { id: "HPK", rada: "1798-12", pair: true },
  { id: "KAS", rada: "2747-15", pair: true },
  { id: "KPK", rada: "4651-17", pair: false },
  { id: "KUpAP", rada: "8073-10", pair: false },
] as const;
type CodeId = (typeof CODES)[number]["id"];

// ---- numbers ---------------------------------------------------------------------------------------------

/** Cardinal number words in every case form the codes use, by value. Consecutive words add up ("сорока п'яти"). */
const WORDS: [number, string][] = [
  [1, "один одна одне одного одному одним одній одну"],
  [2, "два дві двох двом двома"],
  [3, "три трьох трьом трьома"],
  [4, "чотири чотирьох чотирьом чотирма"],
  [5, "п'ять п'яти п'ятьом п'ятьма"],
  [6, "шість шести шістьом шістьма"],
  [7, "сім семи сімом сьома"],
  [8, "вісім восьми вісьмом вісьма"],
  [9, "дев'ять дев'яти"],
  [10, "десять десяти десятьом десятьма"],
  [11, "одинадцять одинадцяти"], [12, "дванадцять дванадцяти"], [13, "тринадцять тринадцяти"],
  [14, "чотирнадцять чотирнадцяти"], [15, "п'ятнадцять п'ятнадцяти"], [16, "шістнадцять шістнадцяти"],
  [17, "сімнадцять сімнадцяти"], [18, "вісімнадцять вісімнадцяти"], [19, "дев'ятнадцять дев'ятнадцяти"],
  [20, "двадцять двадцяти"], [30, "тридцять тридцяти"], [40, "сорок сорока"], [50, "п'ятдесят п'ятдесяти"],
  [60, "шістдесят шістдесяти"], [70, "сімдесят сімдесяти"], [80, "вісімдесят вісімдесяти"],
  [90, "дев'яносто дев'яноста"], [100, "сто ста"],
];
const NUM = new Map(WORDS.flatMap(([v, forms]) => forms.split(" ").map((f) => [f, v] as const)));
/** Prefixes of compound adjectives: "п'яти|денний", "дво|місячний", "тридцяти|денний". */
const PREFIX: [number, string][] = [
  [1, "одно"], [2, "дво"], [3, "три"], [4, "чотири"], [5, "п'яти"], [6, "шести"], [7, "семи"], [8, "восьми"],
  [9, "дев'яти"], [10, "десяти"], [12, "дванадцяти"], [14, "чотирнадцяти"], [15, "п'ятнадцяти"],
  [20, "двадцяти"], [30, "тридцяти"], [40, "сорока"], [45, "сорокап'яти"], [60, "шістдесяти"], [90, "дев'яносто"],
];

// ---- units -----------------------------------------------------------------------------------------------

/** day = calendar day as the codes write it by default; workday = "робочих днів"; doba = "діб" (24-hour periods). */
type Unit = "day" | "workday" | "calday" | "doba" | "hour" | "week" | "month" | "year";
const unitOf = (w: string, mod: string | undefined): Unit | undefined => {
  if (/^(день|дня|дні|днів|днем|днями|днях)$/.test(w)) return /^робоч/.test(mod ?? "") ? "workday" : /^календарн/.test(mod ?? "") ? "calday" : "day";
  if (/^(доба|доби|діб|добу|добами)$/.test(w)) return "doba";
  if (/^(година|години|годин|годину|годинами)$/.test(w)) return "hour";
  if (/^(тиждень|тижня|тижні|тижнів|тижнями)$/.test(w)) return "week";
  if (/^(місяць|місяця|місяці|місяців|місяцями)$/.test(w)) return "month";
  if (/^(рік|року|роки|років|роками)$/.test(w)) return "year";
  return undefined;
};
const ADJ_UNIT: [RegExp, Unit][] = [[/^денн/, "day"], [/^добов/, "doba"], [/^годинн/, "hour"], [/^тижнев/, "week"], [/^місячн/, "month"], [/^річн/, "year"]];

export type Limit = { n: number; unit: Unit; key: string; phrase: string };

/**
 * Every time limit in one paragraph, in order. Five shapes:
 *  "<number> [робочих|календарних] <unit>"   п'яти днів, 10 робочих днів, сорока п'яти днів, двох місяців
 *  "<N-unit adjective> строк"                 у п'ятиденний строк, тримісячного строку, у місячний строк
 *  "протягом|впродовж|через <unit>"           протягом дня, протягом місяця (one unit, no number)
 *  "наступного [робочого] дня"                 next (working) day
 *  "у день надходження"                       same day (0 days; also catches conditions like "не вручено у
 *                                             день його проголошення", which the three codes share)
 * Ages, calendar years and times of day are dropped. Other durations that are not deadlines (sanctions in the
 * Offences Code) are kept; only the three procedure codes are compared.
 */
export function limitsOf(text: string): Limit[] {
  const toks = [...norm(text).toLowerCase().matchAll(/[\p{L}']+|\d+/gu)].map((m) => ({ w: m[0], at: m.index }));
  const out: Limit[] = [];
  const push = (n: number, unit: Unit, from: number, to: number) => {
    const s = Math.max(0, from - 4);
    out.push({ n, unit, key: `${n} ${unit}`, phrase: text.slice(toks[s]!.at, toks[to]!.at + toks[to]!.w.length) });
  };
  for (let i = 0; i < toks.length; i++) {
    const w = toks[i]!.w;
    // A number: digits or a run of number words.
    let n = 0, j = i;
    if (/^\d+$/.test(w)) { n = Number(w); j = i + 1; }
    else while (j < toks.length && NUM.has(toks[j]!.w)) n += NUM.get(toks[j++]!.w)!;
    if (j > i) {
      const mod = toks[j]?.w;
      const hasMod = /^(робоч|календарн)/.test(mod ?? "");
      const unit = unitOf(toks[j + (hasMod ? 1 : 0)]?.w ?? "", hasMod ? mod : undefined);
      const end = j + (hasMod ? 1 : 0), before = toks.slice(Math.max(0, i - 5), i).map((t) => t.w);
      // Not durations: an age ("віком від чотирнадцяти до вісімнадцяти років"), a calendar year ("1950 року")
      // or a time of day ("триває до 24 години").
      const age = unit === "year" && (n >= 1000 || before.some((b) => /^(вік|досяг|старш|молодш)/.test(b)));
      const clock = unit === "hour" && toks[end]!.w === "години" && before.at(-1) === "до";
      if (unit && !age && !clock) push(n, unit, i, end);
      if (unit) { i = end; continue; }
      i = j - 1;
      continue;
    }
    // A compound adjective followed (maybe after one word) by "строк": "у п'ятиденний строк".
    const near = [toks[i + 1]?.w, toks[i + 2]?.w];
    if (near.some((x) => x && /^строк/.test(x))) {
      const p = PREFIX.filter(([, pre]) => w.startsWith(pre)).sort((a, b) => b[1].length - a[1].length)[0];
      const rest = p ? w.slice(p[1].length) : w;
      const adj = ADJ_UNIT.find(([re]) => re.test(rest));
      // A bare "місячний/річний/добовий строк" is one unit; "денний" alone is not a duration.
      if (adj && (p || adj[1] !== "day")) { push(p ? p[0] : 1, adj[1], i, i); continue; }
    }
    if (/^(протягом|впродовж|через)$/.test(w)) {
      const unit = unitOf(toks[i + 1]?.w ?? "", undefined);
      if (unit && /^(дня|доби|години|тижня|місяця|року)$/.test(toks[i + 1]!.w)) { push(1, unit, i, i + 1); i++; continue; }
    }
    // Same day: "у день надходження", "в день її подання".
    if ((w === "у" || w === "в") && toks[i + 1]?.w === "день") {
      const k = /^(її|його|їх)$/.test(toks[i + 2]?.w ?? "") ? i + 3 : i + 2;
      if (/(ння|ття)$/.test(toks[k]?.w ?? "")) { push(0, "day", i, i + 1); i++; continue; }
    }
    if (w === "наступного") {
      const rob = toks[i + 1]?.w.startsWith("робоч");
      if (toks[i + (rob ? 2 : 1)]?.w === "дня") { push(1, rob ? "workday" : "day", i, i + (rob ? 2 : 1)); i += rob ? 2 : 1; }
    }
  }
  return out;
}

// ---- paragraphs ------------------------------------------------------------------------------------------

type Para = { code: CodeId; art: string; title: string; where: string; text: string; limits: Limit[]; notes: string[]; stems: string[] };

// Words that name the court or the kind of case differ between the codes by design; they carry no signal.
const NOISE = /^(господ|адмін|цивіл|публі|суб'є|владн|позив|відпо|кодек)/;
/** Crude stems: the first 5 letters of each word of 4+ letters, numbers excluded so a changed limit can still pair. */
const stemsOf = (t: string) => [...new Set([...t.toLowerCase().replace(/ґ/g, "г").matchAll(/[\p{L}']{4,}/gu)].map((m) => m[0].slice(0, 5)).filter((s) => !NOISE.test(s) && !NUM.has(s)))];

async function paragraphs(code: CodeId, rada: string): Promise<Para[]> {
  const { act, whereOf } = await loadAct(code, rada, true);
  return act.arts.filter((a) => !a.excluded).flatMap((a) => {
    const label = showNo(a.no), where = whereOf.get(label) ?? [];
    const notes = a.lines.filter((l) => l.startsWith("{"));
    return a.lines.slice(1).flatMap((raw, i) => {
      if (!raw || raw.startsWith("{") || (i === 0 && raw === a.title)) return [];
      // Inline editorial notes and quoted titles change between copies without changing the rule.
      const text = norm(raw), clean = text.replace(/\{[^}]*\}/g, " ");
      return [{ code, art: label, title: a.title, where: where[i + 1] ?? "", text, limits: limitsOf(clean), notes, stems: stemsOf(clean.replace(/"[^"]*"/g, " ")) }];
    });
  });
}

// ---- pairing ---------------------------------------------------------------------------------------------

/** For each paragraph of X, its most similar paragraph of Y by Jaccard on stems (counted via an inverted index). */
function best(X: Para[], Y: Para[]): (({ j: number; sim: number }) | undefined)[] {
  const post = new Map<string, number[]>();
  Y.forEach((p, j) => p.stems.forEach((s) => post.set(s, [...(post.get(s) ?? []), j])));
  return X.map((p) => {
    const counts = new Map<number, number>();
    for (const s of p.stems) {
      const js = post.get(s);
      for (const j of js ?? []) counts.set(j, (counts.get(j) ?? 0) + 1);
    }
    let top: { j: number; sim: number } | undefined;
    for (const [j, c] of counts) {
      // Stems are unique per paragraph, so the shared count is the intersection.
      const sim = c / (p.stems.length + Y[j]!.stems.length - c);
      if (!top || sim > top.sim) top = { j, sim };
    }
    return top;
  });
}

// Jaccard on stems. Pairs from 0.4 to 0.5 were all true parallels on a hand read (one code adds a sentence);
// below 0.4 they were neighbours. `--min 0.3` lowers it to look for pairs the default misses.
const MIN_SIM = Number(process.argv[process.argv.indexOf("--min") + 1] ?? "") || 0.4;
const strip = ({ stems: _s, ...r }: Para) => r;
const multiset = (ls: Limit[]) => ls.map((l) => l.key).sort();
/** Keys in x missing from y, counting repeats. */
const minus = (x: string[], y: string[]) => {
  const left = [...y];
  return x.filter((k) => { const i = left.indexOf(k); if (i < 0) return true; left.splice(i, 1); return false; });
};

async function main() {
  const all = new Map<CodeId, Para[]>();
  for (const c of CODES) all.set(c.id, await paragraphs(c.id, c.rada));
  const counts = Object.fromEntries(CODES.map((c) => [c.id, all.get(c.id)!.reduce((s, p) => s + p.limits.length, 0)]));
  const limits = CODES.flatMap((c) => all.get(c.id)!.flatMap((p) => p.limits.map((l) => ({ code: c.id, art: p.art, where: p.where, ...l }))));

  const procedure = CODES.filter((c) => c.pair).map((c) => c.id);
  const pairs: { sim: number; a: Para; b: Para; onlyA: string[]; onlyB: string[] }[] = [];
  for (let x = 0; x < procedure.length; x++) for (let y = x + 1; y < procedure.length; y++) {
    const X = all.get(procedure[x]!)!, Y = all.get(procedure[y]!)!;
    const xy = best(X, Y), yx = best(Y, X);
    xy.forEach((m, i) => {
      // Mutual best match only: the codes reorder and merge paragraphs, and a one-way match is often a neighbour.
      if (!m || m.sim < MIN_SIM || yx[m.j]?.j !== i) return;
      const a = X[i]!, b = Y[m.j]!;
      if (!a.limits.length && !b.limits.length) return;
      const A = multiset(a.limits), B = multiset(b.limits);
      pairs.push({ sim: Math.round(m.sim * 100) / 100, a, b, onlyA: minus(A, B), onlyB: minus(B, A) });
    });
  }
  // "value": each paragraph has a limit the other lacks (30 days vs 20). "extra": one paragraph adds a limit the
  // other doesn't state. "moved": an extra whose limits the other code states in another paragraph of the same
  // article (one code splits a part in two). A hint only: that paragraph can hold a different rule with the same
  // number (KAS 155), so every kind gets a read.
  const elsewhere = (p: Para) => new Set(limits.filter((l) => l.code === p.code && l.art === p.art && l.where !== p.where).map((l) => l.key));
  const diverge = pairs.filter((p) => p.onlyA.length || p.onlyB.length).map((p) => {
    const kind = p.onlyA.length && p.onlyB.length ? "value"
      : p.onlyA.every((k) => elsewhere(p.b).has(k)) && p.onlyB.every((k) => elsewhere(p.a).has(k)) ? "moved" : "extra";
    return { kind, ...p };
  });
  const by = (k: string) => diverge.filter((d) => d.kind === k).length;
  writeFileSync(new URL("../build/terms.json", import.meta.url), JSON.stringify({
    counts, pairsCompared: pairs.length,
    divergences: diverge.map((p) => ({ kind: p.kind, sim: p.sim, onlyA: p.onlyA, onlyB: p.onlyB, a: strip(p.a), b: strip(p.b) })),
    limits,
  }, null, 1));
  console.log(`limits: ${CODES.map((c) => `${c.id} ${counts[c.id]}`).join(", ")}`);
  console.log(`parallel paragraph pairs with a limit on either side: ${pairs.length}; limits differ: ${diverge.length} (value ${by("value")}, extra ${by("extra")}, moved ${by("moved")})`);
  for (const p of diverge.filter((d) => d.kind !== "moved"))
    console.log(`\n${p.kind} [${p.sim}] ${p.a.code} ${p.a.art} #${p.a.where} only [${p.onlyA.join(", ")}] vs ${p.b.code} ${p.b.art} #${p.b.where} only [${p.onlyB.join(", ")}]\n  A: ${p.a.text.slice(0, 260)}\n  B: ${p.b.text.slice(0, 260)}`);
}

if (import.meta.main) await main();
