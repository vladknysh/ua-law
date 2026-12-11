// Prints one article as parsed (parts, points) next to its source paragraphs, to check a finding by hand.
//   node tools/art.ts <nreg> <article, e.g. 28 or 35^1>
import { loadAct } from "./rada.ts";
import { textIndex } from "./html.ts";
import { parseNo, sameNo, showNo } from "./corpus.ts";

const [nreg, raw] = process.argv.slice(2);
// Only acts in the local archive: an unknown id would otherwise fall through to a live fetch from the Rada.
if (!textIndex().has(nreg!)) throw new Error(`${nreg} is not in build/ogd/texts.csv (usage: node tools/art.ts <nreg> <article>)`);
const { act, whereOf } = await loadAct("x", nreg!, true);
const no = parseNo(raw!);
const a = act.arts.find((x) => sameNo(x.no, no));
if (!a) throw new Error(`no article ${raw} in ${nreg}`);
console.log(`ст. ${showNo(a.no)} ${a.title}${a.excluded ? " (repealed)" : ""}`);
for (const p of a.parts) console.log(`  ч.${showNo(p.no)}${p.excluded ? " x" : ""} points [${p.points.map(showNo).join(",")}]${p.gone.length ? ` gone [${p.gone.map((g) => showNo(g.no)).join(",")}]` : ""}`);
a.lines.slice(1).forEach((l, i) => console.log(`  #${whereOf.get(showNo(a.no))?.[i + 1]} ${l.slice(0, 110)}`));
