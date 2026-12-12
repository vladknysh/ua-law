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
import { ACTS, actNo, adopted, deadTitles, laws, orgnums } from "./acts.ts";
import { readArchived, readArchivedOld } from "./html.ts";
import { loadAct } from "./rada.ts";
import { check, concrete, repealNote, restated, type Fault, type One, type Ref1 } from "./check.ts";
import { cards, plain, secLines } from "./secfetch.ts";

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

// Target acts: the same models gen.ts builds.
const targets = new Map<string, { rada: string; title: string; arts: Art[]; titleKey?: string }>();
const lawSpecs = laws().filter((l) => readArchived(l.rada) || readArchivedOld(l.rada));
for (const spec of [...ACTS, ...lawSpecs]) {
  if (TAX_MODEL.includes(spec.rada)) continue;
  const { act } = await loadAct(spec.id, spec.rada, spec.titled);
  if (act.arts.length) targets.set(spec.id, { rada: spec.rada, title: spec.title, arts: act.arts, titleKey: "titleKey" in spec ? (spec.titleKey as string) : undefined });
}
const titles = new Map(lawSpecs.filter((l) => targets.has(l.id)).map((l) => [l.titleKey, l.id]));
const dates = adopted();
const card = new Map(cards().map((c) => [c.nreg.replace(/\//g, "_"), c]));
const titleOf = new Map(new TextDecoder("windows-1251").decode(readFileSync(`${ROOT}build/all/doc.txt`)).split("\n").map((l) => l.split("\t")).map((f) => [f[0]!, f[2] ?? ""]));
// Adoption date of each document: the organs field "2:20030118:93" (issuer:date:number).
const adoption = new Map(readFileSync(`${ROOT}build/all/doc.txt`, "latin1").split("\n").map((l) => l.split("\t")).map((f) => [f[0]!, f[5]?.split(":")[1] ?? ""]));

type Hit = Ref1 & { doc: string; where: string; fault: Fault; basis: boolean };
const ok = new Map<string, Ref1[]>(), bad = new Map<string, Hit[]>();
const docs: string[] = [];
let linked = 0, agree = 0;
const disagree: Record<string, string>[] = [];
let total = 0, flat = 0, predecessor = 0, otherNreg = 0, withRefs = 0, namesake = 0, amending = 0;
const dead = deadTitles(), orgnum = orgnums();
const files = readdirSync(SEC).filter((f) => f.endsWith(".html")).sort();
for (const file of files) {
  const nregF = file.slice(0, -5);
  const c = card.get(nregF);
  // Cabinet acts only: the sample tools/graphdead.ts queued holds other issuers (court decisions, orders).
  if (!c || c.organ !== "2") continue;
  // An act that only amends another ("Про внесення змін до …", often "виклавши його в редакції, що додається") holds a
  // frozen copy of the text it changed; the live text is the amended act's own (audit 21: two copies of the Cabinet's
  // Rules of Procedure from 2009 and 2011).
  if (/^Про внесення (?:[^.]*\s)?змін/i.test(titleOf.get(c.dokid) ?? "")) { amending++; continue; }
  const lines = secLines(file);
  // The editors' links per paragraph anchor: <a href="/go/2232-12">статті 10 - 1</a>.
  const linksAt = new Map<string, { nreg: string; text: string }[]>();
  {
    const html = readFileSync(join(SEC, file), "utf8");
    let at = "";
    for (const m of html.slice(html.search(/<body/i)).matchAll(/<p\b[^>]*>([\s\S]*?)<\/p>/gi)) {
      at = m[1]!.match(/<a name="?(n\d+)"?/)?.[1] ?? at;
      for (const a of m[1]!.matchAll(/<a href="\/go\/([^"#]+)[^"]*"[^>]*>([\s\S]*?)<\/a>/gi))
        (linksAt.get(at) ?? linksAt.set(at, []).get(at)!).push({ nreg: decodeURIComponent(a[1]!), text: a[2]!.replace(/<[^>]+>/g, "") });
    }
  }
  const docNo: No = { n: docs.push(c.nreg) - 1, s: 0 };
  // One pseudo-article: a resolution has numbered points, not articles; only references naming an act count.
  const art: Art = { no: docNo, file, title: "", excluded: false, numbered: false, parts: [], lines: ["# Стаття 0", ...lines.map((l) => l.text)] };
  // Narrative, not rules: "Після прийняття Рішення Конституційного Суду … втратило чинність положення …" (audit 21).
  art.lines = art.lines.map((t, k) => (k && /втратил[аио]? чинність|Рішенн\S* Конституційного Суду|^Після прийняття/.test(t) ? "" : t));
  const scan = scanArticle(art, "__self__", [], titles, false, true);
  const adoptedOn = adoption.get(c.dokid) ?? "";
  let any = false;
  for (const f0 of scan.found) {
    const t = targets.get(f0.act);
    if (!t) continue;
    // Grade the act we picked against the editors' own link on the same words, when there is one.
    const anchor = lines[f0.line - 2]?.anchor ?? "";
    const link = (linksAt.get(anchor) ?? []).find((x) => /\d/.test(x.text) && plain(f0.quote).toLowerCase().replace(/\^/g, "").startsWith(plain(x.text).toLowerCase().replace(/\^/g, "").replace(/\s+/g, " ").trim()));
    if (link) { linked++; if (link.nreg.toLowerCase() === t.rada.toLowerCase()) agree++; else disagree.push({ doc: c.nreg, where: anchor, quote: f0.quote, ours: t.rada, rada: link.nreg }); }
    const line = norm(art.lines[f0.line - 1] ?? "");
    const at = line.indexOf(f0.quote.slice(0, 40));
    const bracket = at >= 0 ? line.slice(at + f0.quote.length, at + f0.quote.length + 120).match(/^[^()]{0,90}?\(\s*(\d[^\s()]*)\s*\)/) : null;
    if (bracket && bracket[1]!.toLowerCase() !== t.rada.toLowerCase()) { otherNreg++; continue; }
    // An explicit number after the name wins over the title ("… від 28 липня 2022 року № 2469-IX").
    const no = at >= 0 ? line.slice(at + f0.quote.length, at + f0.quote.length + 300).match(/^(?:(?!статт)[^;.]){0,200}?від\s+\d{1,2}(?:\.\d{2}\.\d{4}|\s+[а-яі']+\s+\d{4})\s*(?:року|р\.)?\s*№\s*([\dА-ЯІЇЄA-Z\/-]+[\dА-ЯІЇЄA-Z])/i) : null;
    if (no && orgnum.get(t.rada) && actNo(no[1]!) !== orgnum.get(t.rada)) { otherNreg++; continue; }
    const tDate = [dates.get(t.rada) ?? "", restated(t.rada)].sort().at(-1)!;
    // The paragraph's own date: the latest date in its notes ("{Пункт 5 із змінами, внесеними згідно з Постановою … від
    // 06.02.2006}"), else the resolution's adoption. A 2003 paragraph never touched since cites the 2002 Customs Code,
    // however recently other parts of the resolution changed.
    const para = [lines[f0.line - 2]?.text ?? "", lines[f0.line - 1]?.text.startsWith("{") ? lines[f0.line - 1]!.text : ""].join(" ");
    const noted = [...para.matchAll(/\{[^}]*\}/g)].flatMap((m) => [...m[0].matchAll(/від\s+(\d{2})\.(\d{2})\.(\d{4})/g)].map((d) => `${d[3]}${d[2]}${d[1]}`)).sort().at(-1);
    const paraDate = noted ?? adoptedOn;
    if (paraDate && paraDate < tDate) { predecessor++; continue; }
    for (const f of concrete(t.arts, f0)) {
      const fault = check(t.arts, f.tgt);
      if (fault && f.partInside) continue;
      total++; any = true;
      const where = lines[f.line - 2]?.anchor ?? "";
      if (!fault) { (ok.get(f.act) ?? ok.set(f.act, []).get(f.act)!).push(f); continue; }
      if (resolvesFlat(t.arts, f.tgt)) { flat++; total--; continue; }
      // A title a repealed law also carried most likely means that law (as in gen.ts): listed apart.
      // Only when the paragraph is older than the law in force: a 2017 paragraph citing "Про державну службу" can only
      // mean the 2015 law, not its 1993 namesake.
      if (t.titleKey && dead.has(t.titleKey) && paraDate < (dates.get(t.rada) ?? "")) { namesake++; total--; continue; }
      // The resolution's legal basis ("Відповідно до частини одинадцятої статті 44 Закону … Кабінет Міністрів України
      // постановляє"): a broken one is Lexifina's C1, a wrong enabling power.
      const basis = /^Відповідно до/.test(lines[f.line - 2]?.text ?? "") && /постановляє/.test(lines[f.line - 2]?.text ?? "");
      (bad.get(f.act) ?? bad.set(f.act, []).get(f.act)!).push({ ...f, doc: c.nreg, where, fault, basis });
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
  rada: targets.get(tid)!.rada, fault: h.fault, basis: h.basis, repealedBy: repealNote(targets.get(tid)!.arts, h.tgt, h.fault), quote: h.quote,
})));
writeFileSync(`${ROOT}build/secrefs.json`, JSON.stringify({ resolutions: docs.length, amending, linkEval: { linked, agree, disagree }, withRefs, refs: total, flat, predecessor, otherNreg, namesake, docs, broken }, null, 1));
console.log(`act resolution vs the editors' links: ${agree} of ${linked} agree`);
console.log(`${docs.length} resolutions (${amending} amending acts skipped), ${withRefs} cite a code or law by article: ${total} references, ${broken.length} broken; ${flat} ambiguous (lost superscript), ${predecessor} predecessor, ${otherNreg} bracketed or numbered other act, ${namesake} to a title a repealed law also carried`);
