// References from every other act into the Tax Code: "підпунктом 14.1.54 пункту 14.1 статті 14 Податкового
// кодексу України", "статтею 167 Податкового кодексу України", "пунктом 44 підрозділу 4 розділу XX Податкового
// кодексу України". Checked against the Tax Code model from tools/tax.ts (run it first), proved in Lean in
// UaLaw/Tax/FromActs.lean against UaLaw.Tax.PdK's own `code` and `xx`, and listed in build/taxrefs.json.
//   node tools/tax.ts && node tools/taxrefs.ts
import { readFileSync, writeFileSync } from "node:fs";
import { ACTS, adopted, laws } from "./acts.ts";
import { norm, parseNo, showNo, type No } from "./corpus.ts";
import { readArchived, readArchivedOld } from "./html.ts";
import { loadAct } from "./rada.ts";
import { cards, secFiles, secLines } from "./secfetch.ts";

const ROOT = new URL("../", import.meta.url).pathname;
const TAX = "2755-17";
type Model = { arts: { no: No; paths: string[]; gone: string[]; repealed: boolean }[]; subs: { no: No; items: string[]; gone: string[] }[] };
const model: Model = JSON.parse(readFileSync(`${ROOT}build/tax-PdK-model.json`, "utf8"));

const SEG = String.raw`\d+(?:\^\d+)?`;
const PATH = String.raw`${SEG}(?:\.${SEG})+`;
const SEP = String.raw`(?:\s*,\s*|\s+і\s+|\s+та\s+|\s*[-–]\s*)`;
const NAME = String.raw`\s+Податкового\s+кодексу\s+України`;
// A decimal path list, optionally "пункту X" and "статті N", then the code's name.
const PATH_REF = new RegExp(String.raw`(?:під)?пункт[а-яії]*\s+(${PATH}(?:${SEP}${PATH})*)(?:\s+пункту\s+(${PATH}))?(?:\s+статті\s+(${SEG}))?${NAME}`, "gu");
// Whole articles: "статтею 167", "статтями 166 і 167".
const ART_REF = new RegExp(String.raw`стат(?:тя|ті|тю|тею|тями|тях|тей)\s+(${SEG}(?:${SEP}${SEG})*)${NAME}`, "gu");
// Transitional provisions: "пунктом 44 підрозділу 4 розділу XX".
const XX_REF = new RegExp(String.raw`(?:(?:під)?пункт[а-яії]*\s+(${SEG})\s+)?підрозділ[а-яії]*\s+(${SEG})\s+розділу\s+[XХ]{2}${NAME}`, "gu");

const path = (s: string) => s.split(".").map(parseNo);
const show = (p: No[]) => p.map(showNo).join(".");
const same = (a: No, b: No) => a.n === b.n && a.s === b.s;
type Fault = "missing" | "repealed" | "wrongParent";

/** Mirror of `dcheck` in UaLaw/Tax/Core.lean. */
function dcheck(p: No[], parent?: No[], art?: No): Fault | null {
  if ((parent && !(parent.length <= p.length && parent.every((x, i) => same(x, p[i]!)))) || (art && !same(art, p[0]!))) return "wrongParent";
  const a = model.arts.find((x) => same(x.no, p[0]!));
  if (!a) return "missing";
  if (a.repealed) return "repealed";
  if (p.length === 1 || a.paths.includes(show(p))) return null;
  return a.gone.includes(show(p)) ? "repealed" : "missing";
}
/** Mirror of `xcheck`. */
function xcheck(sub: No, item?: No): Fault | null {
  const s = model.subs.find((x) => same(x.no, sub));
  if (!s) return "missing";
  if (!item || s.items.includes(showNo(item))) return null;
  return s.gone.includes(showNo(item)) ? "repealed" : "missing";
}

/** "14.1.3-14.1.5" → every path between, same depth; otherwise the listed ones. */
function expand(list: string): No[][] {
  const out: No[][] = [];
  const parts = list.split(/\s*,\s*|\s+і\s+|\s+та\s+/);
  for (const piece of parts) {
    const [x, y] = piece.split(/\s*[-–]\s*/);
    const px = path(x!), py = y ? path(y) : undefined;
    if (py && px.length === py.length && !px.at(-1)!.s && !py.at(-1)!.s && px.slice(0, -1).every((v, i) => same(v, py[i]!)))
      for (let k = px.at(-1)!.n; k <= py.at(-1)!.n; k++) out.push([...px.slice(0, -1), { n: k, s: 0 }]);
    else { out.push(px); if (py) out.push(py); }
  }
  return out;
}

type Ref = { rada: string; art: string; where: string; kind: "path" | "xx"; path?: No[]; parent?: No[]; artOf?: No; sub?: No; item?: No; quote: string; fault: Fault | null };
const refs: Ref[] = [];
const dates = adopted();
const taxDate = dates.get(TAX)!;
const FINAL = /^(Прикінцеві|Перехідні|Прикінцеві та перехідні|Перехідні та прикінцеві) положення\.?$/i;
let acts = 0, skippedOld = 0;
for (const spec of [...ACTS, ...laws()]) {
  if (spec.rada === TAX) continue;
  const src = readArchived(spec.rada) ?? readArchivedOld(spec.rada);
  if (!src) continue;
  // A text last edited before the Tax Code was adopted (2 Dec 2010) can't cite it.
  if (src.datred < taxDate) { skippedOld++; continue; }
  const { act, whereOf } = await loadAct(spec.id, spec.rada, spec.titled);
  acts++;
  for (const a of act.arts) {
    // Final provisions quote amendments to the Tax Code ("пункт 14.1 доповнити підпунктом …"): not references in force.
    if (a.excluded || FINAL.test(a.title)) continue;
    a.lines.forEach((raw, i) => {
      if (i === 0) return;
      const text = norm(raw).replace(/\{[^}]*\}/g, " ").replace(/"[^"]*"/g, " ");
      const where = whereOf.get(showNo(a.no))?.[i] ?? "";
      const base = { rada: spec.rada, art: showNo(a.no), where };
      for (const m of text.matchAll(PATH_REF)) {
        const parent = m[2] ? path(m[2]) : undefined, artOf = m[3] ? parseNo(m[3]) : undefined;
        for (const p of expand(m[1]!)) refs.push({ ...base, kind: "path", path: p, parent, artOf, quote: m[0].slice(0, 140), fault: dcheck(p, parent, artOf) });
      }
      for (const m of text.matchAll(ART_REF))
        for (const p of expand(m[1]!.replace(/\./g, "")).map((x) => [x[0]!]))
          refs.push({ ...base, kind: "path", path: p, quote: m[0].slice(0, 140), fault: dcheck(p) });
      for (const m of text.matchAll(XX_REF)) {
        const sub = parseNo(m[2]!), item = m[1] ? parseNo(m[1]) : undefined;
        refs.push({ ...base, kind: "xx", sub, item, quote: m[0].slice(0, 140), fault: xcheck(sub, item) });
      }
    });
  }
}

// Cabinet resolutions (build/sec/, tools/secfetch.ts): the same patterns. They have no articles; each paragraph counts.
let resolutions = 0;
const before = refs.length;
const cabinet = new Map(cards().map((c) => [c.nreg, c.organ]));
const rada = new Set([...ACTS.map((a) => a.rada), ...laws().map((l) => l.rada)]);
for (const file of secFiles()) {
  const nreg = file.slice(0, -5).replace(/_/g, "/");
  if (rada.has(nreg) || cabinet.get(nreg) !== "2") continue;
  resolutions++;
  for (const l of secLines(file)) {
    const text = norm(l.text).replace(/\{[^}]*\}/g, " ").replace(/"[^"]*"/g, " ");
    const base = { rada: nreg, art: "", where: l.anchor };
    for (const m of text.matchAll(PATH_REF)) {
      const parent = m[2] ? path(m[2]) : undefined, artOf = m[3] ? parseNo(m[3]) : undefined;
      for (const p of expand(m[1]!)) refs.push({ ...base, kind: "path", path: p, parent, artOf, quote: m[0].slice(0, 140), fault: dcheck(p, parent, artOf) });
    }
    for (const m of text.matchAll(ART_REF))
      for (const p of expand(m[1]!.replace(/\./g, "")).map((x) => [x[0]!]))
        refs.push({ ...base, kind: "path", path: p, quote: m[0].slice(0, 140), fault: dcheck(p) });
    for (const m of text.matchAll(XX_REF)) {
      const sub = parseNo(m[2]!), item = m[1] ? parseNo(m[1]) : undefined;
      refs.push({ ...base, kind: "xx", sub, item, quote: m[0].slice(0, 140), fault: xcheck(sub, item) });
    }
  }
}
const fromResolutions = refs.length - before;

// Lean: the same verdicts, proved against the Tax Code module's own data.
const leanNo = (x: No) => `⟨${x.n}, ${x.s}⟩`;
const leanPath = (p: No[]) => `[${p.map(leanNo).join(", ")}]`;
const leanD = (r: Ref) => `{ line := "${r.rada} ${r.where}", path := ${leanPath(r.path!)}${r.parent ? `, parent := some ${leanPath(r.parent)}` : ""}${r.artOf ? `, art := some ${leanNo(r.artOf)}` : ""} }`;
const leanX = (r: Ref) => `{ line := "${r.rada} ${r.where}", sub := ${leanNo(r.sub!)}${r.item ? `, item := some ${leanNo(r.item)}` : ""} }`;
const ok = refs.filter((r) => !r.fault), bad = refs.filter((r) => r.fault);
const CH = 400;
const okD = ok.filter((r) => r.kind === "path"), okX = ok.filter((r) => r.kind === "xx");
const chunks: string[] = [];
for (let c = 0; c * CH < okD.length; c++)
  chunks.push(`def ok_${c} : List DRef := [\n  ${okD.slice(c * CH, (c + 1) * CH).map(leanD).join(",\n  ")}\n]\ntheorem ok_${c}_resolve : dAllResolve PdK.code ok_${c} = true := by decide +kernel\n`);
const lean = `import UaLaw.Tax.PdK

set_option maxRecDepth 200000

/-! References from other acts into the Tax Code (2755-17): generated by tools/taxrefs.ts. -/
namespace UaLaw.Tax.FromActs
open UaLaw UaLaw.Tax

${chunks.join("\n")}
def broken : List (DRef × DFault) := [
  ${bad.filter((r) => r.kind === "path").map((r) => `(${leanD(r)}, .${r.fault})`).join(",\n  ")}
]
theorem broken_fail : dAllFail PdK.code broken = true := by decide +kernel

def xok : List XRef := [
  ${okX.map(leanX).join(",\n  ")}
]
theorem xok_resolve : xAllResolve PdK.xx xok = true := by decide +kernel
def xbroken : List (XRef × DFault) := [
  ${bad.filter((r) => r.kind === "xx").map((r) => `(${leanX(r)}, .${r.fault})`).join(",\n  ")}
]
theorem xbroken_fail : xAllFail PdK.xx xbroken = true := by decide +kernel

end UaLaw.Tax.FromActs
`;
writeFileSync(`${ROOT}UaLaw/Tax/FromActs.lean`, lean);
const fmt = (r: Ref) => (r.kind === "xx" ? `XX підрозділ ${showNo(r.sub!)}${r.item ? ` п. ${showNo(r.item)}` : ""}` : show(r.path!));
writeFileSync(`${ROOT}build/taxrefs.json`, JSON.stringify({ acts, skippedOld, resolutions, fromResolutions, refs: refs.length, broken: bad.map((r) => ({ rada: r.rada, art: r.art, where: r.where, target: fmt(r), fault: r.fault, quote: r.quote })) }, null, 1));
console.log(`${acts} acts edited since the Tax Code (${skippedOld} older skipped) and ${resolutions} Cabinet resolutions (${fromResolutions} references): ${refs.length} references into it, ${bad.length} broken`);
for (const r of bad) console.log(` ${r.fault} ${r.rada} ст.${r.art} #${r.where} → ${fmt(r)} | ${r.quote}`);
