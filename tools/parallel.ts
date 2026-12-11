// Finds rules stated twice in two acts and reports where the copies disagree.
// Ukrainian labour law states many rules both in the Labour Code (KZpP) and in a special law
// (e.g. the Law "Про відпустки" restates KZpP chapter V). Paragraphs are paired by word overlap;
// a pair whose numbers differ is a candidate "conflicting figure".
//   node tools/parallel.ts            writes build/parallel.json
import { writeFileSync } from "node:fs";
import { loadAct, type Where } from "./rada.ts";
import { showNo, type Art } from "./corpus.ts";

type Para = { act: string; art: string; where: Where; text: string; stems: Set<string>; nums: string[] };

const NUM_WORDS: Record<string, string> = {
  "одного": "1", "одна": "1", "один": "1", "двох": "2", "два": "2", "дві": "2", "трьох": "3", "три": "3",
  "чотирьох": "4", "п'яти": "5", "шести": "6", "семи": "7", "восьми": "8", "дев'яти": "9", "десяти": "10",
  "дванадцяти": "12", "чотирнадцяти": "14", "п'ятнадцяти": "15", "вісімнадцяти": "18", "тридцяти": "30",
};

/** Numbers that carry a rule's meaning: digits and number words, in order. */
const numbersOf = (t: string) =>
  [...t.matchAll(/(\d+(?:,\d+)?)|([\p{L}']+)/gu)].flatMap((m) => (m[1] ? [m[1]] : m[2] && NUM_WORDS[m[2].toLowerCase()] ? [NUM_WORDS[m[2].toLowerCase()]!] : []));

/** Crude stemming: the first 5 letters of each word over 3 letters. Enough to match inflected copies. */
const stemsOf = (t: string) => new Set([...t.toLowerCase().matchAll(/[\p{L}']{4,}/gu)].map((m) => m[0].slice(0, 5)));

function paras(actId: string, arts: Art[], whereOf: Map<string, Where[]>, pick: (a: Art) => boolean): Para[] {
  return arts.filter((a) => !a.excluded && pick(a)).flatMap((a) =>
    a.lines.slice(1).flatMap((text, i) => {
      if (!text || text.startsWith("{") || text.length < 40) return [];
      // Drop editorial notes and quoted law titles: they differ between copies without changing the rule.
      const clean = text.replace(/\{[^}]*\}/g, "").replace(/"[^"]*"/g, '""');
      return [{ act: actId, art: showNo(a.no), where: whereOf.get(showNo(a.no))?.[i + 1] ?? "", text, stems: stemsOf(clean), nums: numbersOf(clean) }];
    }));
}

const jaccard = (a: Set<string>, b: Set<string>) => {
  let i = 0;
  for (const x of a) if (b.has(x)) i++;
  return i / (a.size + b.size - i);
};

export type Pair = { sim: number; a: Omit<Para, "stems">; b: Omit<Para, "stems">; numsDiffer: boolean; onlyA: string[]; onlyB: string[] };

async function main() {
  const load = async (id: string, rada: string) => ({ id, ...(await loadAct(id, rada, true)) });
  const kz = await load("KZpP", "322-08");
  const lv = await load("ZproV", "504/96-вр");
  const A = paras(kz.id, kz.act.arts, kz.whereOf, (a) => (a.no.n >= 74 && a.no.n <= 84) || (a.no.n >= 179 && a.no.n <= 182));
  const B = paras(lv.id, lv.act.arts, lv.whereOf, () => true);
  const pairs: Pair[] = [];
  for (const a of A) {
    let best: { p: Para; sim: number } | undefined;
    for (const b of B) {
      const sim = jaccard(a.stems, b.stems);
      if (!best || sim > best.sim) best = { p: b, sim };
    }
    if (!best || best.sim < 0.55) continue;
    const b = best.p;
    const ms = (x: string[], y: string[]) => x.filter((n, i) => x.indexOf(n) === i && !y.includes(n));
    const onlyA = ms(a.nums, b.nums), onlyB = ms(b.nums, a.nums);
    const { stems: _a, ...ra } = a;
    const { stems: _b, ...rb } = b;
    pairs.push({ sim: Math.round(best.sim * 100) / 100, a: ra, b: rb, numsDiffer: onlyA.length + onlyB.length > 0, onlyA, onlyB });
  }
  writeFileSync(new URL("../build/parallel.json", import.meta.url), JSON.stringify(pairs, null, 1));
  console.log(`pairs ${pairs.length}, numbers differ in ${pairs.filter((p) => p.numsDiffer).length}`);
  for (const p of pairs.filter((p) => p.numsDiffer))
    console.log(`\n[${p.sim}] KZpP ${p.a.art} (#${p.a.where}) vs Law ${p.b.art} (#${p.b.where}): KZpP-only ${p.onlyA.join(",")} | Law-only ${p.onlyB.join(",")}\n  K: ${p.a.text.slice(0, 220)}\n  L: ${p.b.text.slice(0, 220)}`);
}

await main();
