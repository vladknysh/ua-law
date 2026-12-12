// Overnight fetcher for secondary legislation (Cabinet resolutions first).
// Reads build/all/doc.txt (cards of every document) and build/all/links.csv (the Rada's own link graph),
// picks Cabinet of Ministers resolutions in force, most cited first, and saves each act's HTML to build/sec/<nreg>.html.
// Resumable: skips files already saved. One request every 10 s (the portal asks for at least 6; it answered 429 at 6),
// User-Agent "OpenData"; after a 429, five minutes off.
//   node tools/secfetch.ts [limit]
import { existsSync, readdirSync, readFileSync, renameSync, statSync } from "node:fs";
import { spawnSync } from "node:child_process";
import { htmlToLines, type Line } from "./html.ts";

const ROOT = new URL("../", import.meta.url).pathname;
const ALL = `${ROOT}build/all/`;
const OUT = `${ROOT}build/sec/`;
const dec = new TextDecoder("windows-1251");

type Card = { dokid: string; nreg: string; status: number; types: string[]; organ: string };
/** Every document card: dokid, register number, status, types, first issuer. */
export function cards(): Card[] {
  return dec.decode(readFileSync(`${ALL}doc.txt`)).split("\n").filter(Boolean).map((l) => {
    const f = l.split("\t");
    return { dokid: f[0]!, nreg: f[1]!, status: Number(f[3]), types: f[4]!.split("|"), organ: f[5]!.split(":")[0]! };
  });
}

/** In-degree per dokid in the Rada's link graph. */
export function inDegree(): Map<string, number> {
  const deg = new Map<string, number>();
  for (const l of readFileSync(`${ALL}links.csv`, "latin1").split("\n").slice(1)) {
    const to = l.split(",")[1];
    if (to) deg.set(to, (deg.get(to) ?? 0) + 1);
  }
  return deg;
}

/** The portal writes superscripts as "54 - 3" and ranges the same way. "A - B" with B > A is a range ("статтями 3 - 5"),
 * otherwise a superscript ("пунктом 1 - 1" is 1^1, "статті 13 - 2" is 13^2). Typographic quotes become plain ones. */
export const plain = (t: string) => t.replace(/[“”«»„]/g, '"').replace(/(\d+) - (\d+)/g, (_m, a: string, b: string) => (Number(b) > Number(a) ? `${a}-${b}` : `${a}^${b}`));

/** Saved resolutions, as file names in build/sec/. */
export const secFiles = () => (existsSync(OUT) ? readdirSync(OUT).filter((f) => f.endsWith(".html")).sort() : []);

/** One saved resolution as text lines. Paragraphs inside tables carry no anchor: they take the last one before them. */
export function secLines(file: string): Line[] {
  const lines = htmlToLines(readFileSync(`${OUT}${file}`, "utf8")).map((l) => ({ ...l, text: plain(l.text) }));
  lines.forEach((l, i) => { if (!l.anchor && i) l.anchor = lines[i - 1]!.anchor; });
  return lines;
}

const inForce = (s: number) => s === 5 || s === 8 || s === 9;
export const fileOf = (nreg: string) => `${OUT}${nreg.replace(/\//g, "_")}.html`;

if (import.meta.url === `file://${process.argv[1]}`) {
  const limit = Number(process.argv[2] ?? 1e9);
  const deg = inDegree();
  const todo = cards()
    .filter((c) => inForce(c.status) && c.organ === "2" && c.types.includes("2"))
    .sort((a, b) => (deg.get(b.dokid) ?? 0) - (deg.get(a.dokid) ?? 0))
    .slice(0, limit)
    .filter((c) => !existsSync(fileOf(c.nreg)));
  // Acts queued by other tools (tools/graphdead.ts samples) go first, whatever their issuer.
  const queued = existsSync(`${ROOT}build/secqueue.txt`) ? readFileSync(`${ROOT}build/secqueue.txt`, "utf8").split("\n").filter(Boolean) : [];
  const byNreg = new Map(cards().map((c) => [c.nreg, c]));
  todo.unshift(...queued.map((q) => byNreg.get(q)).filter((c): c is Card => !!c && !existsSync(fileOf(c.nreg))));
  console.log(`${todo.length} to fetch`);
  let n = 0, fails = 0;
  const sleep = (ms: number) => new Promise((r) => setTimeout(r, ms));
  // Up to 3 tries per act; after a failure wait 30 s, then 60 s. The 6 s pause follows every request.
  // The queue file is read again whenever it changes, so other tools can ask for an act while the fetch runs.
  const QUEUE = `${ROOT}build/secqueue.txt`;
  let queueSeen = existsSync(QUEUE) ? statSync(QUEUE).mtimeMs : 0;
  while (todo.length) {
    if (existsSync(QUEUE) && statSync(QUEUE).mtimeMs !== queueSeen) {
      queueSeen = statSync(QUEUE).mtimeMs;
      const more = readFileSync(QUEUE, "utf8").split("\n").filter(Boolean).map((q) => byNreg.get(q)).filter((c): c is Card => !!c && !existsSync(fileOf(c.nreg)));
      todo.unshift(...more);
      console.log(`queue: ${more.length} added`);
    }
    const c = todo.shift()!;
    if (existsSync(fileOf(c.nreg))) continue;
    for (let attempt = 0; attempt < 3; attempt++) {
      try {
        // curl, not fetch: Node's fetch failed on about one request in five here (reused sockets the portal had closed).
        const tmp = `${fileOf(c.nreg)}.part`;
        const r = spawnSync("curl", ["-sS", "-A", "OpenData", "--max-time", "90", "-o", tmp, "-w", "%{http_code}", `https://data.rada.gov.ua/laws/show/${encodeURI(c.nreg)}`], { encoding: "utf8" });
        const html = existsSync(tmp) ? readFileSync(tmp, "utf8") : "";
        if (r.status !== 0 || r.stdout !== "200" || html.includes("Human Verification")) throw new Error(`curl ${r.status} HTTP ${r.stdout} ${r.stderr.trim()}`);
        renameSync(tmp, fileOf(c.nreg));
        n++;
        break;
      } catch (e) {
        console.log(`fail ${c.nreg} (try ${attempt + 1}): ${(e as Error).message}`);
        if (attempt === 2) fails++;
        // HTTP 429: the portal asks us to slow down; wait five minutes before trying again.
        await sleep(/HTTP 429/.test((e as Error).message) ? 300_000 : 30_000 * (attempt + 1));
      } finally {
        await sleep(10_000);
      }
    }
    if (fails > 50 && fails > n / 5) { console.log("too many failures, stopping"); break; }
    if (n % 100 === 0) console.log(`${new Date().toISOString()} ${n} saved, ${fails} failed`);
  }
  console.log(`done: ${n} saved, ${fails} failed`);
}
