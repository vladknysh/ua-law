// For the random sample in build/graphdead.json: where in the citing act's text the link to the dead act sits, with the
// paragraph around it, for reading by hand. Needs the citing acts in build/sec/ (tools/secfetch.ts fetches the queue
// first). Writes build/graphsample.json.
//   node tools/graphsample.ts
import { existsSync, readFileSync, writeFileSync } from "node:fs";
import { fileOf, plain } from "./secfetch.ts";

const ROOT = new URL("../", import.meta.url).pathname;
const { sample } = JSON.parse(readFileSync(`${ROOT}build/graphdead.json`, "utf8")) as { sample: { from: string; to: string; fromTitle: string; toTitle: string }[] };
const out = sample.map((s) => {
  if (!existsSync(fileOf(s.from))) return { ...s, fetched: false, places: [] };
  const html = readFileSync(fileOf(s.from), "utf8");
  const body = html.slice(html.search(/<body/i));
  const places: { anchor: string; inNote: boolean; text: string }[] = [];
  let anchor = "";
  for (const m of body.matchAll(/<p\b[^>]*>([\s\S]*?)<\/p>/gi)) {
    const inner = m[1]!;
    anchor = inner.match(/<a name="?(n\d+)"?/)?.[1] ?? anchor;
    for (const a of inner.matchAll(/<a href="\/go\/([^"]+)"/gi)) {
      if (decodeURIComponent(a[1]!).toLowerCase() !== s.to.toLowerCase()) continue;
      const before = inner.slice(0, a.index).replace(/<[^>]+>/g, "");
      const inNote = (before.match(/\{/g)?.length ?? 0) > (before.match(/\}/g)?.length ?? 0);
      places.push({ anchor, inNote, text: plain(inner.replace(/<[^>]+>/g, "").replace(/&nbsp;/g, " ").replace(/\s+/g, " ").trim()).slice(0, 600) });
    }
  }
  return { ...s, fetched: true, places };
});
writeFileSync(`${ROOT}build/graphsample.json`, JSON.stringify(out, null, 1));
console.log(`${out.filter((o) => o.fetched).length} of ${out.length} fetched; ${out.filter((o) => o.places.length).length} with the link found in the text`);
