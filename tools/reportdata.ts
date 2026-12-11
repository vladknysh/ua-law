// Rewrites the law findings embedded in report/index.html (<script id="lawdata">) from build/findings.json.
//   node tools/gen.ts && node tools/reportdata.ts
import { readFileSync, writeFileSync } from "node:fs";
import { ACTS, laws } from "./acts.ts";

const ROOT = new URL("../", import.meta.url).pathname;
type B = { from: string; rada: string; art: string; where?: string; target: string; fault: string; repealedBy?: string; spent?: boolean; likelyPart?: string };
const { broken } = JSON.parse(readFileSync(`${ROOT}build/findings.json`, "utf8")) as { broken: B[] };
const title = new Map<string, string>([...laws().map((l) => [l.id, l.title.replace(/^Закон України /, "Закон ")] as const), ...ACTS.map((a) => [a.id, a.title] as const)]);
const rows = broken.filter((b) => /^L/.test(b.from)).map((b) => {
  const [tid, ...rest] = b.target.split(" ");
  const tgt = tid === b.from ? rest.join(" ") : `${(title.get(tid!) ?? tid!).replace(/^Закон /, "")}: ${rest.join(" ")}`;
  return [b.rada, b.where ?? "", title.get(b.from) ?? b.from, b.art, tgt, b.fault, (b.repealedBy ?? "").replace(/^\{|\}$/g, "") || (b.likelyPart ? `the point is in part ${b.likelyPart}` : ""), b.spent ? 1 : 0];
});
const file = `${ROOT}report/index.html`;
const html = readFileSync(file, "utf8").replace(/(<script id="lawdata" type="application\/json">)[\s\S]*?(<\/script>)/, (_m, a: string, b: string) => `${a}${JSON.stringify(rows)}${b}`);
writeFileSync(file, html);
console.log(`${rows.length} law findings written (${rows.filter((r) => r[7]).length} spent)`);
