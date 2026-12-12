// One provision changed by two different laws adopted on the same day (Lexifina's E2): "{Частина друга статті 5 із
// змінами, внесеними згідно із Законами № 1234-IX від 01.02.2023, № 1240-IX від 01.02.2023}". Two laws passed the same
// day may each have been drafted against the old text, so the second may overwrite or miss the first.
// Writes build/sameday.json.
//   node tools/sameday.ts
import { writeFileSync } from "node:fs";
import { ACTS, laws } from "./acts.ts";
import { readArchived, readArchivedOld } from "./html.ts";

type Hit = { rada: string; where: string; date: string; laws: string[]; note: string };
const hits: Hit[] = [];
for (const spec of [...ACTS, ...laws()]) {
  const src = readArchived(spec.rada) ?? readArchivedOld(spec.rada);
  if (!src) continue;
  for (const l of src.lines) {
    if (!l.text.startsWith("{") || !/згідно із Законами|згідно з Законами/.test(l.text)) continue;
    // Only notes about one provision ("Частина", "Пункт", "Абзац", "Стаття"), not the act's header list.
    if (!/^\{\s*(?:Частин|Пункт|Підпункт|Абзац|Статт|Речення)/.test(l.text)) continue;
    const byDate = new Map<string, Set<string>>();
    for (const m of l.text.matchAll(/№\s*(\S+?)\s+від\s+(\d{2}\.\d{2}\.\d{4})/g)) byDate.set(m[2]!, (byDate.get(m[2]!) ?? new Set()).add(m[1]!));
    for (const [date, ns] of byDate) if (ns.size > 1) hits.push({ rada: spec.rada, where: l.anchor, date, laws: [...ns], note: l.text.slice(0, 300) });
  }
}
writeFileSync(new URL("../build/sameday.json", import.meta.url), JSON.stringify(hits, null, 1));
console.log(`${hits.length} provisions changed by two or more laws of the same day, in ${new Set(hits.map((h) => h.rada)).size} acts`);
const pairs = new Map<string, number>();
for (const h of hits) pairs.set(`${h.date} ${h.laws.join("+")}`, (pairs.get(`${h.date} ${h.laws.join("+")}`) ?? 0) + 1);
console.log([...pairs].sort((a, b) => b[1] - a[1]).slice(0, 12));
