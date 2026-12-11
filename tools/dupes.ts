// Rules stated in two different acts whose numbers disagree. Every paragraph of every act is indexed by its
// rare word stems; near-identical paragraphs from different acts are paired (Jaccard ≥ 0.8 on stems), and a pair
// is reported when the numbers that carry meaning differ (amounts, days, percents; not article/part/point
// numbers, dates, years or law numbers). Writes build/dupes.json. Every reported pair needs a human read.
//   node tools/dupes.ts
import { writeFileSync } from "node:fs";
import { ACTS, laws } from "./acts.ts";
import { loadAct } from "./rada.ts";
import { readArchived, readArchivedOld } from "./html.ts";
import { norm, showNo } from "./corpus.ts";

type P = { rada: string; art: string; where: string; text: string; stems: string[]; nums: string[] };

const stemsOf = (t: string) => [...new Set([...t.toLowerCase().matchAll(/[\p{L}']{5,}/gu)].map((m) => m[0].slice(0, 6)))];
// Strip what differs between copies without changing the rule: references, dates, law numbers, quoted titles.
const meaningful = (t: string) =>
  t.replace(/\{[^}]*\}/g, " ").replace(/"[^"]*"/g, " ")
    .replace(/(?:статт|частин|пункт|підпункт|абзац|розділ|глав|підрозділ)[\p{L}]*\s+[\d^.,\s\-–іта]+/giu, " ")
    .replace(/№\s*\S+/g, " ").replace(/\d{1,2}\.\d{1,2}\.\d{2,4}/g, " ").replace(/\b(19|20)\d\d\b/g, " ");
// Leading list labels ("3)", "2.", "14.1.144.") differ between copies and mean nothing here.
const unlabel = (t: string) => t.replace(/^\d+(?:\^\d+)?(?:[.)]|(?:\.\d+(?:\^\d+)?)+\.)\s*/, "");
const numsOf = (t: string) => [...meaningful(unlabel(t)).matchAll(/\d+(?:[.,]\d+)?/g)].map((m) => m[0]).sort();
const QUAL = /^(не|менше|менш|більше|більш|до|понад|від|включно|як|ніж)$/;
const words = (t: string) => meaningful(unlabel(t)).toLowerCase().match(/[\p{L}']+|\d+(?:[.,]\d+)?/gu) ?? [];
/** Words in one copy and not the other, both ways, limited to numbers and qualifiers ("не менше", "до"…). */
function diff(a: string, b: string) {
  const A = words(a), B = words(b), SA = new Set(A), SB = new Set(B);
  const onlyA = A.filter((w) => !SB.has(w)), onlyB = B.filter((w) => !SA.has(w));
  const keep = (ws: string[]) => ws.filter((w) => /^\d/.test(w) || QUAL.test(w));
  return { onlyA: keep(onlyA), onlyB: keep(onlyB) };
}

const paras: P[] = [];
const seen = new Set<string>();
for (const s of [...ACTS, ...laws()]) {
  if (seen.has(s.rada) || (!readArchived(s.rada) && !readArchivedOld(s.rada))) continue;
  // Laws for one year ("Про Державний бюджет України на 2009 рік") repeat last year's rule with new numbers
  // by design: 65 such pairs, no conflicts. Left out.
  if (/на \d{4}(-\d{4})? р/.test(s.title)) continue;
  seen.add(s.rada);
  const { act, whereOf } = await loadAct(s.id, s.rada, s.titled);
  for (const a of act.arts) {
    if (a.excluded) continue;
    a.lines.slice(1).forEach((raw, i) => {
      const text = norm(raw);
      if (text.length < 120 || text.startsWith("{")) return;
      const nums = numsOf(text);
      if (!nums.length) return; // nothing to disagree about
      paras.push({ rada: s.rada, art: showNo(a.no), where: whereOf.get(showNo(a.no))?.[i + 1] ?? "", text, stems: stemsOf(text), nums });
    });
  }
}

// Inverted index over stems that appear in at most 30 paragraphs.
const df = new Map<string, number[]>();
paras.forEach((p, i) => p.stems.forEach((st) => df.set(st, [...(df.get(st) ?? []), i])));
const pairs: { a: P; b: P; sim: number; onlyA: string[]; onlyB: string[] }[] = [];
const done = new Set<string>();
paras.forEach((p, i) => {
  const counts = new Map<number, number>();
  for (const st of p.stems) {
    const post = df.get(st)!;
    if (post.length > 30) continue;
    for (const j of post) if (j > i && paras[j]!.rada !== p.rada) counts.set(j, (counts.get(j) ?? 0) + 1);
  }
  for (const [j, c] of counts) {
    if (c < 6) continue;
    const q = paras[j]!;
    const A = new Set(p.stems), inter = q.stems.filter((x) => A.has(x)).length;
    const sim = inter / (A.size + q.stems.length - inter);
    if (sim < 0.8) continue;
    const k = `${i}:${j}`;
    if (done.has(k)) continue;
    done.add(k);
    const d = diff(p.text, q.text);
    if (d.onlyA.length || d.onlyB.length) pairs.push({ a: p, b: q, sim, ...d });
  }
});

pairs.sort((x, y) => y.sim - x.sim);
const strip = ({ stems: _s, ...r }: P) => r;
writeFileSync(new URL("../build/dupes.json", import.meta.url), JSON.stringify(pairs.map((x) => ({ sim: x.sim, onlyA: x.onlyA, onlyB: x.onlyB, a: strip(x.a), b: strip(x.b) })), null, 1));
console.log(`${paras.length} paragraphs, ${pairs.length} near-identical cross-act pairs differing in a number or qualifier`);
for (const x of pairs.slice(0, 40))
  console.log(`\n[${x.sim.toFixed(2)}] ${x.a.rada} ст.${x.a.art} #${x.a.where} only [${x.onlyA.join(" ")}] vs ${x.b.rada} ст.${x.b.art} #${x.b.where} only [${x.onlyB.join(" ")}]\n  A: ${x.a.text.slice(0, 200)}\n  B: ${x.b.text.slice(0, 200)}`);
