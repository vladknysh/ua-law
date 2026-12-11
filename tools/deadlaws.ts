// References by title to laws that have lost force: "відповідно до Закону України "Про міліцію"" in an act in force,
// where every law with that title in the Rada's register is no longer in force (status 1 or 9) and none is.
// Writes build/deadlaws.json.
//   node tools/deadlaws.ts
import { readFileSync, writeFileSync } from "node:fs";
import { ACTS, laws, titleKey } from "./acts.ts";
import { norm, showNo } from "./corpus.ts";
import { readArchived, readArchivedOld } from "./html.ts";
import { loadAct } from "./rada.ts";

const ROOT = new URL("../", import.meta.url).pathname;
const FINAL = /^(Прикінцеві|Перехідні|Прикінцеві та перехідні|Перехідні та прикінцеві) положення\.?$/i;

/** Minimal CSV reader for the register's cards (quoted fields, doubled quotes). */
function rows(text: string): Record<string, string>[] {
  const out: string[][] = [];
  let row: string[] = [], cell = "", q = false;
  for (let i = 0; i < text.length; i++) {
    const c = text[i]!;
    if (q) { if (c === '"' && text[i + 1] === '"') { cell += '"'; i++; } else if (c === '"') q = false; else cell += c; }
    else if (c === '"') q = true;
    else if (c === ",") { row.push(cell); cell = ""; }
    else if (c === "\n") { row.push(cell.replace(/\r$/, "")); out.push(row); row = []; cell = ""; }
    else cell += c;
  }
  const [head, ...body] = out;
  return body.map((r) => Object.fromEntries(head!.map((h, i) => [h, r[i] ?? ""])));
}

const cards = rows(readFileSync(`${ROOT}build/ogd/cards.csv`, "utf8")).filter((r) => r.types!.split("|").includes("1"));
const live = new Set(cards.filter((r) => r.status === "5").map((r) => titleKey(r.nazva!)));
const dead = new Map<string, { nreg: string; status: string }[]>();
for (const r of cards) {
  if (r.status !== "1" && r.status !== "9") continue;
  const k = titleKey(r.nazva!);
  if (live.has(k)) continue; // a law in force has the same title: the reference may mean it
  dead.set(k, [...(dead.get(k) ?? []), { nreg: r.nreg!, status: r.status! }]);
}

// "Закону України "Про міліцію"", "Законом "Про …"", also «…».
const REF = /Закон\S*(?:\s+України)?\s+["«“]([^"»”]{5,300})["»”]/g;
type Hit = { rada: string; art: string; where: string; title: string; dead: { nreg: string; status: string }[]; quote: string };
const hits: Hit[] = [];
let scanned = 0, cited = 0;
for (const spec of [...ACTS, ...laws()]) {
  if (!readArchived(spec.rada) && !readArchivedOld(spec.rada)) continue;
  const { act, whereOf } = await loadAct(spec.id, spec.rada, spec.titled);
  scanned++;
  for (const a of act.arts) {
    // Final provisions repeal old laws by name ("визнати такими, що втратили чинність: Закон …"): not references.
    if (a.excluded || FINAL.test(a.title)) continue;
    a.lines.forEach((raw, i) => {
      if (i === 0) return;
      const text = norm(raw).replace(/\{[^}]*\}/g, " ");
      // Text that deals with the old law on purpose ("а після втрати ним чинності", "що діяв до …") is not a stale reference.
      if (/втратил\S* чинність|втрачає чинність|втрат\S* (?:ним |нею )?чинност|що діяв|що діяли|до набрання чинності/.test(text)) return;
      for (const m of text.matchAll(REF)) {
        cited++;
        const d = dead.get(titleKey(m[1]!));
        if (d) hits.push({ rada: spec.rada, art: showNo(a.no), where: whereOf.get(showNo(a.no))?.[i] ?? "", title: m[1]!, dead: d, quote: m[0].slice(0, 160) });
      }
    });
  }
}
writeFileSync(`${ROOT}build/deadlaws.json`, JSON.stringify({ scanned, cited, hits }, null, 1));
console.log(`${scanned} acts, ${cited} references to laws by title, ${hits.length} to a law no longer in force`);
const by = new Map<string, Hit[]>();
for (const h of hits) by.set(h.title, [...(by.get(h.title) ?? []), h]);
for (const [t, hs] of [...by].sort((a, b) => b[1].length - a[1].length))
  console.log(` ${hs.length}× "${t.slice(0, 90)}" (${hs[0]!.dead.map((d) => d.nreg).join(", ")}) ← ${[...new Set(hs.map((h) => h.rada))].slice(0, 6).join(", ")}`);
