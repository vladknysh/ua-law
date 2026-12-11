// For each Cabinet resolution that cites a repealed provision (build/secrefs.json): did the law that repealed it tell
// the Cabinet to bring its acts into line, and by when? Laws usually end "Кабінету Міністрів України у шестимісячний
// строк з дня набрання чинності цим Законом … привести свої нормативно-правові акти у відповідність із цим Законом".
// The amending law's text is fetched once into build/sec/ through tools/secfetch.ts's queue (missing ones are queued);
// the date it took effect in the target law comes from the target's register card (history "20260412:0:4826-20").
// Writes build/alignment.json.
//   node tools/alignment.ts
import { existsSync, readFileSync, writeFileSync } from "node:fs";
import { fileOf, plain } from "./secfetch.ts";
import { htmlToLines } from "./html.ts";

const ROOT = new URL("../", import.meta.url).pathname;
type B = { doc: string; where: string; target: string; rada: string; fault: string; repealedBy?: string };
const { broken } = JSON.parse(readFileSync(`${ROOT}build/secrefs.json`, "utf8")) as { broken: B[] };
// "4826-IX" → register number, from the issuer field "1:20260325:4826-IX" of the Rada's cards.
const dec = new TextDecoder("windows-1251");
const rows = dec.decode(readFileSync(`${ROOT}build/all/doc.txt`)).split("\n").map((l) => l.split("\t"));
const byNo = new Map(rows.filter((f) => f[5]?.startsWith("1:")).map((f) => [f[5]!.split(":")[2]!.replace(/І/g, "I").replace(/Х/g, "X"), f[1]!]));
const cardLines = readFileSync(`${ROOT}build/ogd/cards.csv`, "utf8").split("\n");
const MONTHS: Record<string, number> = { місячний: 1, двомісячний: 2, тримісячний: 3, чотиримісячний: 4, шестимісячний: 6, дев: 9, річний: 12, однорічний: 12 };

const queue: string[] = [];
const out = broken.map((b) => {
  const law = b.repealedBy?.match(/Закон\S*\s+№\s*(\S+?)\s+від\s+(\d{2})\.(\d{2})\.(\d{4})/);
  if (!law) return { ...b, law: null, lawNreg: null, effective: null, termMonths: null, deadline: null, clause: "" };
  const no = law[1]!.replace(/І/g, "I").replace(/Х/g, "X");
  const nreg = byNo.get(no);
  // When the change took effect in the target law: its card's history entry naming the amending law.
  const card = cardLines.find((l) => l.includes(`,${b.rada},`)) ?? "";
  const eff = nreg ? card.match(new RegExp(`(\\d{8}):0:[^|"]*\\b${nreg.replace(/[.*+?^${}()|[\]\\/]/g, "\\$&")}\\b`))?.[1] : undefined;
  let term: number | null = null, clause = "";
  if (nreg && existsSync(fileOf(nreg))) {
    const lines = htmlToLines(readFileSync(fileOf(nreg), "utf8")).map((l) => plain(l.text));
    // "у шестимісячний строк" or "протягом шести місяців", followed by aligning its acts ("привести … у відповідність",
    // "забезпечити приведення", "нормативно-правових актів").
    const ALIGN = /Кабінет\S* Міністрів України\s+(?:(?:у|в)\s+(\S+)\s+строк|протягом\s+(\S+)\s+місяц)[^.]{0,400}?(?:у відповідність|приведення|нормативно-правов)/;
    const joined = lines.map((t, k) => [t, lines[k + 1] ?? ""].join(" "));
    const i = joined.findIndex((t) => ALIGN.test(t));
    if (i >= 0) {
      const m = joined[i]!.match(ALIGN)!;
      clause = joined[i]!.slice(m.index, (m.index ?? 0) + 300);
      const WORDS: Record<string, number> = { одного: 1, двох: 2, трьох: 3, чотирьох: 4, шести: 6, дев: 9, дванадцяти: 12 };
      term = m[1] ? Object.entries(MONTHS).find(([k]) => m[1]!.startsWith(k))?.[1] ?? null : Object.entries(WORDS).find(([k]) => m[2]!.startsWith(k))?.[1] ?? null;
    }
  } else if (nreg) queue.push(nreg);
  const deadline = eff && term ? (() => { const d = new Date(Date.UTC(+eff.slice(0, 4), +eff.slice(4, 6) - 1 + term, +eff.slice(6))); return d.toISOString().slice(0, 10); })() : null;
  return { ...b, law: `${law[1]} of ${law[2]}.${law[3]}.${law[4]}`, lawNreg: nreg ?? null, effective: eff ?? null, termMonths: term, deadline, clause };
});
if (queue.length) {
  const q = `${ROOT}build/secqueue.txt`;
  const had = existsSync(q) ? readFileSync(q, "utf8") : "";
  writeFileSync(q, had + [...new Set(queue)].join("\n") + "\n");
}
writeFileSync(`${ROOT}build/alignment.json`, JSON.stringify(out, null, 1));
const today = new Date().toISOString().slice(0, 10);
console.log(`${out.length} broken references in resolutions; ${out.filter((o) => o.deadline).length} with a deadline for the Cabinet, ${out.filter((o) => o.deadline && o.deadline < today).length} of them past; ${queue.length} amending laws queued for fetching`);
for (const o of out) console.log(`  ${o.doc} → ${o.target} | ${o.law ?? "-"} eff ${o.effective ?? "?"} term ${o.termMonths ?? "?"} deadline ${o.deadline ?? "?"}`);
