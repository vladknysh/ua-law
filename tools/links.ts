// The Rada's own deep links: in every HTML text in the archive, hyperlinks like
// <a href="https://zakon.rada.gov.ua/laws/show/2755-17#n4298"> point at a paragraph anchor of another act. When that act
// is in the archive, does the anchor still exist? A restated paragraph gets a new anchor, so a dead one usually means
// the link lands at the top of the page rather than that the law is wrong. Writes build/links.json.
//   node tools/links.ts
import { readFileSync, writeFileSync } from "node:fs";
import { textIndex } from "./html.ts";

const ROOT = new URL("../", import.meta.url).pathname;
const OGD = `${ROOT}build/ogd/texts/`;
const utf8 = new TextDecoder("utf-8", { fatal: true }), cp1251 = new TextDecoder("windows-1251");
const read = (file: string) => { const b = readFileSync(OGD + file); try { return utf8.decode(b); } catch { return cp1251.decode(b); } };

const index = new Map([...textIndex()].map(([k, v]) => [k.toLowerCase(), v]));
const anchorCache = new Map<string, Set<string>>();
const anchorsOf = (nreg: string) => {
  const row = index.get(nreg);
  if (!row) return undefined;
  if (!anchorCache.has(nreg)) anchorCache.set(nreg, new Set([...read(row.file).matchAll(/<a name="?(n\d+)"?/g)].map((m) => m[1]!)));
  return anchorCache.get(nreg)!;
};

// Final and transitional provisions amend other acts and link to their paragraphs as they were then.
const FINAL = />\s*(?:[IVXХ]+\.\s*|(?:Розділ|РОЗДІЛ) [IVXХ]+\.?\s*)?(?:Прикінцеві|ПРИКІНЦЕВІ|Перехідні|ПЕРЕХІДНІ)/;
const LINK = /href="https?:\/\/zakon\.rada\.gov\.ua\/laws\/show\/([^"#]+)#(n\d+)"[^>]*>([^<]{0,80})/g;
const tally = { operative: { links: 0, dead: 0 }, final: { links: 0, dead: 0 } };
const dead: { from: string; to: string; anchor: string; text: string }[] = [];
for (const [nreg, row] of index) {
  if (row.format !== "2") continue;
  const html = read(row.file);
  const finalAt = html.search(FINAL);
  for (const m of html.matchAll(LINK)) {
    const anchors = anchorsOf(decodeURIComponent(m[1]!).toLowerCase());
    if (!anchors) continue;
    const zone = finalAt >= 0 && m.index! > finalAt ? tally.final : tally.operative;
    zone.links++;
    if (anchors.has(m[2]!)) continue;
    zone.dead++;
    if (zone === tally.operative) dead.push({ from: nreg, to: m[1]!, anchor: m[2]!, text: m[3]! });
  }
}
writeFileSync(`${ROOT}build/links.json`, JSON.stringify({ tally, dead }, null, 1));
console.log(tally);
