// Generates the Lean modules and build/findings.json from the Rada's official texts.
//   node tools/gen.ts
// Writes UaLaw/Acts/<Id>.lean (structure), UaLaw/Refs/<Id>.lean (reference proofs), UaLaw.lean (root).
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { type Art, type No, norm, ord, sameNo, showNo } from "./corpus.ts";
import { type Found, scanArticle } from "./refs.ts";
import { ACTS, adopted, laws, type ActSpec } from "./acts.ts";
import { readArchived, readArchivedOld } from "./html.ts";
import { linksByAnchor, type RLink } from "./rlinks.ts";
import { loadAct, type Where } from "./rada.ts";

const ROOT = new URL("../", import.meta.url).pathname;

type Fault = "noArticle" | "articleRepealed" | "noPart" | "partRepealed" | "noPoint" | "pointRepealed";
/** A concrete target, as Lean sees it: one article, optionally one part and one point. */
type One = { art: No; part: No; point: No | null };
type Ref1 = Omit<Found, "tgt"> & { tgt: One; range?: "end" | "inside" };

/** Mirror of `UaLaw.check` in Core.lean. Lean re-checks every answer, so a mismatch fails the build. */
function check(arts: Art[], t: One): Fault | null {
  const a = arts.find((x) => sameNo(x.no, t.art));
  if (!a) return "noArticle";
  if (a.excluded) return "articleRepealed";
  const has = (pts: No[], x: No) => pts.some((p) => sameNo(p, x));
  const pointFault = (ps: Art["parts"], x: No): Fault => (ps.some((p) => has(p.gone.map((g) => g.no), x)) ? "pointRepealed" : "noPoint");
  // Older laws call numbered paragraphs "пункти": "пунктом 6 цієї статті" is paragraph "6.".
  if (!t.part.n) return t.point && !a.parts.some((p) => has(p.points, t.point!) || (sameNo(p.no, t.point!) && !p.excluded)) ? pointFault(a.parts, t.point) : null;
  const p = a.parts.find((x) => sameNo(x.no, t.part));
  if (!p) return "noPart";
  if (p.excluded) return "partRepealed";
  return t.point && !has(p.points, t.point) ? pointFault([p], t.point) : null;
}

// Only an article that is the final provisions, not one about them ("Прикінцеві положення нормативно-правового акта").
const FINAL = /^(Прикінцеві|Перехідні|Прикінцеві та перехідні|Перехідні та прикінцеві) положення\.?$/i;
const TAX_MODEL = ["2755-17", "1877-15"];

const key = ord;

/** When an act was restated as a whole ("{Кодекс в редакції Закону № 3404-IV від 08.02.2006}"), as yyyymmdd. A text
 * last edited before that cites the old numbering (the 2000 budget's "статті 90 Лісового кодексу"). */
const restatedCache = new Map<string, string>();
function restated(nreg: string): string {
  if (!restatedCache.has(nreg)) {
    const src = readArchived(nreg) ?? readArchivedOld(nreg);
    const m = src?.lines.slice(0, 40).map((l) => l.text.match(/^\{(?:Кодекс|Закон|Конституцію)\s+в редакції Закону № \S+ від (\d\d)\.(\d\d)\.(\d{4})/)).find(Boolean);
    restatedCache.set(nreg, m ? `${m[3]}${m[2]}${m[1]}` : "");
  }
  return restatedCache.get(nreg)!;
}

/**
 * Turn a reference with ranges into concrete targets. A range "258-258^5" covers every article that
 * exists between its ends; its two ends are checked as written (a repealed end is a fault, marked
 * `range: "end"`), the articles inside are not (a gap inside a range is normal drafting).
 */
function concrete(arts: Art[], f: Found): Ref1[] {
  const out: Ref1[] = [];
  const { art, part, point } = f.tgt;
  const artNos: { no: No; range?: "end" | "inside" }[] = art.to
    ? [{ no: art.from, range: "end" }, ...arts.filter((a) => !a.excluded && key(a.no) > key(art.from) && key(a.no) < key(art.to!)).map((a) => ({ no: a.no, range: "inside" as const })), { no: art.to, range: "end" }]
    : [{ no: art.from }];
  for (const { no, range } of artNos) {
    if (!point) { out.push({ ...f, tgt: { art: no, part, point: null }, range }); continue; }
    if (!point.to) { out.push({ ...f, tgt: { art: no, part, point: point.from }, range }); continue; }
    const a = arts.find((x) => sameNo(x.no, no));
    const pts = (a?.parts ?? []).filter((p) => !part.n || sameNo(p.no, part)).flatMap((p) => p.points);
    out.push({ ...f, tgt: { art: no, part, point: point.from }, range: "end" });
    for (const q of pts) if (key(q) > key(point.from) && key(q) < key(point.to)) out.push({ ...f, tgt: { art: no, part, point: q }, range: "inside" });
    out.push({ ...f, tgt: { art: no, part, point: point.to }, range: "end" });
  }
  return out;
}

/** The note that repealed what a reference points at, if any: "{Статтю 147 виключено на підставі Закону № 2275-VIII від 06.02.2018}". */
function repealNote(arts: Art[], t: One, fault: Fault): string | undefined {
  const a = arts.find((x) => sameNo(x.no, t.art));
  if (fault === "articleRepealed") return a?.lines.find((l) => l.includes("{"));
  const p = a?.parts.find((x) => sameNo(x.no, t.part));
  if (fault === "partRepealed") return p?.note;
  if (fault === "pointRepealed") return (p ? [p] : a?.parts ?? []).flatMap((q) => q.gone).find((g) => t.point && sameNo(g.no, t.point))?.note;
}

const leanNo = (x: No) => `⟨${x.n}, ${x.s}⟩`;
const leanTarget = (t: One) => `{ art := ${leanNo(t.art)}${t.part.n ? `, part := ${leanNo(t.part)}` : ""}${t.point ? `, point := some ${leanNo(t.point)}` : ""} }`;
const leanRef = (f: Ref1) => `{ src := ${leanNo(f.srcArt)}, line := ${f.line}, tgt := ${leanTarget(f.tgt)} }`;

function actModule(spec: ActSpec, arts: Art[]): string {
  const body = arts.map((a) => {
    const parts = a.parts.map((p) => {
      const fields = [`no := ${leanNo(p.no)}`];
      if (p.excluded) fields.push("excluded := true");
      if (p.points.length) fields.push(`points := [${p.points.map(leanNo).join(", ")}]`);
      if (p.gone.length) fields.push(`gone := [${p.gone.map((g) => leanNo(g.no)).join(", ")}]`);
      return `{ ${fields.join(", ")} }`;
    });
    return `  { no := ${leanNo(a.no)}${a.excluded ? ", excluded := true" : ""}, parts := [${parts.join(", ")}] }`;
  });
  return `import UaLaw.Core\n\nset_option maxRecDepth 100000\n\n/-! ${spec.title} (zakon.rada.gov.ua/laws/show/${spec.rada}): structure generated by tools/gen.ts. -/\nnamespace UaLaw.${spec.id}\n\ndef act : Act := [\n${body.join(",\n")}\n]\n\nend UaLaw.${spec.id}\n`;
}

const CHUNK = 300;
type Bucket = { ok: Ref1[]; bad: (Ref1 & { fault: Fault })[] };

function refsModule(spec: ActSpec, byTarget: Map<string, Bucket>): string {
  const imports = new Set([`UaLaw.Acts.${spec.id}`]);
  const out: string[] = [];
  for (const [tid, { ok, bad }] of byTarget) {
    imports.add(`UaLaw.Acts.${tid}`);
    for (let c = 0; c * CHUNK < ok.length; c++) {
      const xs = ok.slice(c * CHUNK, (c + 1) * CHUNK);
      out.push(`/-- References from ${spec.id} to ${tid} that resolve (chunk ${c}). -/\ndef ok_${tid}_${c} : List Ref := [\n  ${xs.map(leanRef).join(",\n  ")}\n]\n\ntheorem ok_${tid}_${c}_resolve : allResolve ${tid}.act ok_${tid}_${c} = true := by decide +kernel\n`);
    }
    if (bad.length)
      out.push(`/-- References from ${spec.id} to ${tid} that provably fail, each with its fault. -/\ndef broken_${tid} : List (Ref × Fault) := [\n  ${bad.map((b) => `(${leanRef(b)}, .${b.fault})`).join(",\n  ")}\n]\n\ntheorem broken_${tid}_fail : allFail ${tid}.act broken_${tid} = true := by decide +kernel\n`);
  }
  return `${[...imports].map((m) => `import ${m}`).join("\n")}\n\nset_option maxRecDepth 100000\n\n/-! Cross-references found in ${spec.title}. -/\nnamespace UaLaw.Refs.${spec.id}\nopen UaLaw\n\n${out.join("\n")}\nend UaLaw.Refs.${spec.id}\n`;
}

async function main() {
  const acts = new Map<string, { spec: ActSpec; arts: Art[]; whereOf: Map<string, Where[]>; source: string; edition?: string }>();
  // Codes always; laws only when the archive has them as HTML (54 old-format laws would need the flattened TXT).
  const decimal: string[] = [];
  // Coverage: every law in force in the register is either checked here, checked by tools/tax.ts
  // (decimal numbering), or listed with the reason it is not.
  const allLaws = laws();
  const skipped: { rada: string; reason: string }[] = allLaws.filter((l) => !readArchived(l.rada) && !readArchivedOld(l.rada)).map((l) => ({ rada: l.rada, reason: "no text in archive" }));
  const lawSpecs = allLaws.filter((l) => readArchived(l.rada) || readArchivedOld(l.rada));
  for (const spec of [...ACTS, ...lawSpecs]) {
    const { act, whereOf, source, edition } = await loadAct(spec.id, spec.rada, spec.titled);
    if (!act.arts.length) { skipped.push({ rada: spec.rada, reason: "empty text" }); continue; }
    // The Tax Code and some laws number provisions decimally ("пункт 14.1.54"): a different model, not yet built.
    // tools/tax.ts models the two acts whose references cite decimal paths; other decimal-numbered laws
    // (state programmes with sections "1.1.") stay here: their references cite articles of other acts.
    if (TAX_MODEL.includes(spec.rada)) { decimal.push(spec.rada); continue; }
    acts.set(spec.id, { spec, arts: act.arts, whereOf, source, edition });
  }
  const titles = new Map(lawSpecs.filter((l) => acts.has(l.id)).map((l) => [l.titleKey, l.id]));
  for (const d of ["UaLaw/Acts", "UaLaw/Refs", "build"]) mkdirSync(join(ROOT, d), { recursive: true });
  // Ground truth for act resolution: the Rada's own hyperlink on the same reference (tools/rlinks.ts). Only links
  // whose text carries a number count: "частиною другою" alone matches several references in one paragraph.
  const linkCache = new Map<string, Map<string, RLink[]>>();
  const linkEval = { linked: 0, agree: 0, disagree: [] as Record<string, string>[] };
  const evalLink = (spec: ActSpec, f: Found, rada: string, where: string | undefined) => {
    if (!where) return;
    if (!linkCache.has(spec.rada)) linkCache.set(spec.rada, linksByAnchor(spec.rada));
    const q = f.quote.toLowerCase().replace(/\^/g, "");
    const l = linkCache.get(spec.rada)!.get(where)?.find((x) => /\d/.test(x.text) && q.startsWith(x.text.toLowerCase()) && !/^[\d^]/.test(q.slice(x.text.length)));
    if (!l) return;
    linkEval.linked++;
    if (l.nreg.toLowerCase() === rada.toLowerCase()) linkEval.agree++;
    else linkEval.disagree.push({ from: spec.rada, where, quote: f.quote.slice(0, 120), ours: rada, rada: l.nreg });
  };
  const dates = adopted();
  let predecessor = 0, otherNreg = 0;
  const broken: Record<string, unknown>[] = [];
  const index: string[][] = [];
  const numbering: Record<string, unknown>[] = [];
  const stats: Record<string, unknown>[] = [];
  const roots = ["UaLaw.Core", "UaLaw.Rules.Brackets", "UaLaw.Rules.Leave", "UaLaw.Rules.AnnualLeave", "UaLaw.Tax.PdK", "UaLaw.Tax.AgroPolicy", "UaLaw.Tax.FromActs", "UaLaw.DeadLaws", "UaLaw.Rules.SickPay", "UaLaw.Rules.Maternity", "UaLaw.Rules.Probation", "UaLaw.Rules.Criminal"];
  const whereAt = (id: string, art: No, line: number) => acts.get(id)?.whereOf.get(showNo(art))?.[line - 1];
  for (const { spec, arts } of acts.values()) {
    writeFileSync(join(ROOT, `UaLaw/Acts/${spec.id}.lean`), actModule(spec, arts));
    roots.push(`UaLaw.Acts.${spec.id}`);
    const byTarget = new Map<string, Bucket>();
    let unscoped = 0, total = 0;
    const external = new Map<string, number>();
    arts.forEach((a, i) => {
      // A repeal stub next to a re-added article with the same number is normal ("Кодекс доповнено статтею 163").
      if (i && sameNo(arts[i - 1]!.no, a.no) && !arts[i - 1]!.excluded && !a.excluded)
        numbering.push({ act: spec.id, rada: spec.rada, art: showNo(a.no), part: "-", dup: ["article"], where: whereAt(spec.id, a.no, 1) });
    });
    for (const art of arts) {
      // Final and transitional provisions quote amendments to other acts ("пункт 1 … викласти в такій редакції"):
      // their numbers belong to the quoted act, so they are neither structure nor references of this one.
      if (art.excluded || FINAL.test(art.title)) continue;
      for (const p of art.parts) {
        const dup = [...new Set(p.lists.flatMap((at, k) => {
          const seen = p.points.slice(at, p.lists[k + 1]).map(showNo);
          return seen.filter((x, i) => seen.indexOf(x) !== i);
        }))];
        if (dup.length) numbering.push({ act: spec.id, rada: spec.rada, art: showNo(art.no), part: showNo(p.no), dup, where: p.lines[0] && whereAt(spec.id, art.no, p.lines[0]) });
      }
      const scan = scanArticle(art, spec.id, spec.self, titles, !/^L\d/.test(spec.id), true);
      unscoped += scan.unscoped;
      for (const [k, v] of scan.external) external.set(k, (external.get(k) ?? 0) + v);
      for (const f0 of scan.found) {
        const target = acts.get(f0.act);
        if (!target) continue;
        // Older texts give the cited act's register number in brackets: "статтями 64, 66, 69 Бюджетного кодексу
        // України ( 2542-14 )". A different number than the act we resolved means another act (here the 2001 code).
        if (f0.act !== spec.id) {
          const line = norm(art.lines[f0.line - 1] ?? "");
          const at = line.indexOf(f0.quote.slice(0, 40));
          const bracket = at >= 0 ? line.slice(at + f0.quote.length, at + f0.quote.length + 120).match(/^[^()]{0,90}?\(\s*(\d[^\s()]*)\s*\)/) : null;
          if (bracket && bracket[1]!.toLowerCase() !== target.spec.rada.toLowerCase()) { otherNreg++; continue; }
        }
        // A text last edited before the act it names was adopted meant that act's predecessor: the 2006
        // budget's "Митного кодексу" is the 2002 Customs Code. Not checkable here. (Adoption dates alone are
        // not enough: the 2004 Civil Procedure Code cites the 2012 Criminal Procedure Code via amendments.)
        // A law for one year ("Про Державний бюджет України на 2008 рік") is only amended during that year, so it
        // can't mean an act adopted later: the 2008 and 2010 budgets cite the 2001 Budget Code, not the 2010 one.
        evalLink(spec, f0, target.spec.rada, whereAt(spec.id, f0.srcArt, f0.line));
        const edition = acts.get(spec.id)!.edition;
        const year = spec.title.match(/на (\d{4}) рік/)?.[1];
        const tDate = [dates.get(target.spec.rada) ?? "", restated(target.spec.rada)].sort().at(-1)!;
        if ((edition && edition < tDate) || (year && `${year}1231` < tDate)) { predecessor++; continue; }
        for (const f of concrete(target.arts, f0)) {
          total++;
          const slot = byTarget.get(f.act) ?? { ok: [], bad: [] };
          byTarget.set(f.act, slot);
          const fault = check(target.arts, f.tgt);
          // A part inside "частинами шостою - дев'ятою" that was repealed is a gap in the range, not a dangling link.
          if (fault && f.partInside) continue;
          index.push([spec.rada, showNo(f.srcArt), whereAt(spec.id, f.srcArt, f.line) ?? "", target.spec.rada, showNo(f.tgt.art), f.tgt.part.n ? showNo(f.tgt.part) : "", f.tgt.point ? showNo(f.tgt.point) : ""]);
          if (!fault) { slot.ok.push(f); continue; }
          slot.bad.push({ ...f, fault });
          broken.push({
            from: spec.id, rada: spec.rada, art: showNo(f.srcArt), where: whereAt(spec.id, f.srcArt, f.line),
            target: `${f.act} ст. ${showNo(f.tgt.art)}${f.tgt.part.n ? ` ч. ${showNo(f.tgt.part)}` : ""}${f.tgt.point ? ` п. ${showNo(f.tgt.point)}` : ""}`,
            fault, range: f.range, repealedBy: repealNote(target.arts, f.tgt, fault), quote: f.quote,
          });
        }
      }
    }
    writeFileSync(join(ROOT, `UaLaw/Refs/${spec.id}.lean`), refsModule(spec, byTarget));
    roots.push(`UaLaw.Refs.${spec.id}`);
    const bad = [...byTarget.values()].reduce((s, x) => s + x.bad.length, 0);
    stats.push({ act: spec.id, articles: arts.length, repealed: arts.filter((a) => a.excluded).length, refs: total, broken: bad, unscoped, source: acts.get(spec.id)!.source, edition: acts.get(spec.id)!.edition, external: Object.fromEntries([...external].sort((a, b) => b[1] - a[1]).slice(0, 8)) });
  }
  writeFileSync(join(ROOT, "UaLaw.lean"), roots.map((r) => `import ${r}`).join("\n") + "\n");
  // Every reference as [from nreg, from art, anchor, to nreg, art, part, point]: the "who cites this" index.
  writeFileSync(join(ROOT, "build/refs.json"), JSON.stringify(index));
  const inForce = ACTS.length + allLaws.length;
  writeFileSync(join(ROOT, "build/coverage.json"), JSON.stringify({ inForce, checked: acts.size, decimal, skipped }, null, 1));
  writeFileSync(join(ROOT, "build/linkeval.json"), JSON.stringify(linkEval, null, 1));
  console.log(`act resolution vs the Rada's own links: ${linkEval.agree} of ${linkEval.linked} agree`);
  console.log(`references to an act adopted after the citing text (meant its predecessor, skipped): ${predecessor}`);
  console.log(`references whose bracketed register number names another act (skipped): ${otherNreg}`);
  console.log(`coverage: ${acts.size} + ${decimal.length} decimal (tools/tax.ts) of ${inForce} acts in force; not checked: ${skipped.length}`);
  writeFileSync(join(ROOT, "build/findings.json"), JSON.stringify({ stats, numbering, broken, decimal }, null, 1));
  console.table(stats.map(({ external: _e, ...s }) => s));
  console.log(`numbering faults: ${numbering.length}, broken refs: ${broken.length}, skipped (decimal numbering): ${decimal.length}`);
}

await main();
