// Borrowed definitions: "кінцевий бенефіціарний власник - у значенні, наведеному в Законі України "Про запобігання …"",
// or "термін "суб'єкт господарювання" вживається у значенні, наведеному в Господарському кодексі України". Does the
// named act define that term? Definitions are read the way tools/defs.ts reads them (definitions articles, one term
// per line), for every act in force. Writes build/borrowed.json.
//   node tools/borrowed.ts
import { writeFileSync } from "node:fs";
import { ACTS, laws, titleKey } from "./acts.ts";
import { readArchived, readArchivedOld } from "./html.ts";
import { norm, showNo } from "./corpus.ts";
import { loadAct } from "./rada.ts";
import { cards, secFiles, secLines } from "./secfetch.ts";

// Numbered ("12) термін - …", "14.1.54. …") or, in many laws, unnumbered paragraphs ("близькі особи - …").
const DEF = /^(\d+(?:\^\d+)?\)\s+|\d+(?:\^\d+)?(?:\.\d+(?:\^\d+)?)+\.\s+)?(.{2,90}?)\s+[-–—]\s+(.{3,})$/;
const OPEN = /терміни\s+(?:\S+\s+){0,3}вживаються|поняття\s+(?:\S+\s+){0,3}вживаються/i;
const key = (t: string) => t.toLowerCase().replace(/[’ʼ`]/g, "'").replace(/["«»]/g, "").replace(/\s*\([^)]*\)\s*/g, " ").replace(/\s+/g, " ").trim();
// Words compared by their first letters, so "суб'єкта господарювання" meets "суб'єкт господарювання".
const stem = (t: string) => key(t).replace(/ україни$/, "").split(" ").map((w) => w.slice(0, w.length <= 5 ? 3 : w.length - 3)).join(" ");

type Act = { id: string; rada: string; title: string; terms: Map<string, string>; stems: Set<string>; body: string };
const acts = new Map<string, Act>();
const texts: { spec: { id: string; rada: string }; lines: { t: string; where: string; inDefs: boolean }[] }[] = [];
const specs = [...ACTS, ...laws()].filter((s) => readArchived(s.rada) || readArchivedOld(s.rada));
for (const spec of specs) {
  const { act, whereOf } = await loadAct(spec.id, spec.rada, spec.titled);
  const terms = new Map<string, string>();
  const lines: { t: string; where: string; inDefs: boolean }[] = [];
  for (const a of act.arts) {
    if (a.excluded) continue;
    let on = OPEN.test(a.title);
    a.lines.slice(1).forEach((raw, i) => {
      const t = norm(raw);
      const where = whereOf.get(showNo(a.no))?.[i + 1] ?? "";
      if (OPEN.test(t)) on = true;
      lines.push({ t, where, inDefs: on });
      if (!on || t.startsWith("{")) return;
      const m = t.match(DEF);
      if (m && !/^(у|в) значенн/.test(m[3]!)) terms.set(key(m[2]!), m[2]!);
    });
  }
  acts.set(spec.id, { id: spec.id, rada: spec.rada, title: spec.title, terms, stems: new Set([...terms.keys()].map(stem)), body: lines.filter((l) => !l.t.startsWith("{")).map((l) => l.t).join(" ").toLowerCase().replace(/[’ʼ`]/g, "'").replace(/["«»()]/g, " ").replace(/\s+/g, " ") });
  texts.push({ spec, lines });
}
// Cabinet resolutions fetched so far (tools/secfetch.ts): they borrow terms too, and only cite, so they add no terms.
const cabinet = new Map(cards().map((c) => [c.nreg, c.organ]));
for (const file of secFiles()) {
  const nreg = file.slice(0, -5).replace(/_/g, "/");
  if (cabinet.get(nreg) !== "2") continue;
  let on = false;
  const lines = secLines(file).map((l) => { const t = norm(l.text); if (OPEN.test(t)) on = true; return { t, where: l.anchor, inDefs: on }; });
  texts.push({ spec: { id: nreg, rada: nreg }, lines });
}
const byTitle = new Map(laws().map((l) => [l.titleKey, l.id]));
// Codes by the name used in "у значенні, наведеному в Податковому кодексі України".
const CODES: [RegExp, string][] = ACTS.map((a) => [new RegExp(a.title.replace(/України$/, "").trim().split(" ").map((w) => w.slice(0, Math.max(4, w.length - 3))).join("\\S*\\s+") + "\\S*", "i"), a.id]);

type Hit = { rada: string; where: string; term: string; cited: string; citedRada: string; found: "exact" | "stem" | "used" | "none"; text: string };
const hits: Hit[] = [];
let borrowed = 0, unresolved = 0;
const PHRASE = /(?:у|в)\s+значенн\S*,?\s+(?:що\s+)?(?:наведен|визначен|встановлен|передбачен)\S*\s+(?:у|в)\s+/;
for (const { spec, lines } of texts)
  for (const l of lines) {
    if (l.t.startsWith("{")) continue;
    const p = l.t.match(PHRASE);
    if (!p || p.index === undefined) continue;
    // Only the words since the last act named before the phrase: "терміни "А" … у Законі "Про Х", а термін "Б" - у значенні …".
    const head0 = l.t.slice(0, p.index), rest = l.t.slice(p.index + p[0].length);
    const cut = [...head0.matchAll(/Закон\S*\s+України\s+"[^"]*"|[Кк]одекс\S*(?:\s+України)?/g)].at(-1);
    const head = cut ? head0.slice(cut.index! + cut[0].length) : head0;
    // "Інші терміни вживаються у значенні, наведеному в …": no term named.
    if (/^(?:\d+\.\s*)?(?:Інші|Решта|Терміни,? що|Усі)\b/.test(head.trim())) continue;
    // The terms: quoted ones before the phrase ("терміни "А", "Б" вживаються …"), else, in a definitions list,
    // the words before the dash ("12) кінцевий бенефіціарний власник - у значенні …").
    let terms = [...head.matchAll(/"([^"]{2,90})"/g)].map((m) => m[1]!);
    if (!terms.length && l.inDefs) {
      const d = head.match(/^(?:\d+(?:\^\d+)?\)\s+|\d+(?:\^\d+)?(?:\.\d+(?:\^\d+)?)+\.\s+)?(.{2,90}?)\s+[-–—]\s*$/);
      if (d) terms = [d[1]!];
    }
    // Quoted law titles ("Про санкції") and "інші терміни" are not terms.
    terms = terms.map((t) => t.replace(/\s*\([^)]*\)/g, "").trim()).filter((t) => t.split(" ").length <= 8 && !/^Про\s/.test(t) && !/^(інші|решта)\b/i.test(t));
    if (!terms.length) continue;
    const q = rest.match(/^(?:(?:статті|пункті|частині|абзаці|підпункті)\s+\S+\s+){0,4}Закон\S*\s+України\s+"([^"]+)"/);
    let cited = q ? byTitle.get(titleKey(q[1]!)) : undefined;
    // Several acts named ("… Законах України "Про А" та "Про Б""): which term comes from which is not said.
    if ((rest.match(/"Про /g)?.length ?? 0) > 1 || /кодекс/i.test(rest) && q) { borrowed += terms.length; unresolved += terms.length; continue; }
    if (!q) for (const [re, id] of CODES) if (re.test(rest.slice(0, 100))) { cited = id; break; }
    // "у цьому Законі", "у статті 1 цього Кодексу": the act itself.
    if (!q && !cited && /^(?:(?:статті|пункті|частині|абзаці|підпункті)\s+\S+\s+){0,4}(?:цьому|цього|цій|цієї)\s/.test(rest)) cited = spec.id;
    for (const term of terms) {
      borrowed++;
      if (!cited || !acts.has(cited)) { unresolved++; continue; }
      const c = acts.get(cited)!;
      // "used": the act has the words (by stem) somewhere, maybe defined in a form we don't read. "none": not even that.
      const words = new RegExp(stem(term).split(" ").map((w) => w.replace(/[.*+?^${}()|[\]\\]/g, "\\$&")).join("\\S*\\s+"));
      const found = c.terms.has(key(term)) ? "exact" : c.stems.has(stem(term)) ? "stem" : words.test(c.body) ? "used" : "none";
      hits.push({ rada: spec.rada, where: l.where, term, cited: c.title, citedRada: c.rada, found, text: l.t.slice(0, 300) });
    }
  }
// Lean: for every act a borrowing names, its defined terms; each borrowing is proved present in that list ("exact")
// or absent from it (all others: a different form, used without a definition, or not there at all).
const lean = (x: string) => `"${x.replace(/\\/g, "\\\\").replace(/"/g, '\\"')}"`;
const cited = [...new Set(hits.map((h) => h.citedRada))];
const idOf = new Map([...acts.values()].map((a) => [a.rada, a]));
const blocks = cited.map((rada, k) => {
  const a = idOf.get(rada)!, hs = hits.filter((h) => h.citedRada === rada);
  const yes = [...new Set(hs.filter((h) => h.found === "exact").map((h) => key(h.term)))], no = [...new Set(hs.filter((h) => h.found !== "exact").map((h) => key(h.term)))];
  return `/-- ${a.title} (${rada}): its defined terms. -/\ndef terms_${k} : List String := [${[...a.terms.keys()].map(lean).join(", ")}]\n` +
    (yes.length ? `theorem defined_${k} : [${yes.map(lean).join(", ")}].all (terms_${k}.contains ·) = true := by decide +kernel\n` : "") +
    (no.length ? `theorem not_defined_${k} : [${no.map(lean).join(", ")}].all (fun t => !terms_${k}.contains t) = true := by decide +kernel\n` : "");
});
writeFileSync(new URL("../UaLaw/Borrowed.lean", import.meta.url), `/-! Borrowed definitions ("у значенні, наведеному в Законі …"): generated by tools/borrowed.ts. For each act named,
its defined terms as read from its definitions articles; borrowed terms proved to be among them, or not. -/\nnamespace UaLaw.Borrowed\n\nset_option maxRecDepth 100000\n\n${blocks.join("\n")}\nend UaLaw.Borrowed\n`);
const none = hits.filter((h) => h.found === "none");
writeFileSync(new URL("../build/borrowed.json", import.meta.url), JSON.stringify({ borrowed, unresolved, resolved: hits.length, none: none.length, hits }, null, 1));
console.log(`${borrowed} borrowed definitions, ${hits.length} resolved to an act in force (${unresolved} not): ${["exact", "stem", "used", "none"].map((f) => `${f} ${hits.filter((h) => h.found === f).length}`).join(", ")}`);
for (const h of none.slice(0, 60)) console.log(`${h.rada} #${h.where} «${h.term}» → ${h.citedRada} ${h.cited.slice(0, 60)}`);
