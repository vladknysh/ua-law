// Finds numeric brackets that a rule lists one after another ("від 20 000 до 49 000 …", "від 50 000 до 99 999 …")
// and reports values no bracket covers (gaps) or two brackets cover (overlaps). After @dtsbourg's French check.
// Only runs of consecutive points/paragraphs of one article, each holding one "від A до B" (or "до B" / "понад A"),
// with the same unit word after the numbers. Writes build/brackets.json.
//   node tools/brackets.ts
import { writeFileSync } from "node:fs";
import { ACTS, laws } from "./acts.ts";
import { loadAct } from "./rada.ts";
import { readArchived } from "./html.ts";
import { showNo } from "./corpus.ts";

type Br = { lo: number; hi: number; loOpen: boolean; text: string; where: string };
export type Run = { rada: string; act: string; art: string; unit: string; brackets: Br[]; gaps: [number, number][]; overlaps: [number, number][] };

const num = (s: string) => Number(s.replace(/[\s ]/g, "").replace(",", "."));
const N = String.raw`(\d{1,3}(?:[  ]\d{3})+|\d+(?:,\d+)?)`;
// "від 20 000 до 49 000 осіб", "до 5 тисяч", "понад 100 000"; unit = the first word after the numbers.
const RANGE = new RegExp(String.raw`(?:^|\s)(?:від|з)\s+${N}\s+до\s+${N}\s+([\p{L}']+)`, "u");
const UPTO = new RegExp(String.raw`(?:^|\s)до\s+${N}\s+([\p{L}']+)`, "u");
const OVER = new RegExp(String.raw`(?:^|\s)(?:понад|більше|більш як|понад)\s+${N}\s+([\p{L}']+)`, "u");

function bracketOf(line: string): (Omit<Br, "where" | "text"> & { unit: string }) | undefined {
  let m = line.match(RANGE);
  if (m) return { lo: num(m[1]!), hi: num(m[2]!), loOpen: false, unit: m[3]!.slice(0, 5) };
  m = line.match(OVER);
  if (m && !line.match(UPTO)) return { lo: num(m[1]!), hi: Infinity, loOpen: true, unit: m[2]!.slice(0, 5) };
  m = line.match(UPTO);
  if (m) return { lo: 0, hi: num(m[1]!), loOpen: false, unit: m[2]!.slice(0, 5) };
}

function scan(rada: string, id: string, arts: Awaited<ReturnType<typeof loadAct>>["act"]["arts"], whereOf: Map<string, string[]>): Run[] {
  const runs: Run[] = [];
  for (const a of arts) {
    let cur: (Br & { unit: string })[] = [];
    const flush = () => {
      // A ladder: same unit, at most one open-low "до B" and one open-high "понад A", the rest "від A до B".
      const upto = cur.filter((b) => b.lo === 0 && !b.loOpen).length, over = cur.filter((b) => b.hi === Infinity).length;
      if (cur.length >= 3 && upto <= 1 && over <= 1 && cur.every((b) => b.unit === cur[0]!.unit)) {
        const bs = [...cur].sort((x, y) => x.lo - y.lo);
        const gaps: [number, number][] = [], overlaps: [number, number][] = [];
        for (let i = 1; i < bs.length; i++) {
          const p = bs[i - 1]!, q = bs[i]!;
          // "понад A" starts after A; "від A" starts at A. Integers: the next bracket should start at p.hi + 1 (or p.hi when open).
          const start = q.loOpen ? q.lo + 1 : q.lo;
          const ints = Number.isInteger(p.hi) && Number.isInteger(start);
          if (ints && start > p.hi + 1) gaps.push([p.hi + 1, start - 1]);
          // Only a shared boundary ("до 500" and "від 500"): wider overlaps are nested caps, not a ladder.
          if (start === p.hi) overlaps.push([start, start]);
        }
        if (gaps.length || overlaps.length)
          runs.push({ rada, act: id, art: showNo(a.no), unit: cur[0]!.unit, brackets: bs.map(({ unit: _u, ...b }) => b), gaps, overlaps });
      }
      cur = [];
    };
    a.lines.slice(1).forEach((l, i) => {
      const b = bracketOf(l);
      if (b) cur.push({ ...b, text: l.slice(0, 160), where: whereOf.get(showNo(a.no))?.[i + 1] ?? "" });
      else if (!l.startsWith("{")) flush();
    });
    flush();
  }
  return runs;
}

const out: Run[] = [];
for (const s of [...ACTS, ...laws().filter((l) => readArchived(l.rada))]) {
  const { act, whereOf } = await loadAct(s.id, s.rada, s.titled);
  out.push(...scan(s.rada, s.id, act.arts, whereOf));
}
writeFileSync(new URL("../build/brackets.json", import.meta.url), JSON.stringify(out, (_k, v) => (v === Infinity ? "∞" : v), 1));
console.log(`runs with a gap or overlap: ${out.length}`);
for (const r of out)
  console.log(`\n${r.rada} ст.${r.art} [${r.unit}] gaps ${JSON.stringify(r.gaps)} overlaps ${JSON.stringify(r.overlaps)}\n${r.brackets.map((b) => `  #${b.where} ${b.text.slice(0, 110)}`).join("\n")}`);
