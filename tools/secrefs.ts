// References from Cabinet of Ministers resolutions (secondary legislation) into the codes and laws in force:
// "відповідно до статті 12 Закону України "Про ..."", "пунктом 3 частини першої статті 40 Кодексу законів про працю".
// Texts come from build/sec/ (tools/secfetch.ts). Each reference is checked against the same act models as
// tools/gen.ts, and proved in Lean in UaLaw/Sec/<target>.lean. Results: build/secrefs.json.
//   node tools/secrefs.ts
// The portal's per-act HTML has no superscript markup, so "статті 15^1" arrives as "статті 151". A reference that
// fails as written but resolves when its last digits are read as a superscript is counted as ambiguous, not broken.
import { mkdirSync, readdirSync, readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { type Art, type No, norm, showNo } from "./corpus.ts";
import { scanArticle } from "./refs.ts";
import { ACTS, adopted, laws } from "./acts.ts";
import { htmlToLines, readArchived, readArchivedOld } from "./html.ts";
import { loadAct } from "./rada.ts";
import { check, concrete, repealNote, restated, type Fault, type One, type Ref1 } from "./check.ts";
import { cards } from "./secfetch.ts";

const ROOT = new URL("../", import.meta.url).pathname;
const SEC = `${ROOT}build/sec/`;
const TAX_MODEL = ["2755-17", "1877-15"];

/** Readings of a flattened number: "151" may be 15^1, "1201" 120^1 or 12^01 (only suffixes without a leading zero). */
function flatReadings(x: No): No[] {
  if (x.s) return [];
  const d = String(x.n);
  const out: No[] = [];
  for (let k = 1; k < d.length; k++) if (d[k] !== "0") out.push({ n: Number(d.slice(0, k)), s: Number(d.slice(k)) });
  return out;
}
function resolvesFlat(arts: Art[], t: One): boolean {
  const alts: One[] = [...flatReadings(t.art).map((a) => ({ ...t, art: a })), ...(t.point ? flatReadings(t.point).map((p) => ({ ...t, point: p })) : [])];
  return alts.some((a) => !check(arts, a));
}

/** The portal writes superscripts as "54 - 3" and ranges the same way. "A - B" with B > A is a range ("статтями 3 - 5"),
 * otherwise a superscript ("пунктом 1 - 1" is 1^1, "статті 13 - 2" is 13^2). Typographic quotes become plain ones. */
const plain = (t: string) => t.replace(/[“”«»„]/g, '"').replace(/(\d+) - (\d+)/g, (m, a: string, b: string) => (Number(b) > Number(a) ? `${a}-${b}` : `${a}^${b}`));

// Target acts: the same models gen.ts builds.
const targets = new Map<string, { rada: string; title: string; arts: Art[] }>();
const lawSpecs = laws().filter((l) => readArchived(l.rada) || readArchivedOld(l.rada));
for (const spec of [...ACTS, ...lawSpecs]) {
  if (TAX_MODEL.includes(spec.rada)) continue;
  const { act } = await loadAct(spec.id, spec.rada, spec.titled);
  if (act.arts.length) targets.set(spec.id, { rada: spec.rada, title: spec.title, arts: act.arts });
}
const titles = new Map(lawSpecs.filter((l) => targets.has(l.id)).map((l) => [l.titleKey, l.id]));
const dates = adopted();
const card = new Map(cards().map((c) => [c.nreg.replace(/\//g, "_"), c]));
const edition = new Map(readFileSync(`${ROOT}build/all/doc.txt`, "latin1").split("\n").map((l) => l.split("\t")).map((f) => [f[0]!, f[8]?.trim() ?? ""]));

type Hit = Ref1 & { doc: string; where: string; fault: Fault };
const ok = new Map<string, Ref1[]>(), bad = new Map<string, Hit[]>();
const docs: string[] = [];
let total = 0, flat = 0, predecessor = 0, otherNreg = 0, withRefs = 0;
const files = readdirSync(SEC).filter((f) => f.endsWith(".html")).sort();
for (const file of files) {
  const nregF = file.slice(0, -5);
  const c = card.get(nregF);
  if (!c) continue;
  const lines = htmlToLines(readFileSync(join(SEC, file), "utf8")).map((l) => ({ ...l, text: plain(l.text) }));
  const docNo: No = { n: docs.push(c.nreg) - 1, s: 0 };
  // One pseudo-article: a resolution has numbered points, not articles; only references naming an act count.
  const art: Art = { no: docNo, file, title: "", excluded: false, numbered: false, parts: [], lines: ["# Стаття 0", ...lines.map((l) => l.text)] };
  const scan = scanArticle(art, "__self__", [], titles, false, true);
  const ed = edition.get(c.dokid) ?? "";
  let any = false;
  for (const f0 of scan.found) {
    const t = targets.get(f0.act);
    if (!t) continue;
    const line = norm(art.lines[f0.line - 1] ?? "");
    const at = line.indexOf(f0.quote.slice(0, 40));
    const bracket = at >= 0 ? line.slice(at + f0.quote.length, at + f0.quote.length + 120).match(/^[^()]{0,90}?\(\s*(\d[^\s()]*)\s*\)/) : null;
    if (bracket && bracket[1]!.toLowerCase() !== t.rada.toLowerCase()) { otherNreg++; continue; }
    const tDate = [dates.get(t.rada) ?? "", restated(t.rada)].sort().at(-1)!;
    if (ed && ed < tDate) { predecessor++; continue; }
    for (const f of concrete(t.arts, f0)) {
      const fault = check(t.arts, f.tgt);
      if (fault && f.partInside) continue;
      total++; any = true;
      const where = lines[f.line - 2]?.anchor ?? "";
      if (!fault) { (ok.get(f.act) ?? ok.set(f.act, []).get(f.act)!).push(f); continue; }
      if (resolvesFlat(t.arts, f.tgt)) { flat++; total--; continue; }
      (bad.get(f.act) ?? bad.set(f.act, []).get(f.act)!).push({ ...f, doc: c.nreg, where, fault });
    }
  }
  if (any) withRefs++;
}

// Lean: per target act, the resolutions' references that resolve and those that provably fail.
// `src` is the resolution's index in build/secrefs.json `docs`; `line` its paragraph.
const leanNo = (x: No) => `⟨${x.n}, ${x.s}⟩`;
const leanTarget = (t: One) => `{ art := ${leanNo(t.art)}${t.part.n ? `, part := ${leanNo(t.part)}` : ""}${t.point ? `, point := some ${leanNo(t.point)}` : ""} }`;
const leanRef = (f: Ref1) => `{ src := ${leanNo(f.srcArt)}, line := ${f.line}, tgt := ${leanTarget(f.tgt)} }`;
mkdirSync(`${ROOT}UaLaw/Sec`, { recursive: true });
const modules: string[] = [];
const CH = 300;
for (const tid of new Set([...ok.keys(), ...bad.keys()])) {
  const xs = ok.get(tid) ?? [], ys = bad.get(tid) ?? [];
  const out: string[] = [];
  for (let k = 0; k * CH < xs.length; k++)
    out.push(`def ok_${k} : List Ref := [\n  ${xs.slice(k * CH, (k + 1) * CH).map(leanRef).join(",\n  ")}\n]\ntheorem ok_${k}_resolve : allResolve ${tid}.act ok_${k} = true := by decide +kernel\n`);
  if (ys.length) out.push(`def broken : List (Ref × Fault) := [\n  ${ys.map((b) => `(${leanRef(b)}, .${b.fault})`).join(",\n  ")}\n]\ntheorem broken_fail : allFail ${tid}.act broken = true := by decide +kernel\n`);
  writeFileSync(`${ROOT}UaLaw/Sec/${tid}.lean`, `import UaLaw.Acts.${tid}\n\nset_option maxRecDepth 100000\n\n/-! References from Cabinet resolutions into ${targets.get(tid)!.title}: generated by tools/secrefs.ts. -/\nnamespace UaLaw.Sec.${tid}\nopen UaLaw\n\n${out.join("\n")}\nend UaLaw.Sec.${tid}\n`);
  modules.push(`UaLaw.Sec.${tid}`);
}
writeFileSync(`${ROOT}UaLaw/Sec.lean`, modules.sort().map((m) => `import ${m}`).join("\n") + "\n");
const broken = [...bad.entries()].flatMap(([tid, hs]) => hs.map((h) => ({
  doc: h.doc, where: h.where, target: `${tid} ст. ${showNo(h.tgt.art)}${h.tgt.part.n ? ` ч. ${showNo(h.tgt.part)}` : ""}${h.tgt.point ? ` п. ${showNo(h.tgt.point)}` : ""}`,
  rada: targets.get(tid)!.rada, fault: h.fault, repealedBy: repealNote(targets.get(tid)!.arts, h.tgt, h.fault), quote: h.quote,
})));
writeFileSync(`${ROOT}build/secrefs.json`, JSON.stringify({ resolutions: docs.length, withRefs, refs: total, flat, predecessor, otherNreg, docs, broken }, null, 1));
console.log(`${docs.length} resolutions, ${withRefs} cite a code or law by article: ${total} references, ${broken.length} broken; ${flat} ambiguous (lost superscript), ${predecessor} predecessor, ${otherNreg} bracketed other act`);
