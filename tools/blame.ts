// Which amending law (or Constitutional Court ruling) left references dangling? Groups the broken references
// in build/findings.json by the act named in the repeal note of their target. Writes build/blame.json.
//   node tools/blame.ts
import { readFileSync, writeFileSync } from "node:fs";

type B = { rada: string; art: string; where: string; target: string; repealedBy?: string };
const { broken } = JSON.parse(readFileSync(new URL("../build/findings.json", import.meta.url), "utf8")) as { broken: B[] };
const by = new Map<string, { date: string; refs: B[] }>();
for (const b of broken) {
  const n = b.repealedBy ?? "";
  const m = n.match(/Закон\S*\s+№\s*(\S+)\s+від\s+(\d\d)\.(\d\d)\.(\d{4})/) ?? n.match(/Конституційного Суду[^№]*№\s*(\S+)\s+від\s+(\d\d)\.(\d\d)\.(\d{4})/);
  if (!m) continue;
  const key = `${/Конституційного/.test(n) && !/Закон/.test(n.split("№")[0]!) ? "Constitutional Court" : "Law"} ${m[1]}`;
  const e = by.get(key) ?? { date: `${m[4]}-${m[3]}-${m[2]}`, refs: [] };
  e.refs.push(b);
  by.set(key, e);
}
const rows = [...by].map(([act, e]) => ({ act, date: e.date, count: e.refs.length, refs: e.refs.map((r) => ({ from: r.rada, art: r.art, where: r.where, target: r.target })) }))
  .sort((a, b) => b.count - a.count || a.date.localeCompare(b.date));
writeFileSync(new URL("../build/blame.json", import.meta.url), JSON.stringify(rows, null, 1));
console.log(`${rows.length} acts left ${rows.reduce((s, r) => s + r.count, 0)} references dangling`);
for (const r of rows.slice(0, 10)) console.log(`${String(r.count).padStart(3)}  ${r.act} (${r.date})  ${[...new Set(r.refs.map((x) => `${x.from} ст.${x.art}`))].slice(0, 3).join(", ")}`);
