// Print paragraphs of an archived act by anchor: node tools/para.ts <nreg> <anchor> [lines after]
import { readArchived, readArchivedOld } from "./html.ts";
const [nreg, anchor, n = "0"] = process.argv.slice(2);
const src = readArchived(nreg!) ?? readArchivedOld(nreg!);
const ls = src!.lines; const i = ls.findIndex((l) => l.anchor === anchor);
for (const l of ls.slice(Math.max(0, i), i + 1 + Number(n))) console.log(`[${l.anchor}] ${l.text}`);
