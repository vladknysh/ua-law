// The whole register at the document level: every act in force that the Rada's link graph says "refers to"
// (vid 6, "Відсилає до") an act no longer in force. Source: build/all/links.csv and doc.txt (data.rada.gov.ua
// /ogd/zak/laws). Filters: amending and repealing acts (their links name old acts by design), targets whose title an act
// in force still carries (a successor took the name), and links where the citing act itself repealed the target.
// Writes build/graphdead.json, and build/secqueue.txt: a random sample of citing acts for tools/secfetch.ts to fetch
// first, so the sample can be read against the text.
//   node tools/graphdead.ts [sample size]
import { readFileSync, writeFileSync } from "node:fs";
import { cards } from "./secfetch.ts";

const ROOT = new URL("../", import.meta.url).pathname;
const dec = new TextDecoder("windows-1251");
const nazva = new Map(dec.decode(readFileSync(`${ROOT}build/all/doc.txt`)).split("\n").map((l) => l.split("\t")).map((f) => [f[0]!, f[2] ?? ""]));
const cs = new Map(cards().map((c) => [c.dokid, c]));
const inForce = (s: number) => s === 5 || s === 8 || s === 9;
const key = (t: string) => t.toLowerCase().replace(/[’ʼ'`"«»“”]/g, "").replace(/\s+/g, " ").trim();
const liveTitles = new Set([...cs.values()].filter((c) => inForce(c.status)).map((c) => key(nazva.get(c.dokid) ?? "")));
const AMENDING = /^(про внесення змін|про визнання так|про визнання таким|про скасування|деякі питання|про внесення зміни|про зупинення)/i;

const rows = readFileSync(`${ROOT}build/all/links.csv`, "latin1").split("\n").slice(1).map((l) => l.split(","));
const repealedBy = new Set(rows.filter((r) => r[2] === "p" && ["4", "22", "29"].includes(r[3]!)).map((r) => `${r[0]}>${r[1]}`));
let refs = 0, toDead = 0, amending = 0, successor = 0, self = 0;
const hits: { from: string; to: string; fromTitle: string; toTitle: string }[] = [];
for (const [from, to, typ, vid] of rows) {
  if (typ !== "p" || vid !== "6") continue;
  const f = cs.get(from!), t = cs.get(to!);
  if (!f || !t || !inForce(f.status)) continue;
  refs++;
  if (t.status !== 1) continue;
  toDead++;
  const fromTitle = nazva.get(f.dokid) ?? "", toTitle = nazva.get(t.dokid) ?? "";
  if (AMENDING.test(fromTitle)) { amending++; continue; }
  if (liveTitles.has(key(toTitle))) { successor++; continue; }
  if (repealedBy.has(`${from}>${to}`)) { self++; continue; }
  hits.push({ from: f.nreg, to: t.nreg, fromTitle, toTitle });
}
const fromActs = new Set(hits.map((h) => h.from));
// A seeded shuffle, so the sample is the same on every run.
let seed = 42;
const rnd = () => ((seed = (seed * 1103515245 + 12345) % 2 ** 31) / 2 ** 31);
const sample = [...hits].sort(() => rnd() - 0.5).slice(0, Number(process.argv[2] ?? 40));
writeFileSync(`${ROOT}build/graphdead.json`, JSON.stringify({ refs, toDead, amending, successor, self, kept: hits.length, fromActs: fromActs.size, sample, hits }, null, 1));
writeFileSync(`${ROOT}build/secqueue.txt`, [...new Set(sample.map((s) => s.from))].join("\n") + "\n");
console.log({ refs, toDead, amending, successor, self, kept: hits.length, fromActs: fromActs.size });
