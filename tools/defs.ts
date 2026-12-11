// Terms one act defines twice. Definitions sit in articles that say "терміни (поняття) вживаються в такому
// значенні", one per line: "12) кінцевий бенефіціарний власник - …" (laws) or "14.1.54. …" (Tax Code).
// Each act may define a word its own way ("у цьому Законі"), so only a term defined twice inside the same act
// counts; the two texts are shown so a person can judge whether they conflict. Writes build/defs.json.
//   node tools/defs.ts
import { writeFileSync } from "node:fs";
import { ACTS, laws } from "./acts.ts";
import { readArchived, readArchivedOld } from "./html.ts";
import { norm, showNo } from "./corpus.ts";
import { loadAct } from "./rada.ts";

const DEF = /^(\d+(?:\^\d+)?\)|\d+(?:\^\d+)?(?:\.\d+(?:\^\d+)?)+\.)\s+(.{2,90}?)\s+[-–—]\s+(.{10,})$/;
const OPEN = /терміни\s+(?:\S+\s+){0,3}вживаються|поняття\s+(?:\S+\s+){0,3}вживаються/i;
// Parentheses are dropped (abbreviations like "(ППП)") unless they scope the definition ("(для цілей розділу V …)"):
// a scoped second definition is deliberate, not a conflict.
const key = (t: string) => t.toLowerCase().replace(/[’ʼ`]/g, "'").replace(/\s*\((?![^)]*для цілей)[^)]*\)\s*/g, " ").replace(/\s+/g, " ").trim();

type Def = { term: string; text: string; where: string };
export type Dup = { rada: string; title: string; term: string; defs: Def[] };

const out: Dup[] = [];
let acts = 0, total = 0;
const seen = new Set<string>();
for (const spec of [...ACTS, ...laws()]) {
  if (seen.has(spec.rada) || (!readArchived(spec.rada) && !readArchivedOld(spec.rada))) continue;
  seen.add(spec.rada);
  // The parsed articles: quoted amendments and acts quoted whole are already left out there.
  const { act, whereOf } = await loadAct(spec.id, spec.rada, spec.titled);
  acts++;
  const defs = new Map<string, Def[]>();
  for (const a of act.arts) {
    if (a.excluded) continue;
    let on = OPEN.test(a.title);
    a.lines.slice(1).forEach((raw, i) => {
      const t = norm(raw);
      if (OPEN.test(t)) { on = true; return; }
      if (!on || t.startsWith("{")) return;
      const m = t.match(DEF);
      if (!m) return;
      const term = m[2]!.replace(/^["«]|["»]$/g, "");
      if (/(^|\s)(це|є)\s|[,;:"]/.test(term) || term.split(" ").length > 8) return; // a sentence, not a term
      if (/^(у|в) значенні/.test(m[3]!)) return; // "у значенні, наведеному в …": points elsewhere, not a definition
      const k = key(term);
      defs.set(k, [...(defs.get(k) ?? []), { term, text: m[3]!.slice(0, 400), where: whereOf.get(showNo(a.no))?.[i + 1] ?? "" }]);
      total++;
    });
  }
  for (const [, ds] of defs) if (ds.length >= 2) out.push({ rada: spec.rada, title: spec.title, term: ds[0]!.term, defs: ds });
}
writeFileSync(new URL("../build/defs.json", import.meta.url), JSON.stringify(out, null, 1));
console.log(`${acts} acts, ${total} definitions, ${out.length} terms defined twice in one act`);
for (const d of out.slice(0, 40)) {
  const same = new Set(d.defs.map((x) => x.text)).size === 1;
  console.log(`\n${d.rada} «${d.term}» ×${d.defs.length}${same ? " (same text)" : ""}`);
  for (const x of d.defs) console.log(`   #${x.where} ${x.text.slice(0, 120)}`);
}
