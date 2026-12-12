// Lexifina C2 (reserved-law breach) and C4 (delegated legislation outside its delegation) for Cabinet resolutions.
// Constitution art. 92 reserves to laws, among others, offences and the liability for them (part 1 point 22) and
// taxes and fees (part 2 point 1). This finds resolution paragraphs that themselves set such a rule (a fine or other
// sanction with its amount, a fee or mandatory payment with its amount, an offence, a ban on a constitutional freedom),
// then reads the law the paragraph or the resolution's preamble cites: a law that hands exactly this to the Cabinet
// ("розмір … визначається Кабінетом Міністрів") or that sets the rule itself makes the hit lawful.
// Texts: build/sec/*.html (tools/secfetch.ts); laws: the Rada archive in build/ogd. Results: build/reserved.json.
// Hand verdicts on the open candidates live in tools/reserved-review.json; the kept ones are UaLaw/Cases/Reserved.lean.
//   node tools/reserved.ts            write build/reserved.json and check the Lean rows' quotes
//   node tools/reserved.ts --open     also print every open candidate (for review)
import { existsSync, readFileSync, writeFileSync } from "node:fs";
import { type Art, type No, norm, sameNo, showNo } from "./corpus.ts";
import { scanArticle } from "./refs.ts";
import { ACTS, type ActSpec, laws, titleKey } from "./acts.ts";
import { readArchived, readArchivedOld } from "./html.ts";
import { loadAct } from "./rada.ts";
import { cards, secFiles, secLines } from "./secfetch.ts";

const ROOT = new URL("../", import.meta.url).pathname;

/** What a paragraph sets that art. 92 reserves to laws. */
type Kind = "sanction" | "payment" | "offence" | "right";

// A trigger must set the rule, not mention it: sanctions and payments need an amount next to them.
const AMOUNT = String.raw`[^.;]{0,60}?\d`;
const TRIGGERS: Record<Kind, RegExp> = {
  sanction: new RegExp(String.raw`(?<![а-яіїє])(штраф\S*|пен[яії])\s[^.;]{0,120}?(\d|подвійному|потрійному|відсотк)|(накладає|стягує|застосову)ться\s+(\S+\s+){0,2}штраф|тягн\S*\s+за\s+собою\s+(застосування|накладення|позбавлення|анулювання|зупинення|стягнення)|^(\d+\.\s*)?За\s[^.]{0,200}?притяга\S*ться\s+до\s+(\S+\s+)?відповідальності`, "i"),
  payment: new RegExp(String.raw`(справляє|сплачує|вноси|стягує)ться\s+(\S+\s+){0,2}(?<![а-яіїє])(плат[аи]|збір|внес\S*|мит[оа])|(?<![а-яіїє])(розмір\S*\s+)?(плат[аиу]|збір|збору|внеск\S*)\s+(\S+\s+){0,8}?(становить|складає|встановлюється|визначається)${AMOUNT}|(затвердити|установити|встановити)\s[^.;]{0,120}?(розмір\S*|тариф\S*|ставк\S*)\s+(\S+\s+){0,2}(плати|збору|зборів|внеск\S*|мита)`, "i"),
  offence: /(вважа|визна)\S*ться\s+(адміністративним\s+)?правопорушенням|є\s+(адміністративним\s+)?правопорушенням/i,
  right: /забороняється\s+(виїзд|в'їзд|перетин|пересуван|проведення\s+(\S+\s+)?(зібран|мітинг|демонстрац))|обмежу\S*\s+(\S+\s+)?(право|свобод)\S*\s+(на\s+)?(пересування|зібран|вільн|виїзд)/i,
};

/** The paragraph itself sends the rule to a law: the resolution only applies it. */
const DEFERS = /(відповідно\s+до|згідно\s+з|згідно\s+із|передбачен\S*|визначен\S*|встановлен\S*|установлен\S*|у\s+порядку,?\s+\S+)\s+(\S+\s+){0,4}(закон|кодекс|законодавств)/i;
/** A sanction agreed between parties (a model contract, a tender), not public liability. */
const CONTRACT = /договор|договір|контракт|угод[аиі]|сторон[аи]\s|постачальник|виконав(ець|цю)|орендар/i;
/** What a delegating provision must mention, next to the Cabinet, for each kind. */
const SUBJECT: Record<Kind, RegExp> = {
  sanction: /штраф|санкці|пен[яі]|відповідальн/i,
  payment: /розмір|плат|збір|збор|тариф|вартіст|внеск|цін/i,
  offence: /порушен|відповідальн/i,
  right: /обмежен|заборон|порядок|режим/i,
};
const CABINET = /Кабінет\S*\s+Міністрів/;

type Target = { spec: ActSpec; arts: Art[]; where: Map<string, string[]> };
const lawSpecs = laws();
const specs = new Map<string, ActSpec>([...ACTS, ...lawSpecs].map((s) => [s.id, s]));
const titles = new Map(lawSpecs.map((l) => [l.titleKey, l.id]));
const loaded = new Map<string, Target | null>();
/** An act model from the archive on disk only (loadAct would fall back to the network). */
async function target(id: string): Promise<Target | null> {
  if (!loaded.has(id)) {
    const spec = specs.get(id);
    if (!spec || !(readArchived(spec.rada) || readArchivedOld(spec.rada))) loaded.set(id, null);
    else {
      const { act, whereOf } = await loadAct(spec.id, spec.rada, spec.titled);
      loaded.set(id, { spec, arts: act.arts, where: whereOf });
    }
  }
  return loaded.get(id)!;
}

/** Acts named by title or code name in a text ("Закону України "Про автомобільний транспорт"", "Бюджетного кодексу"). */
function actsNamed(text: string): string[] {
  const low = norm(text).toLowerCase();
  const out = new Set<string>();
  for (const m of norm(text).matchAll(/Закон\S*\s+України\s+"([^"]+)"/g)) { const id = titles.get(titleKey(m[1]!)); if (id) out.add(id); }
  for (const a of ACTS) if (a.names.some((n) => low.includes(n.join(" ")))) out.add(a.id);
  return [...out];
}

type Para = { text: string; anchor: string };
type Basis = { act: string; rada: string; where: string; anchor: string; verdict: "delegates" | "sets" | "silent"; line?: string };

/** The cited provision's paragraphs, with the head of its list ("Кабінет Міністрів України: … 28) затверджує …"). */
function provision(t: Target, art: No, part: No, point: No | null): { head?: Para; lines: Para[] } {
  const a = t.arts.find((x) => sameNo(x.no, art) && !x.excluded);
  if (!a) return { lines: [] };
  const where = t.where.get(showNo(a.no)) ?? [];
  const all = a.lines.map((text, i) => ({ text, anchor: where[i] ?? "" }));
  let lines = all.slice(1);
  // A part's `lines` skip its points: take everything from its first line (1-based) to the next part's.
  const k = part.n ? a.parts.findIndex((x) => sameNo(x.no, part)) : -1;
  if (k >= 0 && a.parts[k]!.lines.length) lines = all.slice(a.parts[k]!.lines[0]! - 1, a.parts.slice(k + 1).find((x) => x.lines.length)?.lines[0]! - 1 || undefined);
  if (!point) return { lines };
  const label = `${point.n}${point.s ? `^${point.s}` : ""}`;
  const from = lines.findIndex((l) => new RegExp(`^${label.replace("^", "\\^")}(\\)|\\.)\\s`).test(l.text));
  if (from < 0) return { lines };
  const to = lines.findIndex((l, j) => j > from && /^\d+(\^\d+)?(\)|\.)\s/.test(l.text));
  return { head: lines[0], lines: lines.slice(from, to < 0 ? undefined : to) };
}

/** Does this provision hand the kind's subject to the Cabinet, or set it itself? */
function judge(kind: Kind, { head, lines }: { head?: Para; lines: Para[] }): { verdict: Basis["verdict"]; line?: Para } {
  const del = lines.find((l) => (CABINET.test(l.text) || (head && CABINET.test(head.text))) && SUBJECT[kind].test(l.text));
  if (del) return { verdict: "delegates", line: del };
  const sets = kind === "sanction" ? lines.find((l) => /штраф\S*\s+(у|в)\s+розмірі|тягне за собою/.test(l.text)) : kind === "payment" ? lines.find((l) => /(плат|збір|збору)\S*\s[^.]{0,80}(становить|розмірі)\s[^.]{0,40}\d/.test(l.text)) : undefined;
  if (sets) return { verdict: "sets", line: sets };
  return { verdict: "silent" };
}

type Candidate = {
  doc: string; anchor: string; kind: Kind; quote: string;
  preamble: string;
  /** Why the hit is or is not a finding. */
  verdict: "delegated" | "law-sets" | "defers" | "contract" | "tax-code" | "open-no-basis" | "open-basis-silent";
  basis: Basis[];
  review?: { verdict: "kept" | "rejected"; why: string };
};

const card = new Map(cards().map((c) => [c.nreg.replace(/\//g, "_"), c]));
const docTitle = new Map(new TextDecoder("windows-1251").decode(readFileSync(`${ROOT}build/all/doc.txt`)).split("\n").map((l) => l.split("\t")).map((f) => [f[0]!, f[2] ?? ""]));
const REVIEW = `${ROOT}tools/reserved-review.json`;
const review: Record<string, { verdict: "kept" | "rejected"; why: string }> = existsSync(REVIEW) ? JSON.parse(readFileSync(REVIEW, "utf8")) : {};

const out: Candidate[] = [];
let scanned = 0, amending = 0;
for (const file of secFiles()) {
  const c = card.get(file.slice(0, -5));
  if (!c || c.organ !== "2") continue;
  // Acts that only amend another hold frozen copies of the amended text (as in tools/secrefs.ts).
  if (/^Про внесення змін/i.test(docTitle.get(c.dokid) ?? "")) { amending++; continue; }
  scanned++;
  const lines = secLines(file);
  const pre = lines.findIndex((l) => /постановляє/.test(l.text));
  // The preamble: "Відповідно до статті 5 Закону … Кабінет Міністрів України постановляє", sometimes over two paragraphs.
  const preamble = pre >= 0 ? lines.slice(Math.max(0, pre - 2), pre + 1).map((l) => l.text.replace(/\{[^}]*\}?/g, " ")).join(" ").replace(/^.*?(?=Відповідно|На виконання|З метою|Згідно|Кабінет Міністрів України постановляє)/, "").replace(/\s+/g, " ").trim() : "";
  for (const [i, l] of lines.entries()) {
    // Quoted amendment text ("пункт 5 викласти в такій редакції: "…"") and editorial notes are other acts' words.
    // Amendment instructions ("У пункті 1 Порядку … слова … замінити словами …") quote the amended act too.
    if (i <= pre || /^["{]/.test(l.text) || /(замінити\s+словами|викласти\s+в\s+такій\s+редакції|доповнити\s+(абзацом|пунктом|словами)|виключити\.?$)/.test(l.text)) continue;
    const kind = (Object.keys(TRIGGERS) as Kind[]).find((k) => TRIGGERS[k].test(l.text));
    if (!kind) continue;
    // Pay, worked examples and benefit amounts are what the state pays, not what it charges; "навчальний збір" is a
    // training camp. Only the matched words count: "0,17 розміру мінімальної заробітної плати" is still a fee.
    const m = l.text.match(TRIGGERS[kind])!;
    const hit = l.text.slice(Math.max(0, m.index! - 25), m.index! + m[0].length);
    if (/заробітн|(?<![а-яіїє])оплат|грошового\s+забезпечення|навчальн\S*\s+збор|компенсаці\S*\s+(витрат|надається)/i.test(hit) || /^Приклад/.test(l.text)) continue;
    const scope = (s: string) => {
      const art: Art = { no: { n: 0, s: 0 }, file, title: "", excluded: false, numbered: false, parts: [], lines: ["# Стаття 0", s] };
      return scanArticle(art, "__self__", [], titles, false, false).found;
    };
    // Cited provisions: the paragraph's own references first, then the preamble's. An act named with no article cited
    // ("Відповідно до Закону України "Про …"") is searched as a whole, and the match says so.
    const basis: Basis[] = [];
    const cited = new Set<string>();
    // The next paragraph often finishes the rule ("Вартість … визначається … відповідно до вимог статті 63 Закону …").
    const next = lines[i + 1] && !/^\d+(\^\d+)?\s?[.)]/.test(lines[i + 1]!.text) ? lines[i + 1]!.text : "";
    for (const f of [...scope(l.text), ...scope(next), ...scope(preamble)]) {
      const t = await target(f.act);
      if (!t) continue;
      cited.add(f.act);
      const pr = provision(t, f.tgt.art.from, f.tgt.part, f.tgt.point?.from ?? null);
      if (!pr.lines.length) continue;
      // A part that says nothing may sit next to the one that does: "відповідно до частини другої статті 15" for a fee
      // that part 9 of the same article sets. Read the whole article then, and say so.
      let j = judge(kind, pr);
      if (j.verdict === "silent" && f.tgt.part.n) { const w = judge(kind, provision(t, f.tgt.art.from, { n: 0, s: 0 }, null)); if (w.verdict !== "silent") j = w; }
      const where = `ст. ${showNo(f.tgt.art.from)}${f.tgt.part.n ? ` ч. ${showNo(f.tgt.part)}` : ""}${f.tgt.point ? ` п. ${showNo(f.tgt.point.from)}` : ""}`;
      basis.push({ act: f.act, rada: t.spec.rada, where, anchor: j.line?.anchor ?? pr.lines[0]!.anchor, verdict: j.verdict, line: j.line?.text.slice(0, 300) });
    }
    if (!basis.some((b) => b.verdict !== "silent"))
      for (const id of actsNamed(`${l.text} ${preamble}`).filter((x) => !cited.has(x))) {
        const t = await target(id);
        if (!t) continue;
        const js = t.arts.filter((a) => !a.excluded).map((a) => ({ a, j: judge(kind, provision(t, a.no, { n: 0, s: 0 }, null)) }));
        const hit = js.find((x) => x.j.verdict === "delegates") ?? js.find((x) => x.j.verdict === "sets");
        basis.push(hit
          ? { act: id, rada: t.spec.rada, where: `ст. ${showNo(hit.a.no)} (whole act searched)`, anchor: hit.j.line!.anchor, verdict: hit.j.verdict, line: hit.j.line!.text.slice(0, 300) }
          : { act: id, rada: t.spec.rada, where: "whole act searched", anchor: "", verdict: "silent" });
      }
    const both = `${l.text} ${preamble}`;
    const verdict: Candidate["verdict"] =
      basis.some((b) => b.verdict === "delegates") ? "delegated"
      : basis.some((b) => b.verdict === "sets") ? "law-sets"
      : /Податков\S*\s+кодекс/i.test(both) ? "tax-code"
      : DEFERS.test(l.text) ? "defers"
      : kind === "sanction" && CONTRACT.test(l.text) ? "contract"
      : basis.length || /Закон\S*\s+України|кодекс/i.test(preamble) ? "open-basis-silent" : "open-no-basis";
    const doc = c.nreg;
    out.push({ doc, anchor: l.anchor, kind, quote: l.text.slice(0, 400), preamble: preamble.slice(0, 400), verdict, basis, review: review[`${doc}#${l.anchor}`] });
  }
}

const count = <T extends string>(xs: T[]) => xs.reduce((m, x) => ((m[x] = (m[x] ?? 0) + 1), m), {} as Record<string, number>);
const open = out.filter((x) => x.verdict.startsWith("open"));
const kept = out.filter((x) => x.review?.verdict === "kept");
writeFileSync(`${ROOT}build/reserved.json`, JSON.stringify({ scanned, amending, candidates: out.length, byVerdict: count(out.map((x) => x.verdict)), byKind: count(out.map((x) => x.kind)), kept: kept.length, out }, null, 1));
console.log(`${scanned} resolutions (${amending} amending skipped): ${out.length} candidates`, count(out.map((x) => x.verdict)), count(out.map((x) => x.kind)));
console.log(`${open.length} open, ${open.filter((x) => x.review).length} reviewed, ${kept.length} kept`);
// New resolutions arrive every night: an open candidate with no hand verdict is listed until someone reads it.
for (const x of open.filter((x) => !x.review)) console.log(`unreviewed: ${x.doc}#${x.anchor} ${x.kind}: ${x.quote.slice(0, 160)}`);
if (process.argv.includes("--open"))
  for (const x of process.argv.includes("--all") ? out : open) console.log(`\n[${x.verdict}] ${x.kind} ${x.doc}#${x.anchor}${x.review ? ` REVIEW ${x.review.verdict}` : ""}\n  ${x.quote.slice(0, 300)}\n  PRE: ${x.preamble.slice(0, 200)}\n  BASIS: ${x.basis.map((b) => `${b.rada} ${b.where} ${b.verdict}`).join("; ")}`);

// UaLaw/Cases/Reserved.lean: every row's two quotes must stand word for word in the paragraph with its anchor, and the
// Lean `kept` list must be exactly the hand-review's kept set.
const LEAN = `${ROOT}UaLaw/Cases/Reserved.lean`;
const lean = readFileSync(LEAN, "utf8");
const flat = (t: string) => norm(t).replace(/[“”«»„]/g, '"').replace(/\s+/g, " ").trim();
const ROW = /doc := "([^"]+)", anchor := "(n\d+)",\s+quote := "([^"]+)",\s+lawNreg := "([^"]+)", lawAnchor := "(n\d+)",\s+lawQuote := "([^"]+)"/g;
const bad: string[] = [];
const has = (lines: { text: string; anchor: string }[], anchor: string, quote: string) => lines.some((l) => l.anchor === anchor && flat(l.text).includes(flat(quote)));
const rows = [...lean.matchAll(ROW)];
for (const [, doc, anchor, quote, lawNreg, lawAnchor, lawQuote] of rows) {
  if (!has(secLines(`${doc!.replace(/\//g, "_")}.html`), anchor!, quote!)) bad.push(`${doc}#${anchor}: quote not found`);
  const law = readArchived(lawNreg!) ?? readArchivedOld(lawNreg!);
  if (!law || !has(law.lines, lawAnchor!, lawQuote!)) bad.push(`${lawNreg}#${lawAnchor}: law quote not found`);
}
const keptLean = new Set(lean.slice(lean.indexOf("def kept"), lean.indexOf("def contrast")).match(/doc := "[^"]+", anchor := "n\d+"/g)?.map((m) => m.replace(/doc := "([^"]+)", anchor := "(n\d+)"/, "$1#$2")) ?? []);
const keptReview = new Set(Object.entries(review).filter(([, v]) => v.verdict === "kept").map(([k]) => k));
for (const k of keptReview) if (!keptLean.has(k)) bad.push(`${k}: kept in review, missing from Reserved.lean`);
for (const k of keptLean) if (!keptReview.has(k)) bad.push(`${k}: in Reserved.lean kept, not kept in review`);
console.log(`Reserved.lean: ${rows.length} rows, ${keptLean.size} kept; ${bad.length ? "FAILED" : "all quotes found"}`);
for (const b of bad) console.log(`  ${b}`);
if (bad.length) process.exit(1);
