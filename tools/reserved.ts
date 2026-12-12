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

// A trigger must set the rule, not mention it: sanctions and payments need an amount next to them, or must name the body
// below the Cabinet that sizes the payment ("Розмір плати … затверджується уповноваженим центральним органом").
/** A body below the Cabinet: a ministry, an agency, a "central body", an administrator or operator. */
const BODY = String.raw`(Мін[а-яіїє]*|МВС|МОЗ|МОН|ДМС|ДПС|Держ[а-яіїє]+|Нац[а-яіїє]+|міністерств\S*|центральн\S*|уповноважен\S*|агентств\S*|служб\S*|адміністратор\S*|оператор\S*|організатор\S*|комісі\S*|орган\S*\s+виконавчої)`;
const AMOUNT = String.raw`[^.;]{0,60}?\d`;
const TRIGGERS: Record<Kind, RegExp> = {
  sanction: new RegExp(String.raw`(?<![а-яіїє])(штраф\S*|пен[яії])\s[^.;]{0,120}?(\d|подвійному|потрійному|відсотк)|(накладає|стягує|застосову)ться\s+(\S+\s+){0,2}штраф|тягн\S*\s+за\s+собою\s+(застосування|накладення|позбавлення|анулювання|зупинення|стягнення)|^(\d+\.\s*)?За\s[^.]{0,200}?притяга\S*ться\s+до\s+(\S+\s+)?відповідальності`, "i"),
  payment: new RegExp(String.raw`(справляє|сплачує|вноси|стягує)ться\s+(\S+\s+){0,2}(?<![а-яіїє])(плат[аи]|збір|внес\S*|мит[оа])|(?<![а-яіїє])(плат[аи]|збір|внес(ок|к\S*)|мит[оа])\s+(\S+\s+){0,2}?(справляє|сплачує|вноси|стягує)ться|(?<![а-яіїє])розмір\S*\s+(\S+\s+){0,2}?(плати|збору|зборів|внеск\S*|мита)\s[^.;]{0,200}?(затверджу|встановлю|установлю|визнача)\S*ться\s+(\S+\s+){0,3}?${BODY}|(?<![а-яіїє])(розмір\S*\s+)?(плат[аиу]|збір|збору|внеск\S*)\s+(\S+\s+){0,8}?(становить|складає|встановлюється|визначається)${AMOUNT}|(затвердити|установити|встановити)\s[^.;]{0,120}?(розмір\S*|тариф\S*|ставк\S*)\s+(\S+\s+){0,2}(плати|збору|зборів|внеск\S*|мита)`, "i"),
  offence: /(вважа|визна)\S*ться\s+(адміністративним\s+)?правопорушенням|є\s+(адміністративним\s+)?правопорушенням/i,
  right: /забороняється\s+(виїзд|в'їзд|перетин|пересуван|проведення\s+(\S+\s+)?(зібран|мітинг|демонстрац))|обмежу\S*\s+(\S+\s+)?(право|свобод)\S*\s+(на\s+)?(пересування|зібран|вільн|виїзд)/i,
};

/** The paragraph itself sends the rule to a law: the resolution only applies it. For a payment the deferral must follow
 * the fee or its size ("збір у розмірах, установлених законодавством", "збір відповідно до статті 30 Закону"): a law named
 * elsewhere in the paragraph defers something else ("експертних комісій, які залучатимуться відповідно до статті 10
 * Закону", 1026-2017-п #n33), and "мінімальної заробітної плати, встановленої законом" is a unit, not a deferral. */
const PAY_DEFERS = /(розмір\S*|порядку|плат[аиу]|збір|збору|внес\S*|мит[оау])[,\s]+(\S+\s+){0,3}?(відповідно\s+до|згідно\s+з|згідно\s+із|передбачен\S*|визначен\S*|встановлен\S*|установлен\S*)\s+(\S+\s+){0,4}(закон|кодекс|законодавств)/i;
const UNIT = /(мінімальн|прожитков)[^.;]{0,80}?,?\s+(встановлен|установлен)\S*\s+законом/gi;
const defers = (kind: Kind, t: string) => (kind === "payment" ? PAY_DEFERS : DEFERS).test(t.replace(UNIT, " "));
const DEFERS = /(відповідно\s+до|згідно\s+з|згідно\s+із|передбачен\S*|визначен\S*|встановлен\S*|установлен\S*|у\s+порядку,?\s+\S+)\s+(\S+\s+){0,4}(закон|кодекс|законодавств)/i;
/** A sanction agreed between parties (a model contract, a tender), not public liability. */
const CONTRACT = /договор|договір|контракт|угод[аиі]|сторон[аи]\s|постачальник|виконав(ець|цю)|орендар/i;
/** What a delegating provision must mention, in the same sentence as the Cabinet, for each kind. Stems start at a word
 * boundary: a bare "цін" matched "оцінки" and filed an environmental-assessment fee as delegated (audit 27). A payment
 * needs both a payment word and a size word: "розміри збору", "плата у розмірах", "Методика розрахунку орендної плати". */
const W = String.raw`(?<![а-яіїєґ'])`;
const SUBJECT: Record<Kind, RegExp[]> = {
  sanction: [new RegExp(`${W}(штраф|санкці|пен[яією]|відповідальн)`, "i")],
  payment: [new RegExp(`${W}(плат|збор|збір|внес(ок|к)|мит[оау]|тариф|вартіст|цін[аиуоіе])`, "i"), new RegExp(`${W}(розмір|ставк|тариф|методик|вартіст|цін[аиуоіе])`, "i")],
  offence: [new RegExp(`${W}(порушен|відповідальн)`, "i")],
  right: [new RegExp(`${W}(обмежен|заборон|порядок|режим)`, "i")],
};
/** "порядок фінансування" gives the Cabinet the budget side, not a power to charge anyone (2059-VIII #n286). */
const FINANCING = /порядок\s+(\S+\s+){0,2}фінансування[^.;]*/gi;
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

/** Six-letter stems of a text's longer words, without the ones every delegation shares. */
const STOP = new Set(["кабіне", "мініст", "україн", "порядк", "порядо", "визнач", "встано", "устано", "затвер", "відпов", "держав", "розмір", "закону", "органо", "діяль", "випадк", "здійсн", "викона", "передб", "законо", "центра", "статті", "частин", "пункту"]);
const stems = (t: string) => new Set((norm(t).toLowerCase().match(/[а-яіїєґ']{6,}/g) ?? []).map((w) => w.slice(0, 6)).filter((w) => !STOP.has(w)));
/** How many of the resolution paragraph's stems a law paragraph shares: ranks the evidence when several lines qualify. */
const overlap = (para: Set<string>, t: string) => [...stems(t)].filter((w) => para.has(w)).length;
const sentences = (t: string) => t.replace(FINANCING, " ").split(/(?<=[.;:])\s+/);

/** Does this provision hand the kind's subject to the Cabinet, or set it itself? Of the qualifying lines, the one sharing
 * most words with the resolution paragraph is the evidence (a rent rate is matched to the rent methodology clause, not to
 * the definition of an auction deposit). */
function judge(kind: Kind, { head, lines }: { head?: Para; lines: Para[] }, para: Set<string>): { verdict: Basis["verdict"]; line?: Para; score: number } {
  const subject = (t: string) => SUBJECT[kind].every((r) => r.test(t));
  const listed = !!head && CABINET.test(head.text);
  const best = (xs: Para[]) => xs.map((l) => ({ l, s: overlap(para, l.text) })).sort((x, y) => y.s - x.s)[0];
  const del = best(lines.filter((l) => sentences(l.text).some((x) => (CABINET.test(x) || listed) && subject(x))));
  if (del) return { verdict: "delegates", line: del.l, score: del.s };
  const sets = best(kind === "sanction" ? lines.filter((l) => /штраф\S*\s+(у|в)\s+розмірі|тягне за собою/i.test(l.text)) : kind === "payment" ? lines.filter((l) => /(плат|збір|збору)\S*\s[^.]{0,80}(становить|розмірі)\s[^.]{0,40}\d/i.test(l.text)) : []);
  if (sets) return { verdict: "sets", line: sets.l, score: sets.s };
  return { verdict: "silent", score: 0 };
}

type Candidate = {
  doc: string; anchor: string; kind: Kind; quote: string;
  preamble: string;
  /** Why the hit is or is not a finding. */
  verdict: "delegated" | "law-sets" | "defers" | "contract" | "tax-code" | "open-no-basis" | "open-basis-silent" | "open-subdelegated";
  basis: Basis[];
  review?: Review;
};
/** A hand verdict. `evidence` ("157-20#n348") names the law paragraphs that decide the row when the tool's own pick is
 * wrong; the tool checks each anchor exists and shows those paragraphs as the basis. */
type Review = { verdict: "kept" | "rejected"; why: string; evidence?: string[] };

/** The paragraph hands the size to a body below the Cabinet ("у розмірі, встановленому МВС", "Розмір плати …
 * затверджується уповноваженим центральним органом"). A law that lets the Cabinet size the fee does not cover that, so
 * such a row is read by hand even when the law delegates (1026-2017-п #n34, 490-2009-п #n80). */
const SUBDELEGATES = new RegExp(String.raw`(розмір\S*|тариф\S*|ставк\S*)[^.;]{0,160}?(встановлен|визначен|затверджен|установлен|затверджу|встановлю|установлю|визнача)\S*\s+(\S+\s+){0,3}?${BODY}|(встановлен|визначен|затверджен|установлен)\S*\s+(\S+\s+){0,3}?${BODY}[^.;]{0,80}?розмір`, "i");

const card = new Map(cards().map((c) => [c.nreg.replace(/\//g, "_"), c]));
const docTitle = new Map(new TextDecoder("windows-1251").decode(readFileSync(`${ROOT}build/all/doc.txt`)).split("\n").map((l) => l.split("\t")).map((f) => [f[0]!, f[2] ?? ""]));
const REVIEW = `${ROOT}tools/reserved-review.json`;
const review: Record<string, Review> = existsSync(REVIEW) ? JSON.parse(readFileSync(REVIEW, "utf8")) : {};

const bad: string[] = [];
/** A hand-named law paragraph ("157-20#n348"), read from the archive; a missing anchor fails the run. */
function handBasis(e: string, row: string): Basis {
  const [rada, anchor] = e.split("#") as [string, string];
  const line = (readArchived(rada) ?? readArchivedOld(rada))?.lines.find((x) => x.anchor === anchor)?.text;
  if (!line) bad.push(`${row}: evidence ${e} not found`);
  return { act: rada, rada, where: "hand", anchor, verdict: "delegates", line: line?.slice(0, 300) };
}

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
  // Quoted amendment text runs from a paragraph opening with a quote mark to the paragraph that closes it, often several
  // paragraphs later (823-2019-п #n228 to #n235): count quote marks and skip while one is open.
  let quoted = false;
  for (const [i, l] of lines.entries()) {
    const inQuote = quoted || (/^"/.test(l.text) && !/^\{/.test(l.text));
    if (inQuote && !/^\{/.test(l.text)) quoted = (quoted ? 1 : 0) + ((l.text.match(/"/g) ?? []).length % 2) === 1;
    // Quoted amendment text ("пункт 5 викласти в такій редакції: "…"") and editorial notes are other acts' words.
    // Amendment instructions ("У пункті 1 Порядку … слова … замінити словами …") quote the amended act too.
    if (i <= pre || inQuote || /^["{]/.test(l.text) || /(замінити\s+словами|викласти\s+в\s+такій\s+редакції|доповнити\s+(абзацом|пунктом|словами)|виключити\.?$)/.test(l.text)) continue;
    const kind = (Object.keys(TRIGGERS) as Kind[]).find((k) => TRIGGERS[k].test(l.text));
    if (!kind) continue;
    // Pay, worked examples and benefit amounts are what the state pays, not what it charges; "навчальний збір" is a
    // training camp. Only the matched words count: "0,17 розміру мінімальної заробітної плати" is still a fee.
    const m = l.text.match(TRIGGERS[kind])!;
    const hit = l.text.slice(Math.max(0, m.index! - 25), m.index! + m[0].length);
    // "плата не стягується" grants an exemption, not a charge.
    if (/заробітн|(?<![а-яіїє])оплат|грошового\s+забезпечення|навчальн\S*\s+збор|компенсаці\S*\s+(витрат|надається)|(?<![а-яіїє])не\s+(справля|стягу|сплачу|вноси)\S*ться/i.test(hit) || /^Приклад/.test(l.text)) continue;
    const scope = (s: string) => {
      const art: Art = { no: { n: 0, s: 0 }, file, title: "", excluded: false, numbered: false, parts: [], lines: ["# Стаття 0", s] };
      return scanArticle(art, "__self__", [], titles, false, false).found;
    };
    // The next paragraph often finishes the rule ("Вартість … визначається … відповідно до вимог статті 63 Закону …").
    const next = lines[i + 1] && !/^\d+(\^\d+)?\s?[.)]/.test(lines[i + 1]!.text) ? lines[i + 1]!.text : "";
    // Cited provisions: the paragraph's own references first, then the preamble's. An act named with no article cited
    // ("Відповідно до Закону України "Про …"") is searched as a whole, and the match says so.
    const basis: Basis[] = [];
    const para = stems(`${l.text} ${next}`);
    const cited = new Set<string>();
    for (const f of [...scope(l.text), ...scope(next), ...scope(preamble)]) {
      const t = await target(f.act);
      if (!t) continue;
      cited.add(f.act);
      const pr = provision(t, f.tgt.art.from, f.tgt.part, f.tgt.point?.from ?? null);
      if (!pr.lines.length) continue;
      // A part that says nothing may sit next to the one that does: "відповідно до частини другої статті 15" for a fee
      // that part 9 of the same article sets. Read the whole article then, and say so.
      let j = judge(kind, pr, para);
      if (j.verdict === "silent" && f.tgt.part.n) { const w = judge(kind, provision(t, f.tgt.art.from, { n: 0, s: 0 }, null), para); if (w.verdict !== "silent") j = w; }
      const where = `ст. ${showNo(f.tgt.art.from)}${f.tgt.part.n ? ` ч. ${showNo(f.tgt.part)}` : ""}${f.tgt.point ? ` п. ${showNo(f.tgt.point.from)}` : ""}`;
      basis.push({ act: f.act, rada: t.spec.rada, where, anchor: j.line?.anchor ?? pr.lines[0]!.anchor, verdict: j.verdict, line: j.line?.text.slice(0, 300) });
    }
    if (!basis.some((b) => b.verdict !== "silent"))
      for (const id of actsNamed(`${l.text} ${preamble}`).filter((x) => !cited.has(x))) {
        const t = await target(id);
        if (!t) continue;
        // The article whose qualifying line shares most words with the paragraph, delegations before amounts.
        const js = t.arts.filter((a) => !a.excluded).map((a) => ({ a, j: judge(kind, provision(t, a.no, { n: 0, s: 0 }, null), para) }));
        const top = (v: Basis["verdict"]) => js.filter((x) => x.j.verdict === v).sort((x, y) => y.j.score - x.j.score)[0];
        const hit = top("delegates") ?? top("sets");
        basis.push(hit
          ? { act: id, rada: t.spec.rada, where: `ст. ${showNo(hit.a.no)} (whole act searched)`, anchor: hit.j.line!.anchor, verdict: hit.j.verdict, line: hit.j.line!.text.slice(0, 300) }
          : { act: id, rada: t.spec.rada, where: "whole act searched", anchor: "", verdict: "silent" });
      }
    const both = `${l.text} ${preamble}`;
    const auto: Candidate["verdict"] =
      basis.some((b) => b.verdict === "delegates") ? "delegated"
      : basis.some((b) => b.verdict === "sets") ? "law-sets"
      : /Податков\S*\s+кодекс/i.test(both) ? "tax-code"
      : defers(kind, l.text) ? "defers"
      : kind === "sanction" && CONTRACT.test(l.text) ? "contract"
      : basis.length || /Закон\S*\s+України|кодекс/i.test(preamble) ? "open-basis-silent" : "open-no-basis";
    const verdict = kind === "payment" && (auto === "delegated" || auto === "defers" || auto.startsWith("open")) && SUBDELEGATES.test(l.text) ? "open-subdelegated" : auto;
    const doc = c.nreg;
    // A few archived resolutions carry no paragraph anchors (608-2009-п): key those rows by paragraph index instead.
    const anchor = l.anchor || `i${i}`;
    const r = review[`${doc}#${anchor}`];
    if (r?.evidence) basis.unshift(...r.evidence.map((e) => handBasis(e, `${doc}#${anchor}`)));
    out.push({ doc, anchor, kind, quote: l.text.slice(0, 400), preamble: preamble.slice(0, 400), verdict, basis, review: r });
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
