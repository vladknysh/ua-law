// Re-pull the Rada's archive, regenerate, and say which findings appeared or disappeared.
//   node tools/refresh.ts             regenerate from the files on disk and diff
//   node tools/refresh.ts --download  first fetch cards.csv and texts.zip again (2 requests, 6 s apart)
// Then run `lake build` to re-prove. The previous findings are kept as build/findings.prev.json.
import { copyFileSync, existsSync, readFileSync, writeFileSync } from "node:fs";
import { execFileSync } from "node:child_process";

const ROOT = new URL("../", import.meta.url).pathname;
const OGD = `${ROOT}build/ogd/`;
const get = async (url: string, file: string) => {
  const res = await fetch(url, { headers: { "User-Agent": "OpenData" } });
  if (!res.ok) throw new Error(`${url}: HTTP ${res.status}`);
  writeFileSync(file, Buffer.from(await res.arrayBuffer()));
};

if (process.argv.includes("--download")) {
  await get("https://data.rada.gov.ua/ogd/zak/perv/cards.csv", `${OGD}cards.csv`);
  await new Promise((r) => setTimeout(r, 6000));
  await get("https://data.rada.gov.ua/ogd/zak/perv/texts.csv", `${OGD}texts.csv`);
  await new Promise((r) => setTimeout(r, 6000));
  await get("https://data.rada.gov.ua/ogd/zak/perv/text/texts.zip", `${OGD}texts.zip`);
  execFileSync("unzip", ["-qo", `${OGD}texts.zip`, "-d", `${OGD}texts`]);
}

type B = { rada: string; art: string; target: string; fault: string };
const key = (b: B) => `${b.rada} ст.${b.art} → ${b.target} (${b.fault})`;
const prevFile = `${ROOT}build/findings.prev.json`;
if (existsSync(`${ROOT}build/findings.json`)) copyFileSync(`${ROOT}build/findings.json`, prevFile);
for (const args of [["secrefs.ts"], ["alignment.ts"], ["borrowed.ts"], ["chapters.ts"], ["gen.ts"], ["tax.ts"], ["tax.ts", "1877-15", "AgroPolicy"], ["taxrefs.ts"], ["deadlaws.ts"], ["rules.ts"], ["rules-benefits.ts"], ["rules-criminal.ts"], ["rules-tax.ts"], ["rules-pension.ts"], ["penalties.ts", "--check"], ["rules-deferral.ts"], ["rules-worktime.ts"], ["rules-election.ts"], ["constnum.ts", "--check"], ["rules-thresholds.ts"], ["penalties2.ts", "--check"], ["rules-deadlines.ts"], ["rules-budgetshares.ts"], ["rules-ages.ts"], ["rules-double.ts"], ["textgaps.ts"], ["reserved.ts"], ["repealgap.ts"]])
  execFileSync("node", [`${ROOT}tools/${args[0]}`, ...args.slice(1)], { stdio: "inherit" });

const load = (f: string) => new Set((JSON.parse(readFileSync(f, "utf8")).broken as B[]).map(key));
const before = existsSync(prevFile) ? load(prevFile) : new Set<string>();
const after = load(`${ROOT}build/findings.json`);
const added = [...after].filter((k) => !before.has(k)), gone = [...before].filter((k) => !after.has(k));
console.log(`\n${added.length} new, ${gone.length} gone, ${after.size} broken references now`);
for (const k of added) console.log(`  + ${k}`);
for (const k of gone) console.log(`  - ${k}`);
