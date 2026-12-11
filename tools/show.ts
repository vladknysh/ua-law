// Prints each finding with its source sentence from the official TXT, for checking by hand.
//   node tools/show.ts [filter]
import { readFileSync } from "node:fs";
import { ACTS } from "./acts.ts";

const ROOT = new URL("../", import.meta.url).pathname;
const { broken } = JSON.parse(readFileSync(`${ROOT}build/findings.json`, "utf8")) as { broken: { from: string; rada: string; art: string; txtLine: number; target: string; fault: string; quote: string; repealedBy?: string }[] };
const filter = process.argv[2];
broken.forEach((b, i) => {
  if (filter && !JSON.stringify(b).includes(filter)) return;
  const spec = ACTS.find((a) => a.id === b.from)!;
  const line = readFileSync(`${ROOT}build/rada/${spec.rada.replace(/\//g, "_")}.txt`, "utf8").replace(/\r/g, "").split("\n")[b.txtLine - 1] ?? "";
  const at = line.indexOf(b.quote.slice(0, 20));
  console.log(`#${i} ${b.fault} ${b.from} ст.${b.art} (TXT line ${b.txtLine}) → ${b.target}${b.repealedBy ? `\n   repealed by: ${b.repealedBy}` : ""}\n   …${line.slice(Math.max(0, at - 160), at + 200)}…\n`);
});
