// Reads an act from the Verkhovna Rada's official plain text (data.rada.gov.ua/laws/show/<id>.txt).
// The plain text loses superscripts: "Стаття 2971" is article 297¹ and "статті 3685" is 368⁵.
// Article headings are decoded as the strictly increasing sequence with the smallest jumps (see decodeHeadings).
import { existsSync, mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { type Act, type Art, norm, parseArticle, showNo } from "./corpus.ts";
import { decodeSeq as decodeHeadings } from "./flat.ts";

const CACHE = new URL("../build/rada/", import.meta.url).pathname;
let lastFetch = 0;

/** Cached fetch of an act's current text. The portal asks for User-Agent "OpenData" and pauses of 5 to 7 s. */
export async function fetchAct(id: string): Promise<string> {
  mkdirSync(CACHE, { recursive: true });
  const file = join(CACHE, `${id.replace(/\//g, "_")}.txt`);
  if (existsSync(file)) return readFileSync(file, "utf8");
  const wait = lastFetch + 6000 - Date.now();
  if (wait > 0) await new Promise((r) => setTimeout(r, wait));
  lastFetch = Date.now();
  const res = await fetch(`https://data.rada.gov.ua/laws/show/${encodeURI(id)}.txt`, { headers: { "User-Agent": "OpenData" } });
  const text = await res.text();
  if (!res.ok || text.includes("Human Verification")) throw new Error(`fetch ${id}: HTTP ${res.status}`);
  writeFileSync(file, text);
  return text;
}

/** Structural headings (book, section, chapter, paragraph) end the article before them. */
const STRUCT = /^(Книга|КНИГА|Розділ|РОЗДІЛ|Глава|ГЛАВА|Підрозділ|ПІДРОЗДІЛ|Параграф|§)\s|^[А-ЯІЇЄҐ0-9 ,.'"«»()-]{12,}$/;
// "Стаття 9610-1." is 96¹⁰⁻¹: a third level, stored as s = 10 * 100 + 1.
const HEAD = /^Стаття (\d+)(?:-(\d+))?\.\s*(.*)$/;
const EXCL_NOTE = /^\{Статт[юя] (\d+) (?:виключено|втратила чинність)/;

export type Origin = { act: string; txt: string; base: number[] };

/**
 * Split the official text into articles and parse each like a corpus file.
 * `titled`: codes put the title on the heading line; the Constitution puts the first part there.
 * Returns the act plus, per article, the TXT line of each of its synthetic lines (for provenance).
 */
export function parseRada(id: string, text: string, titled: boolean): { act: Act; lineOf: Map<string, number[]> } {
  // norm(): the official text has typos like a Latin "C" in "Cтаття 309" (Customs Code), which would hide a heading.
  const lines = norm(text.replace(/\r/g, "")).split("\n");
  // Headings, plus notes standing in for a repealed article ("{Статтю 147 виключено на підставі Закону № …}").
  const events: { at: number; raw: string; extra?: number; rest: string; note?: string }[] = [];
  lines.forEach((l, i) => {
    const m = l.match(HEAD);
    if (m) return void events.push({ at: i, raw: m[1]!, extra: m[2] ? Number(m[2]) : 0, rest: m[3]! });
    const x = norm(l.trim()).match(EXCL_NOTE);
    if (x) events.push({ at: i, raw: x[1]!, rest: "", note: l.trim() });
  });
  const decoded = decodeHeadings(events.map((h) => h.raw));
  const heads = events.filter((e) => !e.note);
  const nos = decoded.flatMap((no, k) => (events[k]!.note ? [] : [events[k]!.extra ? { n: no.n, s: no.s * 100 + events[k]!.extra! } : no]));
  const stubs = events.flatMap((e, k) => (e.note ? [{ no: decoded[k]!, note: e.note, at: e.at }] : []));
  const lineOf = new Map<string, number[]>();
  const arts: Art[] = heads.map((h, k) => {
    const no = nos[k]!;
    const end = heads[k + 1]?.at ?? lines.length;
    const body: string[] = [];
    // origin[i] is the TXT line (1-based) of synthetic line i+1: heading, [empty title], then body lines.
    const origin: number[] = titled ? [h.at + 1] : [h.at + 1, h.at + 1];
    if (h.rest) { body.push(h.rest); origin.push(h.at + 1); }
    for (let i = h.at + 1; i < end; i++) {
      const l = lines[i]!.trim();
      if (STRUCT.test(l)) break;
      if (!l) continue;
      body.push(l);
      origin.push(i + 1);
    }
    const label = showNo(no);
    const md = [`# Стаття ${label}`, ...(titled ? [] : [""]), ...body];
    const art = parseArticle(`${id}#${label}`, md.join("\n"), true);
    lineOf.set(label, origin);
    return art;
  });
  for (const st of stubs) {
    if (arts.some((a) => a.no.n === st.no.n && a.no.s === st.no.s)) continue;
    const label = showNo(st.no);
    arts.push({ no: st.no, file: `${id}#${label}`, title: "", excluded: true, numbered: false, parts: [], lines: [`# Стаття ${label}`, st.note] });
    lineOf.set(label, [st.at + 1, st.at + 1]);
  }
  arts.sort((a, b) => a.no.n - b.no.n || a.no.s - b.no.s);
  return { act: { id, dir: id, arts }, lineOf };
}
