// Date ladders that leave a gap or overlap (Lexifina's "empty period", B2): an article that lists periods
// "з 1 січня 2024 року по 31 грудня 2024 року - 31 рік", "з 1 січня 2025 року по 31 грудня 2025 року - 32 роки", …
// Ranges of one article are sorted; two consecutive ranges should meet (end + 1 day = next start). Codes and laws in force.
// Writes build/periods.json.
//   node tools/periods.ts
import { writeFileSync } from "node:fs";
import { ACTS, laws } from "./acts.ts";
import { readArchived, readArchivedOld } from "./html.ts";
import { norm, showNo } from "./corpus.ts";
import { loadAct } from "./rada.ts";

const MONTHS = ["січня", "лютого", "березня", "квітня", "травня", "червня", "липня", "серпня", "вересня", "жовтня", "листопада", "грудня"];
const DATE = String.raw`(\d{1,2})\s+(${MONTHS.join("|")})\s+(\d{4})\s+(?:року|р\.)|(\d{2})\.(\d{2})\.(\d{4})`;
const RANGE = new RegExp(String.raw`(?:^|[\s(])з\s+(?:${DATE})\s+(?:по|до)\s+(?:${DATE})`, "g");
const day = (m: RegExpMatchArray, o: number) =>
  m[o] ? Date.UTC(+m[o + 2]!, MONTHS.indexOf(m[o + 1]!), +m[o]!) : Date.UTC(+m[o + 5]!, +m[o + 4]! - 1, +m[o + 3]!);
const iso = (t: number) => new Date(t).toISOString().slice(0, 10);
const DAY = 86_400_000;

type Issue = { rada: string; art: string; kind: "gap" | "overlap"; a: string; b: string; where: string; text: string };
const issues: Issue[] = [];
let ladders = 0;
for (const spec of [...ACTS, ...laws()]) {
  if (!readArchived(spec.rada) && !readArchivedOld(spec.rada)) continue;
  const { act, whereOf } = await loadAct(spec.id, spec.rada, spec.titled);
  for (const a of act.arts) {
    if (a.excluded) continue;
    // One ladder per part: ranges that share the same lead-in words belong together; here, per article and per kind of
    // end ("по" inclusive or "до" exclusive) to keep the comparison simple.
    const rs: { from: number; to: number; incl: boolean; line: number; text: string }[] = [];
    a.lines.slice(1).forEach((raw, i) => {
      // A paragraph can open with editorial notes and carry the rule after them ("{У період дії воєнного стану …} Право
      // на …"): 72 such paragraphs (build/textgaps.json, E5 note-glued). Drop the leading notes, read the rest.
      const t = norm(raw).replace(/^(?:\{[^{}]*\}\s*)+/, "");
      if (!t || t.startsWith("{")) return;
      for (const m of t.matchAll(RANGE)) {
        const from = day(m, 1), to = day(m, 7);
        if (!(to > from)) continue;
        rs.push({ from, to, incl: /\sпо\s/.test(m[0]), line: i + 1, text: t.slice(0, 200) });
      }
    });
    // A ladder is a run of consecutive paragraphs that each give a range ("45 років 6 місяців - з 1 квітня 1970 року по
    // 30 вересня 1970 року;"); an article can hold several (one per list of workers), which are not compared.
    const runs: (typeof rs)[] = [];
    for (const r of rs) {
      const last = runs.at(-1)?.at(-1);
      if (last && r.line - last.line <= 2 && r.line !== last.line) runs.at(-1)!.push(r);
      else if (last && r.line === last.line) runs.at(-1)!.push(r);
      else runs.push([r]);
    }
    for (const run of runs) {
    // One range per paragraph: a paragraph with two is a sentence, not a ladder row.
    if (run.length < 3 || new Set(run.map((r) => r.line)).size !== run.length) continue;
    ladders++;
    run.sort((x, y) => x.from - y.from || x.to - y.to);
    for (let k = 1; k < run.length; k++) {
      const p = run[k - 1]!, q = run[k]!;
      if (p.from === q.from && p.to === q.to) continue; // the same period named again (another column of the ladder)
      const next = p.incl ? p.to + DAY : p.to; // "по 31 грудня" includes it; "до 1 січня" does not
      const where = whereOf.get(showNo(a.no))?.[q.line] ?? "";
      // A jump of years is another ladder that follows (birth dates, then calendar years), not a gap.
      if (q.from - next > 5 * 365 * DAY) continue;
      if (q.from > next) issues.push({ rada: spec.rada, art: showNo(a.no), kind: "gap", a: `${iso(p.from)}..${iso(p.to)}`, b: `${iso(q.from)}..${iso(q.to)}`, where, text: q.text });
      else if (q.from < next && q.from > p.from) issues.push({ rada: spec.rada, art: showNo(a.no), kind: "overlap", a: `${iso(p.from)}..${iso(p.to)}`, b: `${iso(q.from)}..${iso(q.to)}`, where, text: q.text });
    }
    }
  }
}
writeFileSync(new URL("../build/periods.json", import.meta.url), JSON.stringify({ ladders, issues }, null, 1));
console.log(`${ladders} ladders (three or more consecutive paragraphs, one date range each); ${issues.filter((i) => i.kind === "gap").length} gaps, ${issues.filter((i) => i.kind === "overlap").length} overlaps between consecutive ranges`);
for (const i of issues.slice(0, 60)) console.log(`  ${i.kind} ${i.rada} ст.${i.art} #${i.where} ${i.a} | ${i.b} | ${i.text.slice(0, 110)}`);
