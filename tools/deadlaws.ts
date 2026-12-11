// References by title to laws that have lost force: "відповідно до Закону України "Про міліцію"" in an act in force,
// where every law with that title in the Rada's register is no longer in force (status 1 or 9) and none is.
// Writes build/deadlaws.json.
//   node tools/deadlaws.ts
import { readFileSync, writeFileSync } from "node:fs";
import { ACTS, adopted, laws, titleKey } from "./acts.ts";
import { norm, showNo } from "./corpus.ts";
import { readArchived, readArchivedOld } from "./html.ts";
import { loadAct } from "./rada.ts";

const ROOT = new URL("../", import.meta.url).pathname;
const FINAL = /^(Прикінцеві|Перехідні|Прикінцеві та перехідні|Перехідні та прикінцеві) положення\.?$/i;

/** Minimal CSV reader for the register's cards (quoted fields, doubled quotes). */
function rows(text: string): Record<string, string>[] {
  const out: string[][] = [];
  let row: string[] = [], cell = "", q = false;
  for (let i = 0; i < text.length; i++) {
    const c = text[i]!;
    if (q) { if (c === '"' && text[i + 1] === '"') { cell += '"'; i++; } else if (c === '"') q = false; else cell += c; }
    else if (c === '"') q = true;
    else if (c === ",") { row.push(cell); cell = ""; }
    else if (c === "\n") { row.push(cell.replace(/\r$/, "")); out.push(row); row = []; cell = ""; }
    else cell += c;
  }
  const [head, ...body] = out;
  return body.map((r) => Object.fromEntries(head!.map((h, i) => [h, r[i] ?? ""])));
}

const cards = rows(readFileSync(`${ROOT}build/ogd/cards.csv`, "utf8")).filter((r) => r.types!.split("|").includes("1"));
// A title also carried by a law that still applies in part (status 9) is not dead either.
const live = new Set(cards.filter((r) => r.status === "5" || r.status === "9").map((r) => titleKey(r.nazva!)));
const dead = new Map<string, { nreg: string; status: string }[]>();
for (const r of cards) {
  // Status 1 only: 9 means partly still applies (the 2011 parliamentary election law survives for by-elections).
  if (r.status !== "1") continue;
  const k = titleKey(r.nazva!);
  if (live.has(k)) continue; // a law in force has the same title: the reference may mean it
  dead.set(k, [...(dead.get(k) ?? []), { nreg: r.nreg!, status: r.status! }]);
}

const TODAY = "20261211";
const dates = adopted();
const MONTHS = ["січня", "лютого", "березня", "квітня", "травня", "червня", "липня", "серпня", "вересня", "жовтня", "листопада", "грудня"];
/** The end of an act's own term, as yyyymmdd, when its title or opening says it (see the call site). */
function expiry(title: string, body: string, adoptedOn: string): string | undefined {
  // Terms found in the opening text only count for acts whose title says they are time-bound: a permanent law can
  // open with a term for one part (the technology parks law gives each park 15 years; a forest law's 10-year ban).
  const timeBound = /програм|економічн\S* зон|режим інвестиційн|мораторі|особлив\S* порядок місцевого|вибор|\d{4}/i.test(title);
  const text = timeBound ? body : title;
  const date = (m: RegExpMatchArray | null) => m && MONTHS.includes(m[2]!) ? `${m[3]}${String(MONTHS.indexOf(m[2]!) + 1).padStart(2, "0")}${m[1]!.padStart(2, "0")}` : undefined;
  // "на період до 1 січня 2020 року", "на строк до 31 грудня 2022 року"
  const d = date(text.match(/(?:на період|терміном|на строк|строком|діє)\s+до\s+(\d{1,2})\s+(\p{L}+)\s+(\d{4})\s+року/u));
  if (d) return d;
  // "Термін виконання Програми - 2000-2005 роки", "на 2004-2010 роки", "на період до 2010 року"
  const y = text.match(/(?:[Тт]ермін виконання [Пп]рограми\s*[-–]\s*|на\s+)\d{4}\s*[-–]\s*(\d{4})\s+рок/) ?? text.match(/на період до (\d{4}) року/) ?? title.match(/до (\d{4}) року/);
  if (y) return `${y[1]}1231`;
  // "на період 20 років", "на строк 25 років", "терміном на 5 років", counted from adoption.
  const n = text.match(/(?:на період|на строк|терміном(?: на)?|строком(?: на)?)\s+(\d+)\s+рок/);
  if (n && adoptedOn) return `${Number(adoptedOn.slice(0, 4)) + Number(n[1])}${adoptedOn.slice(4)}`;
  // A law for one election: "… виборів народних депутатів України 28 жовтня 2012 року".
  if (/вибор|референдум/.test(title)) return date(title.match(/(\d{1,2})\s+(\p{L}+)\s+(\d{4})\s+року/u));
}

// "Закону України "Про міліцію"", "Законом "Про …"", also «…».
const REF = /Закон\S*(?:\s+України)?\s+["«“]([^"»”]{5,300})["»”]/g;
type Hit = { rada: string; art: string; where: string; title: string; dead: { nreg: string; status: string }[]; quote: string };
const hits: Hit[] = [];
let scanned = 0, cited = 0;
const spentActs: { rada: string; end: string; title: string }[] = [];
const liveCited = new Set<string>();
for (const spec of [...ACTS, ...laws()]) {
  // 80731-10 is the Administrative Offences Code frozen as of 7 May 2017; the code in force is 8073-10.
  if (spec.rada === "80731-10" || (!readArchived(spec.rada) && !readArchivedOld(spec.rada))) continue;
  const { act, whereOf } = await loadAct(spec.id, spec.rada, spec.titled);
  scanned++;
  // An act whose own term has run out is spent, and so are its references: a programme for "2000-2005 роки", an
  // economic zone created "на період до 1 січня 2020 року", a regime "на строк до 31 грудня 2022 року".
  const head = [spec.title, ...act.arts.flatMap((a) => a.lines).slice(0, 80)].join(" ");
  const end = expiry(spec.title, head, dates.get(spec.rada) ?? "");
  if (end && end < TODAY) { spentActs.push({ rada: spec.rada, end, title: spec.title }); continue; }
  // "{Закон втрачає чинність з 01.01.2004 року, крім статті 4 …}": only the named articles still apply.
  const src = readArchived(spec.rada) ?? readArchivedOld(spec.rada);
  const partly = (src?.lines ?? []).slice(0, 40).map((l) => l.text).join(" ").match(/(?:Закон|Кодекс) втрачає чинність[^}]*?крім стат\S*\s+([\d,\s і]+)/);
  const alive = partly ? new Set(partly[1]!.split(/[,\sі]+/).filter(Boolean)) : undefined;
  for (const a of act.arts) {
    if (alive && !alive.has(showNo(a.no))) continue;
    // Final provisions repeal old laws by name ("визнати такими, що втратили чинність: Закон …"): not references.
    if (a.excluded || FINAL.test(a.title)) continue;
    // Items under a repeal list's header ("Визнати такими, що втратили чинність:", "Скасовується дія:").
    let repealList = false;
    a.lines.forEach((raw, i) => {
      if (i === 0) return;
      const text = norm(raw).replace(/\{[^}]*\}/g, " ");
      // … and items of an amendment list: "8. У Законі України "…" ( 2740-14 ) …:" then "1) … замінити …".
      if (/(?:втрати?л?\S* чинність|[Сс]касовується дія)[^.]*:\s*$/.test(text) || /^(?:\d+\.\s*)?У Законі України .*:\s*$/.test(text.trim())) { repealList = true; return; }
      if (repealList && (/^(?:\d+\)|[а-яіїєґ]|Закон|Постанов|Указ|Декрет)/.test(text.trim()))) return;
      repealList = false;
      if (/ \| від /.test(raw) || /^З\s?А\s?К\s?О\s?Н/.test(raw.trim())) return; // the page title and heading
      // Text that deals with the old law on purpose ("а після втрати ним чинності", "що діяв до …") is not a stale reference.
      // So are repeal lists ("Скасовується дія: …"), amending instructions ("слова … замінити словами …"), text bound
      // to the cited law's own term ("протягом строку їх дії") and the act's own title (whole-text laws keep it).
      if (/втрати?л?\S* чинність|втрачає чинність|втрат\S* (?:ним |нею )?чинност|що діяв|що діяли|до набрання чинності|[Сс]касовується дія|замінити словами|виключити|протягом строку (?:її|його|їх) дії|а з дати|з дня набрання чинності Законом|розроблено на підставі|розроблена на підставі/.test(text)) return;
      if (i <= 2 && titleKey(text).includes(titleKey(spec.title.replace(/^Закон України /, "")))) return;
      for (const m of text.matchAll(REF)) {
        cited++;
        const k = titleKey(m[1]!);
        if (live.has(k)) liveCited.add(k);
        const d = dead.get(k);
        if (d) hits.push({ rada: spec.rada, art: showNo(a.no), where: whereOf.get(showNo(a.no))?.[i] ?? "", title: m[1]!, dead: d, quote: m[0].slice(0, 160) });
      }
    });
  }
}
// Lean: titles as numbers. The register's live and dead title sets are data; each reference is a title number.
// The theorems prove every cited live title is in the live set, and every flagged one is dead and not live.
const ids = new Map<string, number>();
const id = (k: string) => ids.get(k) ?? (ids.set(k, ids.size), ids.size - 1);
const liveIds = [...live].map(id), deadIds = [...dead.keys()].map(id);
const lean = `/-! References by quoted title to laws in the Rada's register of primary acts: generated by tools/deadlaws.ts.
Titles are numbered; \`live\` holds titles of laws in force, \`dead\` titles carried only by laws no longer in force. -/
set_option maxRecDepth 200000

namespace UaLaw.DeadLaws

def live : List Nat := [${liveIds.join(", ")}]
def dead : List Nat := [${deadIds.join(", ")}]

/-- Titles cited somewhere that a law in force carries. -/
def citedLive : List Nat := [${[...liveCited].map(id).join(", ")}]
theorem citedLive_ok : citedLive.all (live.contains ·) = true := by decide +kernel

/-- Each flagged reference, as title number. -/
def flagged : List Nat := [${hits.map((h) => id(titleKey(h.title))).join(", ")}]
theorem flagged_dead : flagged.all (fun t => dead.contains t && !live.contains t) = true := by decide +kernel

end UaLaw.DeadLaws
`;
writeFileSync(`${ROOT}UaLaw/DeadLaws.lean`, lean);
writeFileSync(`${ROOT}build/deadlaws.json`, JSON.stringify({ scanned, cited, spentActs, hits }, null, 1));
console.log(`${scanned} acts (${spentActs.length} spent: their own term has run out), ${cited} references to laws by title, ${hits.length} to a law no longer in force`);
const by = new Map<string, Hit[]>();
for (const h of hits) by.set(h.title, [...(by.get(h.title) ?? []), h]);
for (const [t, hs] of [...by].sort((a, b) => b[1].length - a[1].length))
  console.log(` ${hs.length}× "${t.slice(0, 90)}" (${hs[0]!.dead.map((d) => d.nreg).join(", ")}) ← ${[...new Set(hs.map((h) => h.rada))].slice(0, 6).join(", ")}`);
