// Reads an act from the Verkhovna Rada's official plain text (data.rada.gov.ua/laws/show/<id>.txt).
// The plain text loses superscripts: "Стаття 2971" is article 297¹ and "статті 3685" is 368⁵.
// Article headings are decoded as the strictly increasing sequence with the smallest jumps (see decodeHeadings).
import { existsSync, mkdirSync, readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { type Act, type Art, norm, ord, parseArticle, parseNo, showNo } from "./corpus.ts";
import { readArchived, readArchivedOld } from "./html.ts";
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

/**
 * Structural headings (book, section, chapter, paragraph) end the article before them. So does a line that
 * opens with a quote: amending text of another act ("Стаття 1. …" inside quotes), which isn't this act's structure.
 */
// A heading word must be followed by its number (digit, Roman numeral, capitalised word or ordinal): "Розділ
// інженерно-технічних заходів" inside a paragraph is text, not a heading (audit 30).
const STRUCT = /^["«“„](?:Стаття|Розділ|РОЗДІЛ|Глава|ГЛАВА|\d+(?:\^\d+)?[.)] )|^(Книга|КНИГА|Розділ|РОЗДІЛ|Глава|ГЛАВА|Підрозділ|ПІДРОЗДІЛ|Параграф|§)\s+(?:[\dIVXLCІХ]|[А-ЯІЇЄҐ'’]+(?:\s|$|\.)|(?:перш|друг|трет|четверт|п[’']ят|шост|сьом|восьм|дев[’']ят|десят)[а-яіїєґ]*)|^[А-ЯІЇЄҐ0-9 ,.'"«»()-]{12,}$|^[IVXLC]+\.\s+[А-ЯІЇЄҐ][а-яіїєґ'’]+\s/;
// HTML: "Стаття 297^1." (exact). TXT: "Стаття 2971." (flattened) or "Стаття 9610-1." (96¹⁰⁻¹).
// Also "I. Стаття 1." (a heading after a section number on the same line).
const HEAD = /^(?:[IVXLC]+\.\s+)?Стаття (\d+(?:\^[\d.]+)?)(?:-(\d+))?\.\s*(.*)$/;
const STRUCT_REPEAL = /^(?:§\s*\d+(?:\^\d+)?\.?\s*)?(?:(?:ГЛАВА|Глава|РОЗДІЛ|Розділ|Параграф)\s+[\dIVXLC^А-Я-]+\.?\s*)?\{\s*(?:Параграф|Главу|Глава|Розділ|Підрозділ)[^}]*(?:виключено|втратив|втратила)/;
const EXCL_NOTE = /^\{\s*Статт[юя] (\d+(?:\^[\d.]+)?) (?:виключено|втратила чинність)/;

/** Where each synthetic article line came from: a paragraph anchor ("n7213") or a TXT line number. */
export type Where = string;

/**
 * Split an act's lines into articles and parse each like a corpus file.
 * `titled`: codes put the title on the heading line; the Constitution puts the first part there.
 * `flat`: numbers lost their superscripts (TXT source) and are decoded; HTML numbers are exact.
 * Returns the act plus, per article, where each of its synthetic lines came from.
 */
export function parseLines(id: string, src: { text: string; where: Where }[], titled: boolean, flat: boolean): { act: Act; whereOf: Map<string, Where[]> } {
  // norm(): the official text has typos like a Latin "C" in "Cтаття 309" (Customs Code), which would hide a heading.
  // A note can share the heading's paragraph: "{Дію статті 1 зупинено …} Стаття 1. Метою …" (Law 85-VIII).
  const all = src.flatMap((l) => {
    const text = norm(l.text).trim();
    const m = text.match(/^(\{[^}]*\})\s*(Стаття \d.*)$/);
    return (m ? [m[1]!, m[2]!] : [text]).map((t) => ({ text: t, where: l.where }));
  });
  // Everything after the final/transitional provisions heading is amendments to other acts, often with their own
  // "Стаття N." lines. Stop there; a final-provisions *article* is kept as the last one (gen.ts skips it).
  // No cut at a "ПРИКІНЦЕВІ ПОЛОЖЕННЯ" heading: some laws keep real articles after it. The section heading
  // ends the article before it (STRUCT); a law quoted whole is caught by numbering going down (below);
  // quoted blocks ("… викласти в такій редакції:" then "1) …" … ";) are another act's words and are dropped here.
  const lines: typeof all = [];
  let quoted = false;
  for (const l of all) {
    // A quoted block follows a colon ("… викласти в такій редакції:"); a line that merely starts with a
    // quote ("Азербайджан Хава Йоллари" та …, a wrapped line in the 2011 budget) is not one.
    // A definition ('"технології" включає …') closes its quote mid-line and goes on: not a quoted block.
    const definition = /^["«“„][^"«»“”„]{1,120}["»”]\s+[^\s.;,"»”]/.test(l.text);
    if (!quoted && !definition && /^["«“„]/.test(l.text) && /:$/.test(lines.at(-1)?.text ?? "")) quoted = true;
    if (!quoted) lines.push(l);
    else if (/["»”][.;,]?$/.test(l.text)) quoted = false;
  }
  // Headings, plus notes standing in for a repealed article ("{Статтю 147 виключено на підставі Закону № …}").
  const events: { at: number; raw: string; extra?: number; rest: string; note?: string }[] = [];
  lines.forEach((l, i) => {
    const m = l.text.match(HEAD);
    if (m) return void events.push({ at: i, raw: m[1]!, extra: m[2] ? Number(m[2]) : 0, rest: m[3]! });
    const x = l.text.match(EXCL_NOTE);
    if (x) events.push({ at: i, raw: x[1]!, rest: "", note: l.text });
  });
  // An act's article numbers never go down. The first heading below its predecessor starts another act's text
  // (a law quoted whole inside an amending law): stop there.
  const key = (raw: string) => ord(parseNo(raw));
  const drop = flat ? -1 : events.findIndex((e, i) => i > 0 && !e.note && !events[i - 1]!.note && key(e.raw) < key(events[i - 1]!.raw));
  const stopAt = drop > 0 ? events[drop]!.at : lines.length;
  if (drop > 0) events.splice(drop);
  const decoded = flat ? decodeHeadings(events.map((h) => h.raw)) : events.map((e) => parseNo(e.raw));
  const heads = events.filter((e) => !e.note);
  const nos = decoded.flatMap((no, k) => (events[k]!.note ? [] : [events[k]!.extra ? { n: no.n, s: no.s * 100 + events[k]!.extra! } : no]));
  const stubs = events.flatMap((e, k) => (e.note ? [{ no: decoded[k]!, note: e.note, at: e.at }] : []));
  const whereOf = new Map<string, Where[]>();
  const arts: Art[] = heads.map((h, k) => {
    const no = nos[k]!;
    const end = heads[k + 1]?.at ?? stopAt;
    const body: string[] = [];
    const here = lines[h.at]!.where;
    // origin[i] is where synthetic line i+1 came from: heading, [empty title], then body lines.
    // Laws without article titles (budget laws: "Стаття 59. Установити, що …") put the first part on the
    // heading line; a title never ends like a sentence, so such a heading is read as untitled.
    const hasTitle = titled && !/[.;:]$/.test(h.rest.replace(/\s*\{[^}]*\}$/, ""));
    const origin: Where[] = hasTitle ? [here] : [here, here];
    if (h.rest) { body.push(h.rest); origin.push(here); }
    for (let i = h.at + 1; i < end; i++) {
      const l = lines[i]!.text;
      if (STRUCT.test(l)) break;
      if (!l) continue;
      body.push(l);
      origin.push(lines[i]!.where);
    }
    const label = showNo(no);
    const md = [`# Стаття ${label}`, ...(hasTitle ? [] : [""]), ...body];
    const art = parseArticle(`${id}#${label}`, md.join("\n"), flat);
    whereOf.set(label, origin);
    return art;
  });
  for (const st of stubs) {
    if (arts.some((a) => a.no.n === st.no.n && a.no.s === st.no.s)) continue;
    const label = showNo(st.no);
    arts.push({ no: st.no, file: `${id}#${label}`, title: "", excluded: true, numbered: false, parts: [], lines: [`# Стаття ${label}`, st.note] });
    whereOf.set(label, [lines[st.at]!.where, lines[st.at]!.where]);
  }
  // Same number twice (it happens: Law 448/96-ВР has a repealed and a live article 12): the live one first,
  // so lookups (here and in Lean's `find?`) resolve to it. gen.ts reports the duplicate.
  // Whole chapters, paragraphs or sections repealed in one note ("§ 4. {Параграф 4 глави 74 виключено …}")
  // take their articles with them, with no per-article note. When such a note sits between two surviving
  // articles, every plain number missing between them is a repealed stub carrying that note.
  lines.forEach((l, i) => {
    if (!STRUCT_REPEAL.test(l.text)) return;
    const before = heads.filter((h) => h.at < i).at(-1), after = heads.find((h) => h.at > i);
    if (!before || !after) return;
    const a = parseNo(before.raw).n, b = parseNo(after.raw).n;
    for (let n = a + 1; n < b && b - a < 200; n++) {
      if (arts.some((x) => x.no.n === n && !x.no.s)) continue;
      const label = String(n);
      arts.push({ no: { n, s: 0 }, file: `${id}#${label}`, title: "", excluded: true, numbered: false, parts: [], lines: [`# Стаття ${label}`, l.text] });
      whereOf.set(label, [l.where, l.where]);
    }
  });
  // A law with no "Стаття" headings (most ratifications: "1. Ратифікувати … 2. Цей Закон набирає чинності …")
  // still has references to scan and can be cited.
  // Such laws call their numbered paragraphs articles ("відповідно до статті 2 цього Закону", "{Стаття 1 із
  // змінами …}"), so paragraphs "1.", "2.", … numbered in sequence become articles 1, 2, …; text before them is ⟨0, 0⟩.
  if (!arts.length) {
    const body = lines.slice(0, stopAt).filter((l) => l.text);
    const units: { no: number; rows: typeof body }[] = [{ no: 0, rows: [] }];
    for (const l of body) {
      const m = l.text.match(/^(\d+)\.\s/);
      if (m && Number(m[1]) === units.at(-1)!.no + 1) units.push({ no: Number(m[1]), rows: [] });
      units.at(-1)!.rows.push(l);
    }
    for (const u of units) {
      if (!u.rows.length) continue;
      const label = String(u.no), here = u.rows[0]!.where;
      arts.push(parseArticle(`${id}#${label}`, [`# Стаття ${label}`, "", ...u.rows.map((l) => l.text)].join("\n"), flat));
      whereOf.set(label, [here, here, ...u.rows.map((l) => l.where)]);
    }
  }
  arts.sort((a, b) => ord(a.no) - ord(b.no) || Number(a.excluded) - Number(b.excluded));
  return { act: { id, dir: id, arts }, whereOf };
}

/** Load an act: the archive's HTML when it has the act in HTML5, else the plain TXT (flattened numbers). */
export async function loadAct(id: string, nreg: string, titled: boolean): Promise<{ act: Act; whereOf: Map<string, Where[]>; source: "html" | "html-old" | "txt"; edition?: string }> {
  const html = readArchived(nreg);
  if (html) return { ...parseLines(id, html.lines.map((l) => ({ text: l.text, where: l.anchor })), titled, false), source: "html", edition: html.datred };
  const old = readArchivedOld(nreg);
  if (old) return { ...parseLines(id, old.lines.map((l) => ({ text: l.text, where: l.anchor })), titled, true), source: "html-old", edition: old.datred };
  const txt = (await fetchAct(nreg)).replace(/\r/g, "").split("\n").map((text, i) => ({ text, where: `L${i + 1}` }));
  return { ...parseLines(id, txt, titled, true), source: "txt" };
}

/** TXT entry point kept for tools that read the plain text directly (parallel.ts). */
export function parseRada(id: string, text: string, titled: boolean) {
  const { act, whereOf } = parseLines(id, text.replace(/\r/g, "").split("\n").map((t, i) => ({ text: t, where: `L${i + 1}` })), titled, true);
  return { act, lineOf: whereOf };
}
