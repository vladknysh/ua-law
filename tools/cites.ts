// Who cites this provision? Run before repealing or renumbering something: every hit is a reference
// the amending bill must also change, or it will dangle (as KPK art. 219 part 2 did after Law 3509-IX).
//   node tools/cites.ts <nreg> <article> [part] [point]      e.g. node tools/cites.ts 4651-17 219 2
// Reads build/refs.json (written by gen.ts). A reference to the whole article counts for any part of it.
import { readFileSync } from "node:fs";

const [nreg, art, part, point] = process.argv.slice(2);
if (!nreg || !art) throw new Error("usage: node tools/cites.ts <nreg> <article> [part] [point]");
const norm = (x?: string) => (x ?? "").replace("^", "-");
const refs = JSON.parse(readFileSync(new URL("../build/refs.json", import.meta.url), "utf8")) as string[][];
const hits = refs.filter(([, , , to, a, p, q]) =>
  to === nreg && a === norm(art) && (!part || !p || p === norm(part)) && (!point || !q || q === norm(point)));
for (const [from, a, where, , , p, q] of hits)
  console.log(`${from} ст. ${a}  → ч. ${p || "-"} п. ${q || "-"}  https://zakon.rada.gov.ua/laws/show/${from}#${where}`);
console.log(`${hits.length} reference(s)`);
