// References to chapters and sections: "главою 39 цього Кодексу", "розділу IV Цивільного кодексу України",
// "розділом III цього Закону". Checked against the chapter and section headings of the act named ("Глава 39",
// "Розділ IV", and repeal stubs "{Главу 74 виключено …}"). An act whose numbering of a kind repeats (the Criminal
// Code numbers the sections of each of its two parts from I) is not checked for that kind. Codes and laws in force.
// Writes build/chapters.json and UaLaw/Chapters.lean.
//   node tools/chapters.ts
import { writeFileSync } from "node:fs";
import { ACTS, laws, titleKey } from "./acts.ts";
import { readArchived, readArchivedOld, type Line } from "./html.ts";
import { norm } from "./corpus.ts";

type Kind = "глава" | "розділ";
type Head = { kind: Kind; no: string; repealed: boolean; where: string };
type Struct = { rada: string; title: string; heads: Head[]; dup: Set<Kind> };

const ROMAN = "[IVXLCІХ]+";
const NUM = String.raw`(?:${ROMAN}|\d+)(?:\^\d+)?`;
// "Глава 74", "ГЛАВА 74", "Розділ IV", "РОЗДІЛ IV.", "Розділ 2^1": a heading line.
const HEAD = new RegExp(String.raw`^(Глава|ГЛАВА|Розділ|РОЗДІЛ)\s+(${NUM})(?:[.\s]|$)`);
// "{Главу 74 виключено …}", "{Розділ IV виключено …}", "{Розділ XIII втратив чинність …}".
const LAWSEC = new RegExp(String.raw`^()(${ROMAN})\.\s+[А-ЯІЇЄҐ]`);
const STUB = new RegExp(String.raw`^\{\s*(Главу|Глава|Розділ)\s+(${NUM})\s+(?:виключено|втратил[аи]? чинність|втратив чинність)`);
const FINAL = /^(?:(?:Розділ|РОЗДІЛ)\s+\S+\s+|[IVXLC]+\.\s+)?(?:ПРИКІНЦЕВІ|ПЕРЕХІДНІ|Прикінцеві|Перехідні)\s/;
/** Latin and Cyrillic look-alikes in Roman numerals ("ХІ" typed in Cyrillic). */
const toInt = (r: string) => {
  if (/^\d/.test(r)) return parseInt(r);
  const v: Record<string, number> = { I: 1, V: 5, X: 10, L: 50, C: 100 };
  let n = 0;
  for (let i = 0; i < r.length; i++) { const a = v[r[i]!] ?? 0, b = v[r[i + 1]!] ?? 0; n += a < b ? -a : a; }
  return n;
};
const roman = (s: string) => s.replace(/І/g, "I").replace(/Х/g, "X");

function structure(lines: Line[]): { heads: Head[]; dup: Set<Kind> } {
  const heads: Head[] = [];
  let inFinal = false;
  for (const l of lines) {
    const t = norm(l.text);
    // Laws number their sections "I. …" ("I. Внести зміни …", "II. Прикінцеві положення").
    const h = t.match(HEAD) ?? t.match(LAWSEC), s = t.match(STUB);
    if (inFinal) {
      const last = heads.filter((x) => x.kind === "розділ").at(-1);
      if (!(h && !/^г/i.test(h[1]!) && last && toInt(roman(h[2]!)) === toInt(last.no) + 1)) continue;
    }
    if (h) heads.push({ kind: /^г/i.test(h[1]!) ? "глава" : "розділ", no: roman(h[2]!), repealed: /^\{?[^}]*виключено|втратил/.test(t.slice(h[0].length, h[0].length + 60)) && t.includes("{"), where: l.anchor });
    else if (s) heads.push({ kind: /^г/i.test(s[1]!) ? "глава" : "розділ", no: roman(s[2]!), repealed: true, where: l.anchor });
    // After a final or transitional provisions heading, quoted amendments to other acts carry their own headings:
    // only a section numbered next in line ("Розділ VIII ПЕРЕХІДНІ …", then "Розділ IX ПРИКІНЦЕВІ …") still counts.
    if (FINAL.test(t) && heads.length) {
      inFinal = true;
      continue;
    }
  }
  const dup = new Set<Kind>();
  for (const k of ["глава", "розділ"] as Kind[]) {
    const nos = heads.filter((h) => h.kind === k && !h.repealed).map((h) => h.no);
    if (new Set(nos).size !== nos.length) dup.add(k);
  }
  return { heads, dup };
}

const specs = [...ACTS, ...laws()];
const structs = new Map<string, Struct>();
const sources = new Map<string, Line[]>();
for (const spec of specs) {
  const src = readArchived(spec.rada) ?? readArchivedOld(spec.rada);
  if (!src) continue;
  sources.set(spec.id, src.lines);
  structs.set(spec.id, { rada: spec.rada, title: spec.title, ...structure(src.lines) });
}
// Codes named in the genitive or instrumental ("Цивільного кодексу України", "Цивільним кодексом").
const byTitle = new Map(laws().map((l) => [l.titleKey, l.id]));
const codeName = ACTS.filter((a) => a.id !== "Konstytutsiia").map((a) => ({ id: a.id, re: new RegExp("^" + a.names[0]!.map((w) => w.slice(0, Math.max(4, w.length - 3)) + "\\S*").join("\\s+"), "i") }));

type Ref = { from: string; rada: string; where: string; kind: Kind; no: string; to: string; toRada: string; fault: "missing" | "repealed" | null; quote: string };
const refs: Ref[] = [];
let skippedDup = 0, external = 0;
const REF = new RegExp(String.raw`(глав[аиуіою]\S*|розділ[аіуом]?\S*)\s+(${NUM}(?:\s*(?:,|і|та|-|–)\s*${NUM})*)\s+(\S+\s+\S+(?:\s+\S+){0,3})`, "gi");
for (const spec of specs) {
  const lines = sources.get(spec.id);
  if (!lines) continue;
  let inFinal = false;
  for (const l of lines) {
    const raw = norm(l.text);
    if (FINAL.test(raw)) inFinal = true; // final provisions amend other acts: their chapter numbers are not this act's
    // Lines of a quoted amendment open or close with a quote mark.
    if (inFinal || raw.startsWith("{") || HEAD.test(raw) || /^["«“]|["»”][.;,]?$/.test(raw)) continue;
    // Long quotes are amendment text in another act's words; short ones are titles ("Про відпустки") and stay.
    const t = raw.replace(/\{[^}]*\}/g, " ").replace(/"[^"]*"/g, (m) => (m.length > 160 ? " " : m));
    for (const m of t.matchAll(REF)) {
      const kind: Kind = /^г/i.test(m[1]!) ? "глава" : "розділ";
      const after = m[3]!;
      let to: string | undefined;
      if (/^(цього|цим|цієї)\s+(Кодексу|Закону|Конституції|Кодекс|Закон)/i.test(after)) to = spec.id;
      else for (const c of codeName) if (c.re.test(after)) { to = c.id; break; }
      const q = after.match(/^Закон\S*\s+України\s+"([^"]+)/) ?? t.slice((m.index ?? 0) + m[0].length - after.length).match(/^Закон\S*\s+України\s+"([^"]+)"/);
      if (!to && q) to = byTitle.get(titleKey(q[1]!));
      if (!to) { external++; continue; }
      // "розділу I Особливої частини" and other qualifiers: only plain references count.
      if (/^(Загальної|Особливої)/.test(after)) continue;
      const st = structs.get(to)!;
      if (!st) continue;
      if (st.dup.has(kind)) { skippedDup++; continue; }
      const nos = m[2]!.split(/\s*(?:,|і|та)\s*/).flatMap((x) => {
        const [a, b] = x.split(/\s*[-–]\s*/);
        return b ? [a!, b] : [a!]; // a range: both ends are checked, the inside is not
      });
      for (const no0 of nos) {
        const no = roman(no0.trim());
        const hs = st.heads.filter((h) => h.kind === kind && h.no === no);
        const fault = hs.some((h) => !h.repealed) ? null : hs.length ? "repealed" : "missing";
        refs.push({ from: spec.id, rada: spec.rada, where: l.anchor, kind, no, to, toRada: st.rada, fault, quote: m[0].slice(0, 120) });
      }
    }
  }
}
const bad = refs.filter((r) => r.fault);

// Lean: each act's chapter/section numbers in force and repealed, and every verdict.
const lean = (x: string) => `"${x.replace(/"/g, '\\"')}"`;
const used = [...new Set(refs.map((r) => r.to))];
const body = used.map((id) => {
  const st = structs.get(id)!;
  const live = (k: Kind) => [...new Set(st.heads.filter((h) => h.kind === k && !h.repealed).map((h) => h.no))];
  const gone = (k: Kind) => [...new Set(st.heads.filter((h) => h.kind === k && h.repealed).map((h) => h.no))].filter((n) => !live(k).includes(n));
  const rs = refs.filter((r) => r.to === id);
  const okC = [...new Set(rs.filter((r) => !r.fault && r.kind === "глава").map((r) => r.no))], okR = [...new Set(rs.filter((r) => !r.fault && r.kind === "розділ").map((r) => r.no))];
  const badC = [...new Set(rs.filter((r) => r.fault && r.kind === "глава").map((r) => r.no))], badR = [...new Set(rs.filter((r) => r.fault && r.kind === "розділ").map((r) => r.no))];
  const n = id.replace(/[^A-Za-z0-9]/g, "_");
  return [
    `/-- ${st.title} (${st.rada}). -/`,
    `def ${n} : Struct := { chapters := [${live("глава").map(lean).join(", ")}], chaptersGone := [${gone("глава").map(lean).join(", ")}], sections := [${live("розділ").map(lean).join(", ")}], sectionsGone := [${gone("розділ").map(lean).join(", ")}] }`,
    okC.length || okR.length ? `theorem ${n}_ok : [${okC.map(lean).join(", ")}].all ${n}.chapters.contains ∧ [${okR.map(lean).join(", ")}].all ${n}.sections.contains := by decide +kernel` : "",
    badC.length || badR.length ? `theorem ${n}_broken : [${badC.map(lean).join(", ")}].all (fun x => !${n}.chapters.contains x) ∧ [${badR.map(lean).join(", ")}].all (fun x => !${n}.sections.contains x) := by decide +kernel` : "",
  ].filter(Boolean).join("\n");
});
writeFileSync(new URL("../UaLaw/Chapters.lean", import.meta.url), `/-! References to chapters (глави) and sections (розділи): generated by tools/chapters.ts. -/
namespace UaLaw.Chapters

set_option maxRecDepth 100000

structure Struct where
  chapters : List String
  chaptersGone : List String
  sections : List String
  sectionsGone : List String

${body.join("\n\n")}

end UaLaw.Chapters
`);
writeFileSync(new URL("../build/chapters.json", import.meta.url), JSON.stringify({ refs: refs.length, skippedDup, external, broken: bad }, null, 1));
console.log(`${refs.length} references to chapters and sections checked (${skippedDup} skipped: numbering repeats, ${external} to other acts); ${bad.length} broken`);
for (const r of bad) console.log(`  ${r.fault} ${r.rada} #${r.where} → ${r.toRada} ${r.kind} ${r.no} | ${r.quote}`);
