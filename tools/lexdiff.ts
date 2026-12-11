// Which of the Rada's editorial notes ("{Частину другу статті 219 виключено …}") Lexifina's ukraine-law corpus
// (vendor/ukraine-law) lacks, for every act in force that both have. Counts by kind; writes build/lexdiff.json.
// Also, for acts where both hold the same edition, which body lines of the official text the corpus lacks.
//   node tools/lexdiff.ts
// Only notes the corpus should have are counted: all notes when both hold the same edition, otherwise only
// notes dated a year or more before the corpus edition (a newer amendment is a different edition, not a drop).
import { existsSync, readdirSync, readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { ACTS, laws } from "./acts.ts";
import { readArchived, readArchivedOld, textIndex } from "./html.ts";

const ROOT = new URL("../", import.meta.url).pathname;
const VENDOR = join(ROOT, "vendor/ukraine-law");

/** Kinds of editorial note, first match wins. */
const KINDS: [string, RegExp][] = [
  ["constitutional court", /неконституційн|не відповіда\S* Конституції/i],
  ["suspended", /зупинено|призупинено/i],
  ["repealed", /виключено|втратив\S* чинність|вилучено/i],
  ["restated", /в редакції/i],
  ["added", /доповнено/i],
  ["amended", /змін/i],
];
const kind = (note: string) => KINDS.find(([, re]) => re.test(note))?.[0] ?? "other";

/** Comparison key: letters and digits only, so spacing, quotes and dashes don't matter. */
const key = (s: string) => s.toLowerCase().replace(/[’'ʼ`]/g, "").replace(/[^\p{L}\p{N}]+/gu, "");

/** "від 20.11.2024" → "20241120"; the latest date in a note. */
const noteDate = (note: string) => [...note.matchAll(/(\d{2})\.(\d{2})\.(\d{4})/g)].map((m) => `${m[3]}${m[2]}${m[1]}`).sort().at(-1);

type Lex = { dir: string; nreg: string; inForce: string; edition?: string; text: string };

/** Every act folder in the corpus: its register number, edition and all its text joined. */
function corpus(): Lex[] {
  const out: Lex[] = [];
  const walk = (dir: string) => {
    const files = readdirSync(dir, { withFileTypes: true });
    const readme = join(dir, "README.md");
    if (existsSync(readme)) {
      const head = readFileSync(readme, "utf8");
      const url = head.match(/laws\/show\/([^\s)>]+)/);
      if (url) {
        const nreg = decodeURIComponent(url[1]!);
        const dates = [...head.matchAll(/^\| (\d{4})-(\d{2})-(\d{2}) \|.*?\| ed(\d{8}) \|$/gm)];
        const latest = head.match(/latest in force: (\d{4})-(\d{2})-(\d{2})/);
        const last = dates.at(-1);
        const inForce = latest ? latest.slice(1, 4).join("") : last ? last.slice(1, 4).join("") : "";
        const text = files.filter((f) => f.isFile() && f.name.endsWith(".md") && f.name !== "README.md").map((f) => readFileSync(join(dir, f.name), "utf8")).join("\n");
        out.push({ dir: dir.slice(VENDOR.length + 1), nreg, inForce, edition: last?.[4], text });
        return;
      }
    }
    for (const f of files) if (f.isDirectory() && !f.name.startsWith(".")) walk(join(dir, f.name));
  };
  for (const top of ["konstytutsiia", "kodeksy", "zakony"]) walk(join(VENDOR, top));
  return out;
}

const minusYear = (d: string) => `${Number(d.slice(0, 4)) - 1}${d.slice(4)}`;

const inForce = new Set([...ACTS.map((a) => a.rada), ...laws().map((l) => l.rada)].map((n) => n.toLowerCase()));
const index = textIndex();
const counts: Record<string, { rada: number; dropped: number }> = {};
const acts: { nreg: string; dir: string; sameEdition: boolean; compared: number; dropped: number; lines: number; missing: number }[] = [];
const textSamples: { nreg: string; where: string; text: string }[] = [];
const samples: { nreg: string; kind: string; note: string }[] = [];
for (const lex of corpus()) {
  if (!inForce.has(lex.nreg.toLowerCase())) continue;
  const nreg = [...index.keys()].find((k) => k.toLowerCase() === lex.nreg.toLowerCase())!;
  const src = readArchived(nreg) ?? readArchivedOld(nreg);
  if (!src || !lex.inForce) continue;
  const same = lex.edition === src.datred;
  const cutoff = same ? "99999999" : minusYear(lex.inForce);
  const have = key(lex.text);
  let compared = 0, dropped = 0;
  for (const l of src.lines)
    for (const m of l.text.matchAll(/\{([^{}]{12,})\}/g)) {
      const note = m[1]!;
      const d = noteDate(note);
      if (!d || d > cutoff) continue;
      const k = kind(note);
      counts[k] ??= { rada: 0, dropped: 0 };
      counts[k].rada++;
      compared++;
      // A note is present when its text appears in the corpus (the first 80 key characters, to allow
      // the corpus to trim long lists of amending laws).
      if (have.includes(key(note).slice(0, 80))) continue;
      counts[k].dropped++;
      dropped++;
      if (samples.filter((s) => s.kind === k).length < 5) samples.push({ nreg, kind: k, note: note.slice(0, 200) });
    }
  // Text drift, same edition only: body lines (notes removed) the corpus lacks.
  let lines = 0, missing = 0;
  if (same)
    for (const l of src.lines) {
      const body = key(l.text.replace(/\{[^{}]*\}/g, ""));
      // Structural headings are laid out differently in the corpus (folder and file names), so skip them.
      if (body.length < 60 || / \| від /.test(l.text) || /^(Глава|ГЛАВА|Розділ|РОЗДІЛ|Підрозділ|Параграф|§|Книга|КНИГА)\s/.test(l.text)) continue;
      lines++;
      if (!have.includes(body.slice(0, 120))) { missing++; if (textSamples.length < 40 && !textSamples.some((t) => t.nreg === nreg)) textSamples.push({ nreg, where: l.anchor, text: l.text.slice(0, 160) }); }
    }
  acts.push({ nreg, dir: lex.dir, sameEdition: same, compared, dropped, lines, missing });
}
acts.sort((a, b) => b.dropped - a.dropped);
writeFileSync(join(ROOT, "build/lexdiff.json"), JSON.stringify({ counts, acts, samples, textSamples }, null, 1));
console.log(`acts in both: ${acts.length} (same edition: ${acts.filter((a) => a.sameEdition).length})`);
console.table(counts);
console.table(acts.slice(0, 12));
const same = acts.filter((a) => a.sameEdition);
console.log(`same-edition text lines: ${same.reduce((n, a) => n + a.lines, 0)}, missing from the corpus: ${same.reduce((n, a) => n + a.missing, 0)} in ${same.filter((a) => a.missing).length} acts`);
console.table([...same].sort((a, b) => b.missing - a.missing).slice(0, 8).map(({ nreg, dir, lines, missing }) => ({ nreg, dir: dir.slice(0, 50), lines, missing })));
