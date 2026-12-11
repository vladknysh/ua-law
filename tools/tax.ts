// The Tax Code (2755-17): provisions are decimal paths ("14.1.54^1"). Collects every path, every repeal note,
// and every internal reference ("підпункт 14.1.212 пункту 14.1 статті 14"), then writes UaLaw/Tax/PdK.lean
// (structure + theorems) and build/tax.json (faults).
//   node tools/tax.ts
import { mkdirSync, writeFileSync } from "node:fs";
import { norm, parseNo, showNo, type No } from "./corpus.ts";
import { readArchived } from "./html.ts";

const NREG = "2755-17";
const ROOT = new URL("../", import.meta.url).pathname;
const SEG = String.raw`\d+(?:\^\d+)?`;
const PATH = String.raw`${SEG}(?:\.${SEG})+`;
const label = new RegExp(String.raw`^(${PATH})\.?\s`);
const head = /^Стаття (\d+(?:\^\d+)?)\.\s/;
// "{Підпункт 14.1.2 пункту 14.1 статті 14 виключено", "{Пункти 41.2, 41.3 статті 41 виключено", ranges "14.1.3-14.1.5".
const goneNote = new RegExp(String.raw`^\{(?:Під)?[Пп]ункт(?:и)?\s+((?:${PATH})(?:(?:\s*[-–,]\s*|\s+і\s+|\s+та\s+)${PATH})*)\s[^}]*?(?:виключено|втратив(?:ли)? чинність)`);
// A cited path with its optional "пункту X" and "статті Y", then what follows (to spot another act's name).
const ref = new RegExp(String.raw`(?:під)?пункт[а-яії]*\s+(${PATH})(?:\s+пункту\s+(${PATH}))?(?:\s+статті\s+(${SEG}))?(\s+[\p{L}"']+\s*[\p{L}"']*)?`, "gu");

const path = (s: string): No[] => s.split(".").map(parseNo);
const show = (p: No[]) => p.map(showNo).join(".");
const leanNo = (x: No) => `⟨${x.n}, ${x.s}⟩`;
const leanPath = (p: No[]) => `[${p.map(leanNo).join(", ")}]`;

type Art = { no: No; paths: Map<string, No[]>; gone: Map<string, No[]>; repealed: boolean };
type Ref = { where: string; path: No[]; parent?: No[]; art?: No; quote: string };

const src = readArchived(NREG);
if (!src) throw new Error("Tax Code not in the archive");
// Stop at Розділ XIX (final, then transitional provisions): their items use another numbering and talk about
// provisions entering into force, not provisions in force.
const end = src.lines.findIndex((l) => /^(Розділ|РОЗДІЛ) XIX\b/.test(l.text));
const lines = src.lines.slice(0, end > 0 ? end : undefined).map((l) => ({ ...l, text: norm(l.text) }));

const arts: Art[] = [];
const refs: Ref[] = [];
for (const l of lines) {
  const h = l.text.match(head);
  if (h) { arts.push({ no: parseNo(h[1]!), paths: new Map(), gone: new Map(), repealed: /^Стаття \S+\s*\{[^}]*(втратила чинність|виключено)/.test(l.text) }); continue; }
  const a = arts.at(-1);
  if (!a) continue;
  const g = l.text.match(goneNote);
  if (g) {
    for (const piece of g[1]!.split(/\s*,\s*|\s+і\s+|\s+та\s+/)) {
      const [x, y] = piece.split(/\s*[-–]\s*/);
      const px = path(x!), py = y ? path(y) : undefined;
      if (py && px.length === py.length && !px.at(-1)!.s && !py.at(-1)!.s)
        for (let k = px.at(-1)!.n; k <= py.at(-1)!.n; k++) { const p = [...px.slice(0, -1), { n: k, s: 0 }]; a.gone.set(show(p), p); }
      else a.gone.set(show(px), px);
    }
    continue;
  }
  if (l.text.startsWith("{")) continue;
  const m = l.text.match(label);
  if (m) { const p = path(m[1]!); a.paths.set(show(p), p); }
  // References: skip text in quotes (other acts' words) and editorial notes.
  const body = l.text.replace(/\{[^}]*\}/g, " ").replace(/"[^"]*"/g, " ");
  for (const r of body.matchAll(ref)) {
    const after = (r[4] ?? "").toLowerCase();
    // "… статті 5 Закону України …", "… Митного кодексу …": another act. "цього Кодексу" or nothing: this one.
    if (/закон|кодекс|постанов|указ|конвенц|регламент|положенн|порядк/.test(after) && !/цього\s+кодекс/.test(after)) continue;
    refs.push({ where: l.anchor, path: path(r[1]!), parent: r[2] ? path(r[2]) : undefined, art: r[3] ? parseNo(r[3]) : undefined, quote: r[0].slice(0, 120) });
  }
}

type Fault = "missing" | "repealed" | "wrongParent";
const key = (p: No[]) => show(p);
function check(r: Ref): Fault | null {
  const prefix = (a: No[], b: No[]) => a.length <= b.length && a.every((x, i) => x.n === b[i]!.n && x.s === b[i]!.s);
  if ((r.parent && !prefix(r.parent, r.path)) || (r.art && (r.path[0]!.n !== r.art.n || r.path[0]!.s !== r.art.s))) return "wrongParent";
  const a = arts.find((x) => x.no.n === r.path[0]!.n && x.no.s === r.path[0]!.s);
  if (!a) return "missing";
  if (a.repealed) return "repealed";
  if (r.path.length === 1 || a.paths.has(key(r.path))) return null;
  return a.gone.has(key(r.path)) ? "repealed" : "missing";
}

const ok: Ref[] = [], bad: (Ref & { fault: Fault })[] = [];
for (const r of refs) { const f = check(r); if (f) bad.push({ ...r, fault: f }); else ok.push(r); }

const leanRef = (r: Ref) => `{ line := "${r.where}", path := ${leanPath(r.path)}${r.parent ? `, parent := some ${leanPath(r.parent)}` : ""}${r.art ? `, art := some ${leanNo(r.art)}` : ""} }`;
const CH = 400;
const chunks: string[] = [];
for (let c = 0; c * CH < ok.length; c++)
  chunks.push(`def ok_${c} : List DRef := [\n  ${ok.slice(c * CH, (c + 1) * CH).map(leanRef).join(",\n  ")}\n]\ntheorem ok_${c}_resolve : dAllResolve code ok_${c} = true := by decide +kernel\n`);
const lean = `import UaLaw.Tax.Core

set_option maxRecDepth 200000

/-! Податковий кодекс України (zakon.rada.gov.ua/laws/show/${NREG}), edition ${src.datred}: generated by tools/tax.ts. -/
namespace UaLaw.Tax.PdK
open UaLaw UaLaw.Tax

def code : List DArt := [
${arts.map((a) => `  { no := ${leanNo(a.no)}, paths := [${[...a.paths.values()].map(leanPath).join(", ")}]${a.gone.size ? `, gone := [${[...a.gone.values()].map(leanPath).join(", ")}]` : ""}${a.repealed ? ", repealed := true" : ""} }`).join(",\n")}
]

${chunks.join("\n")}
def broken : List (DRef × DFault) := [
  ${bad.map((b) => `(${leanRef(b)}, .${b.fault})`).join(",\n  ")}
]
theorem broken_fail : dAllFail code broken = true := by decide +kernel

end UaLaw.Tax.PdK
`;
mkdirSync(`${ROOT}UaLaw/Tax`, { recursive: true });
writeFileSync(`${ROOT}UaLaw/Tax/PdK.lean`, lean);
writeFileSync(`${ROOT}build/tax.json`, JSON.stringify({ edition: src.datred, articles: arts.length, provisions: arts.reduce((s, a) => s + a.paths.size, 0), refs: refs.length,
  broken: bad.map((b) => ({ where: b.where, path: show(b.path), parent: b.parent && show(b.parent), art: b.art && showNo(b.art), fault: b.fault, quote: b.quote })) }, null, 1));
const c: Record<string, number> = {};
for (const b of bad) c[b.fault] = (c[b.fault] ?? 0) + 1;
console.log(`articles ${arts.length}, provisions ${arts.reduce((s, a) => s + a.paths.size, 0)}, refs ${refs.length}, broken ${bad.length}`, c);
for (const b of bad.slice(0, 30)) console.log(` ${b.fault} #${b.where} ${show(b.path)} | ${b.quote}`);
