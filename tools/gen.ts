// Generates the Lean modules and build/findings.json from the Rada's official texts.
//   node tools/gen.ts
// Writes UaLaw/Acts/<Id>.lean (structure), UaLaw/Refs/<Id>.lean (reference proofs), UaLaw.lean (root).
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { type Art, type No, sameNo, showNo } from "./corpus.ts";
import { readings } from "./flat.ts";
import { type Found, type Target, scanArticle } from "./refs.ts";
import { ACTS, type ActSpec } from "./acts.ts";
import { fetchAct, parseRada } from "./rada.ts";

const ROOT = new URL("../", import.meta.url).pathname;

type Fault = "noArticle" | "articleRepealed" | "noPart" | "partRepealed" | "noPoint" | "pointRepealed";

/** Mirror of `UaLaw.check` in Core.lean. Lean re-checks every answer, so a mismatch fails the build. */
function check(arts: Art[], t: Target): Fault | null {
  const a = arts.find((x) => sameNo(x.no, t.art));
  if (!a) return "noArticle";
  if (a.excluded) return "articleRepealed";
  const has = (pts: No[], x: No) => pts.some((p) => sameNo(p, x));
  const pointFault = (ps: Art["parts"], x: No): Fault => (ps.some((p) => has(p.gone.map((g) => g.no), x)) ? "pointRepealed" : "noPoint");
  if (t.part === 0) return t.point && !a.parts.some((p) => has(p.points, t.point!)) ? pointFault(a.parts, t.point) : null;
  const p = a.parts.find((x) => sameNo(x.no, { n: t.part, s: 0 }));
  if (!p) return "noPart";
  if (p.excluded) return "partRepealed";
  return t.point && !has(p.points, t.point) ? pointFault([p], t.point) : null;
}

const key = (x: No) => x.n * 1000 + x.s;

/**
 * "437-439" is written like the suffixed number "442-1", and in the TXT both ends of a range are flattened:
 * "258-2585" is 258 to 258⁵, "3011-303" is 301¹ to 303. If the act has the suffixed article, keep it.
 * Otherwise read it as a range: pick end readings that both exist (start before end) and take every article
 * between them, so repealed or never-numbered gaps inside a range are not faults.
 * If no reading has both ends, keep the plain start..end so the fault is reported.
 */
function unrange(arts: Art[], f: Found): Found[] {
  const { art, point } = f.tgt;
  if (art.s && !arts.some((a) => sameNo(a.no, art))) {
    const ends = spanOf(arts.map((a) => a.no), String(art.n), String(art.s));
    if (ends) return arts.filter((a) => !a.excluded && key(a.no) >= key(ends[0]) && key(a.no) <= key(ends[1]))
      .map((a) => ({ ...f, inRange: true, tgt: { ...f.tgt, art: a.no } }));
  }
  if (point?.s) {
    const pts = arts.find((x) => sameNo(x.no, art))?.parts.flatMap((p) => (f.tgt.part && p.no.n !== f.tgt.part ? [] : p.points)) ?? [];
    if (!pts.some((p) => sameNo(p, point))) {
      const ends = spanOf(pts, String(point.n), String(point.s));
      if (ends) return pts.filter((p) => key(p) >= key(ends[0]) && key(p) <= key(ends[1]))
        .map((p) => ({ ...f, inRange: true, tgt: { ...f.tgt, point: p } }));
    }
  }
  return [f];
}

/** A flattened article number ("963" for 96³): when the plain number is not an article, take the reading that is. */
function decodeArt(arts: Art[], f: Found): Found {
  const { art } = f.tgt;
  if (arts.some((a) => sameNo(a.no, art))) return f;
  // "9610-1" is 96¹⁰⁻¹: the flattened part is before the hyphen.
  const cands = art.s ? (art.s < 100 ? readings(String(art.n)).filter((r) => r.s).map((r) => ({ n: r.n, s: r.s * 100 + art.s })) : []) : readings(String(art.n));
  const hit = cands.find((x) => arts.some((a) => sameNo(a.no, x)));
  return hit ? { ...f, tgt: { ...f.tgt, art: hit } } : f;
}

/**
 * Resolve one reference as written: first with the article number as it reads, then with each other
 * flattened reading ("статті 192" may be 19²), keeping the first reading under which everything resolves.
 */
function resolveRef(arts: Art[], f0: Found): { f: Found; decoded: boolean }[] {
  const run = (f: Found) => unrange(arts, f).map((x) => deflatten(arts, x));
  const first = run(decodeArt(arts, f0));
  if (first.every((r) => !check(arts, r.f.tgt))) return first;
  const { art } = f0.tgt;
  for (const alt of art.s ? [] : readings(String(art.n)).slice(1)) {
    if (!arts.some((a) => sameNo(a.no, alt))) continue;
    const res = run({ ...f0, tgt: { ...f0.tgt, art: alt } });
    if (res.every((r) => !check(arts, r.f.tgt))) return res.map((r) => ({ ...r, decoded: true }));
  }
  return first;
}

/** Readings of a range's two flattened ends that both exist among `have`, start before end. */
function spanOf(have: No[], a: string, b: string): [No, No] | undefined {
  for (const x of readings(a)) for (const y of readings(b))
    if (key(x) < key(y) && have.some((h) => sameNo(h, x)) && have.some((h) => sameNo(h, y))) return [x, y];
}

/**
 * The TXT flattens superscripts in references too: "статтею 3685" is 368⁵. If the plain reading fails,
 * take the first flattened reading of the article and point numbers that resolves.
 */
function deflatten(arts: Art[], f: Found): { f: Found; decoded: boolean } {
  if (!check(arts, f.tgt)) return { f, decoded: false };
  const alts = (x: No) => (x.s ? [x] : readings(String(x.n)));
  for (const art of alts(f.tgt.art))
    for (const point of f.tgt.point ? alts(f.tgt.point) : [null]) {
      const g = { ...f, tgt: { ...f.tgt, art, point } };
      if (!check(arts, g.tgt)) return { f: g, decoded: true };
    }
  return { f, decoded: false };
}

/** The note that repealed what a reference points at, if any: "{Статтю 147 виключено на підставі Закону № 2275-VIII від 06.02.2018}". */
function repealNote(arts: Art[], t: Target, fault: Fault): string | undefined {
  const a = arts.find((x) => sameNo(x.no, t.art));
  if (fault === "articleRepealed") return a?.lines.find((l) => l.startsWith("{"));
  const p = a?.parts.find((x) => sameNo(x.no, { n: t.part, s: 0 }));
  if (fault === "partRepealed") return p?.note;
  if (fault === "pointRepealed") return (p ? [p] : a?.parts ?? []).flatMap((q) => q.gone).find((g) => t.point && sameNo(g.no, t.point))?.note;
}

const leanNo = (x: No) => `⟨${x.n}, ${x.s}⟩`;
const leanTarget = (t: Target) => `{ art := ${leanNo(t.art)}, part := ${t.part}${t.point ? `, point := some ${leanNo(t.point)}` : ""} }`;
const leanRef = (f: Found) => `{ src := ${leanNo(f.srcArt)}, line := ${f.line}, tgt := ${leanTarget(f.tgt)} }`;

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
type Bucket = { ok: Found[]; bad: (Found & { fault: Fault })[] };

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
  const acts = new Map<string, { spec: ActSpec; arts: Art[]; lineOf: Map<string, number[]> }>();
  for (const spec of ACTS) {
    const { act, lineOf } = parseRada(spec.id, await fetchAct(spec.rada), spec.titled);
    acts.set(spec.id, { spec, arts: act.arts, lineOf });
  }
  for (const d of ["UaLaw/Acts", "UaLaw/Refs", "build"]) mkdirSync(join(ROOT, d), { recursive: true });
  const broken: Record<string, unknown>[] = [];
  const numbering: Record<string, unknown>[] = [];
  const stats: Record<string, unknown>[] = [];
  const roots = ["UaLaw.Core"];
  const txtLine = (id: string, art: No, line: number) => acts.get(id)?.lineOf.get(showNo(art))?.[line - 1];
  for (const { spec, arts } of acts.values()) {
    writeFileSync(join(ROOT, `UaLaw/Acts/${spec.id}.lean`), actModule(spec, arts));
    roots.push(`UaLaw.Acts.${spec.id}`);
    const byTarget = new Map<string, Bucket>();
    let unscoped = 0, total = 0, decoded = 0;
    const external = new Map<string, number>();
    for (const art of arts) {
      if (art.excluded) continue;
      for (const p of art.parts) {
        const dup = [...new Set(p.lists.flatMap((at, k) => {
          const seen = p.points.slice(at, p.lists[k + 1]).map(showNo);
          return seen.filter((x, i) => seen.indexOf(x) !== i);
        }))];
        if (dup.length) numbering.push({ act: spec.id, rada: spec.rada, art: showNo(art.no), part: showNo(p.no), dup, txtLine: p.lines[0] && txtLine(spec.id, art.no, p.lines[0]) });
      }
      const scan = scanArticle(art, spec.id, spec.self);
      unscoped += scan.unscoped;
      for (const [k, v] of scan.external) external.set(k, (external.get(k) ?? 0) + v);
      for (const f0 of scan.found) {
        const target = acts.get(f0.act);
        if (!target) continue;
        for (const { f, decoded: dec } of resolveRef(target.arts, f0)) {
          total++;
          if (dec) decoded++;
          const slot = byTarget.get(f.act) ?? { ok: [], bad: [] };
          byTarget.set(f.act, slot);
          const fault = check(target.arts, f.tgt);
          if (!fault) { slot.ok.push(f); continue; }
          slot.bad.push({ ...f, fault });
          broken.push({
            from: spec.id, rada: spec.rada, art: showNo(f.srcArt), txtLine: txtLine(spec.id, f.srcArt, f.line),
            target: `${f.act} ст. ${showNo(f.tgt.art)}${f.tgt.part ? ` ч. ${f.tgt.part}` : ""}${f.tgt.point ? ` п. ${showNo(f.tgt.point)}` : ""}`,
            fault, inRange: "inRange" in f, repealedBy: repealNote(target.arts, f.tgt, fault), quote: f.quote,
          });
        }
      }
    }
    writeFileSync(join(ROOT, `UaLaw/Refs/${spec.id}.lean`), refsModule(spec, byTarget));
    roots.push(`UaLaw.Refs.${spec.id}`);
    const bad = [...byTarget.values()].reduce((s, x) => s + x.bad.length, 0);
    stats.push({ act: spec.id, articles: arts.length, repealed: arts.filter((a) => a.excluded).length, refs: total, broken: bad, decoded, unscoped, external: Object.fromEntries([...external].sort((a, b) => b[1] - a[1]).slice(0, 8)) });
  }
  writeFileSync(join(ROOT, "UaLaw.lean"), roots.map((r) => `import ${r}`).join("\n") + "\n");
  writeFileSync(join(ROOT, "build/findings.json"), JSON.stringify({ stats, numbering, broken }, null, 1));
  console.table(stats.map(({ external: _e, ...s }) => s));
  console.log(`numbering faults: ${numbering.length}, broken refs: ${broken.length}`);
}

await main();
