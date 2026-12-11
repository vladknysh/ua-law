// Amendments the Rada passed that could not be applied. The Rada's editors note them inside the consolidated text:
// "/-зміни до частини першої статті 43, прийняті Законом України № 3768-IX від 04.06.2024, внести неможливо (не враховані
// зміни, внесені Законом № 3680-IX …)-/". Lexifina's A3/E2: the legislator's change never reached the text in force.
// Writes build/failed.json.
//   node tools/failed.ts
import { writeFileSync } from "node:fs";
import { ACTS, laws } from "./acts.ts";
import { readArchived, readArchivedOld } from "./html.ts";

type Failed = { rada: string; title: string; where: string; law: string; reason: string; text: string };
const out: Failed[] = [];
for (const spec of [...ACTS, ...laws()]) {
  const src = readArchived(spec.rada) ?? readArchivedOld(spec.rada);
  if (!src) continue;
  for (const l of src.lines) {
    if (!l.text.startsWith("{")) continue;
    // One note can hold several; each failed change sits in its own "/- … -/" span or says "внести неможливо".
    const spans = [...l.text.matchAll(/\/-([^/]*?(?:внести неможливо|неможливо внести)[^/]*?)-\//g)].map((m) => m[1]!);
    if (!spans.length && /внести неможливо|неможливо внести/.test(l.text)) spans.push(l.text);
    for (const sp of spans) {
      const law = sp.match(/Закон\S*\s+(?:України\s+)?№\s*(\S+)\s+від\s+(\d{2}\.\d{2}\.\d{4})/);
      out.push({ rada: spec.rada, title: spec.title, where: l.anchor, law: law ? `${law[1]} of ${law[2]}` : "", reason: sp.match(/\(([^)]*)\)/)?.[1] ?? "", text: sp.trim().slice(0, 300) });
    }
  }
}
const byLaw = new Map<string, number>();
for (const f of out) byLaw.set(f.law, (byLaw.get(f.law) ?? 0) + 1);
writeFileSync(new URL("../build/failed.json", import.meta.url), JSON.stringify(out, null, 1));
console.log(`${out.length} amendments the editors could not apply, in ${new Set(out.map((f) => f.rada)).size} acts in force`);
console.log("by amending law:", [...byLaw].sort((a, b) => b[1] - a[1]).slice(0, 8));
console.log("reasons:", Object.entries(out.reduce<Record<string, number>>((r, f) => ((r[f.reason || "(none given)"] = (r[f.reason || "(none given)"] ?? 0) + 1), r), {})).sort((a, b) => b[1] - a[1]).slice(0, 8));
for (const f of out) console.log(`  ${f.rada} #${f.where} ${f.law} | ${f.reason.slice(0, 90)}`);
