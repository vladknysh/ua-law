// Reads one act folder of the lexifina/ukraine-law corpus (one Markdown file per article)
// into a structural model: articles, their parts (частини) and points (пункти).
import { readdirSync, readFileSync, existsSync } from "node:fs";
import { join } from "node:path";
import { ordinal } from "./ordinals.ts";
import { decodeSeq, readings } from "./flat.ts";

export type { No } from "./flat.ts";
import type { No } from "./flat.ts";
/** `gone`: points repealed by a note ("{Пункт 4 частини першої статті 284 виключено …}"), with the note. */
export type Part = { no: No; excluded: boolean; points: No[]; lists: number[]; gone: { no: No; note: string }[]; lines: number[]; raw?: string; rawPoints?: string[]; note?: string };
export type Art = { no: No; file: string; title: string; excluded: boolean; numbered: boolean; parts: Part[]; lines: string[] };
export type Act = { id: string; dir: string; arts: Art[] };

/**
 * "111-1" or "111^1" (HTML superscript) → ⟨111, 1⟩. A third level, "96-10-1" or "96^10.1" (96¹⁰⁻¹),
 * → ⟨96, 1001⟩: s = second * 100 + third.
 */
export const parseNo = (raw: string): No => {
  const [n, s, t] = raw.split(/[-^.]/);
  return { n: Number(n), s: s ? Number(s) * (t ? 100 : 1) + (t ? Number(t) : 0) : 0 };
};
export const showNo = (x: No) => (x.s >= 100 ? `${x.n}-${Math.floor(x.s / 100)}-${x.s % 100}` : x.s ? `${x.n}-${x.s}` : `${x.n}`);
export const sameNo = (a: No, b: No) => a.n === b.n && a.s === b.s;
/** Sort key in reading order: 96 < 96¹ < 96¹⁰ < 96¹⁰⁻¹ < 96¹¹ (s = 1001 for 96¹⁰⁻¹ must not sort after 11). */
export const ord = (x: No) => x.n * 1e6 + (x.s >= 100 ? Math.floor(x.s / 100) * 100 + (x.s % 100) : x.s * 100);

/** Apostrophes vary in the source ('’ʼ) and some notes use a Latin "C" in "Cтаттю": normalise both. */
export const norm = (s: string) => s.replace(/[’ʼ`]/g, "'").replace(/\bC(?=[а-яіїє])/g, "С");

// "2. Звіт", and also "2.Звіт" (no space, seen in the official text).
const PART_NUM = /^(\d+(?:[-^]\d+)?)\.(?:\s|(?=[А-ЯІЇЄҐA-Z]))/;
const POINT_NUM = /^(\d+(?:[-^]\d+)?)\)\s?/;
const EXCL_PART = /^\{Частин[уи] ([\p{L}' ]+?) (?:статті \S+ )?(?:виключено|втратила чинність)/u;
const EXCL_POINT = /^\{Пункт(?:и)? (\d+(?:\^\d+)?(?:(?:-|, | і | та )\d+(?:\^\d+)?)*) (?:частини ([\p{L}' ]+?) )?(?:статті \S+ )?(?:виключено|втратив чинність)/u;
const EXCL_ART = /^\{\s*Статт(?:ю|я) [\d^.-]+ (?:виключено|втратила чинність)/;

/** Split one article file into parts and points. Text after "Примітка" is notes, not parts. */
/**
 * `flat`: the text comes from the Rada's TXT, where superscripts are lost ("31)" is point 3¹),
 * so part and point numbers are decoded as increasing sequences (see rada.ts decodeHeadings).
 */
export function parseArticle(file: string, text: string, flat = false): Art {
  const lines = norm(text).split("\n");
  const head = lines[0]?.match(/^# Стаття (\d+(?:[-^][\d.]+){0,2})/);
  if (!head?.[1]) throw new Error(`no article heading in ${file}`);
  const no = parseNo(head[1]);
  const body = lines.slice(1);
  // Codes put a title line under the heading; the Constitution doesn't. A title never ends in punctuation.
  const title = body[0] && !body[0].startsWith("{") && !/[.:;,-]\s*$/.test(body[0]) && !POINT_NUM.test(body[0]) && !PART_NUM.test(body[0]) ? body[0] : "";
  const excluded = lines.slice(1).filter((l) => l.trim()).every((l) => l.startsWith("{")) &&
    lines.slice(1).some((l) => EXCL_ART.test(l));
  const main = body.slice(title ? 1 : 0);
  const noteAt = main.findIndex((l) => /^Примітк/.test(l.trim()));
  // Numbered if a line before the first note is numbered (a note's own "1." items don't count).
  const numbered = (noteAt < 0 ? main : main.slice(0, noteAt)).some((l) => PART_NUM.test(l));
  const parts: Part[] = [];
  let pos = 0;
  let lastWasPoint = false;
  let inNote = false;
  for (let i = title ? 1 : 0; i < body.length; i++) {
    let l = body[i]!.trim();
    // The Rada prefixes text ruled on by the Constitutional Court with "/*". Fully struck text
    // ("визнано такою, що не відповідає Конституції …" without "в тім, що"/"в частині") no longer applies.
    let struck: string | undefined;
    if (l.startsWith("/*")) {
      l = l.slice(2).trim();
      const note = l.match(/\{[^}]*\}/)?.[0] ?? "";
      if (/не відповіда/.test(note) && !/в тім, що|в частині|Окремі приписи/.test(note)) struck = note;
    }
    const lineNo = i + 2;
    if (!l) continue;
    // A note ("Примітка. 1. …") is not parts. In numbered style the article may go on after it:
    // resume at the next part number higher than the last one (a note's own items restart at 1).
    if (/^Примітк/.test(l)) { if (!numbered && !parts.at(-1)?.points.length) break; inNote = true; continue; }
    if (inNote) {
      // Resume at a later part ("7.") or, for a note inside a point list, at the next point ("4)").
      const pn = l.match(PART_NUM), pp = l.match(POINT_NUM);
      const lastPart = parts.filter((p) => !p.no.s).at(-1)?.no.n ?? 0;
      const lastPoint = parts.at(-1)?.points.at(-1)?.n ?? Infinity;
      if (!(pn && parseNo(pn[1]!).n > lastPart) && !(pp && parseNo(pp[1]!).n > lastPoint)) continue;
      inNote = false;
    }
    // "{У статтю 122^2 включено частину другу …}" after the paragraph that took the place of a part repealed earlier
    // (KUpAP 122²: part 2 repealed in 1993, a new part 2 in 2019). In unnumbered style that paragraph was counted
    // as the next part; it is part N, and the repeal stub goes.
    const inc = !numbered && l.match(/^\{У статтю \S+ включено частину (\S+?)\s/);
    if (inc) {
      const k = ordinal(inc[1]!), last = parts.at(-1), stub = parts.findIndex((p) => p.excluded && sameNo(p.no, { n: k ?? -1, s: 0 }));
      if (k && last && !last.excluded && stub >= 0 && last.no.n > k) {
        pos = last.no.n - 1;
        parts.splice(stub, 1);
        last.no = { n: k, s: 0 };
      }
      continue;
    }
    const ex = l.match(EXCL_PART);
    // "{Частину одинадцяту … виключено. У зв'язку з цим частини дванадцяту - … вважати відповідно частинами …}":
    // the later parts were renumbered, so no gap is left where the repealed part stood.
    if (ex?.[1] && /вважати\s+відповідно/.test(l)) continue;
    if (ex?.[1]) {
      const k = ordinal(ex[1]);
      if (k && !parts.some((p) => sameNo(p.no, { n: k, s: 0 }))) {
        parts.push({ no: { n: k, s: 0 }, excluded: true, points: [], lists: [], gone: [], lines: [lineNo], note: l });
        pos = Math.max(pos, k);
      }
      continue;
    }
    const gp = l.match(EXCL_POINT);
    // "{Пункт 10 статті 11 виключено …}" names no part: the point belongs to the list just above.
    if (gp?.[1]) {
      const k = gp[2] ? ordinal(gp[2]) : undefined;
      const part = parts.find((p) => sameNo(p.no, { n: k ?? -1, s: 0 })) ?? parts.at(-1);
      for (const raw of gp[1].split(/, | і | та /)) {
        const [a, b] = raw.split("-");
        // Flattened: "162" may be 16²; keep every reading so a reference to any of them is classed as repealed.
        const nums = b && !a!.includes("^") && !b.includes("^") && Number(b) > Number(a) ? Array.from({ length: Number(b) - Number(a) + 1 }, (_, k) => String(Number(a) + k)) : [raw];
        for (const r of nums) for (const no of flat && !/[-^]/.test(r) ? readings(r) : [parseNo(r)]) part?.gone.push({ no, note: l });
      }
    }
    // "{Частину п'яту … в редакції …} Текст частини": a note in front of the text; the text still counts.
    if (l.startsWith("{")) {
      const rest = l.replace(/^\{[^}]*\}\s*/, "");
      if (!rest || rest.startsWith("{")) continue;
      l = rest;
    }
    const pt = l.match(POINT_NUM);
    if (!pt) lastWasPoint = false;
    if (pt) {
      const raw = pt[1]!;
      // Unnumbered style: a point that continues an earlier list (not "1)") means the capitalised lines since
      // that list were абзаци inside it, not new parts. Fold them back into the part that holds the list.
      if (!numbered && raw !== "1" && parts.at(-1) && !parts.at(-1)!.points.length) {
        const k = parts.findLastIndex((p) => p.points.length || p.gone.length);
        const last = k >= 0 ? [...parts[k]!.points, ...parts[k]!.gone.map((g) => g.no)].at(-1) : undefined;
        if (last && ord(parseNo(raw)) > ord(last) && !parts.slice(k + 1).some((p) => p.excluded)) {
          for (const p of parts.splice(k + 1)) parts[k]!.lines.push(...p.lines);
          pos = parts[k]!.no.n;
        }
      }
      let cur = parts.at(-1);
      if (!cur) parts.push((cur = { no: { n: ++pos, s: 0 }, excluded: false, points: [], lists: [], gone: [], lines: [lineNo], rawPoints: [] }));
      // A new list starts when the point follows a non-point line ("До клопотання також додаються:").
      // A duplicate number only counts inside one unbroken run of points: а)/б) groups, sub-points and a second
      // list after an абзац all restart numbering legitimately.
      // Only a point "1)" starts a new list (a sub-list right under a point, or a second list after an абзац);
      // any other number continues the list, even across an абзац (KPK 284 part 1: 3¹ with its own абзац, then a
      // second 3¹ inserted by another law).
      if (!cur.lists.length || (parseNo(raw).n === 1 && !parseNo(raw).s)) cur.lists.push(cur.points.length);
      if (struck) cur.gone.push({ no: parseNo(raw), note: struck });
      else cur.points.push(parseNo(raw));
      lastWasPoint = true;
      (cur.rawPoints ??= []).push(raw);
      continue;
    }
    // A line in lower case continues what came before: an абзац of a point, or a sanction
    // ("тягне за собою …", "карається …") under its part. New parts start with a capital letter.
    if (/^[a-zа-яіїєґ]/.test(l) && parts.length) { parts.at(-1)!.lines.push(lineNo); continue; }
    if (numbered) {
      const pn = l.match(PART_NUM);
      if (pn) {
        const pno = parseNo(pn[1]!);
        // A part re-added under the number of one repealed earlier ("{Частину другу … виключено}" then "2. …",
        // Law 330-XIV art. 5): the live part replaces the stub.
        const stub = parts.findIndex((p) => p.excluded && !p.points.length && sameNo(p.no, pno));
        if (stub >= 0 && !struck) parts.splice(stub, 1);
        parts.push({ no: pno, excluded: !!struck, points: [], lists: [], gone: [], lines: [lineNo], raw: /[-^]/.test(pn[1]!) ? undefined : pn[1], note: struck });
        if (!pno.s) pos = pno.n;
      } else parts.at(-1)?.lines.push(lineNo);
    } else {
      parts.push({ no: { n: ++pos, s: 0 }, excluded: false, points: [], lists: [], gone: [], lines: [lineNo] });
    }
  }
  if (flat) {
    if (numbered) {
      const live = parts.filter((p) => p.raw);
      decodeSeq(live.map((p) => p.raw!)).forEach((x, k) => (live[k]!.no = x));
    }
    for (const p of parts) if (p.rawPoints?.every((r) => !/[-^]/.test(r))) p.points = decodeSeq(p.rawPoints);
  }
  return { no, file, title, excluded, numbered, parts, lines };
}

/** All `stattia-*.md` files of an act folder, in article order. */
export function readAct(id: string, dir: string): Act {
  if (!existsSync(dir)) throw new Error(`missing act folder ${dir}`);
  const arts = readdirSync(dir)
    .filter((f) => /^stattia-[\d-]+\.md$/.test(f))
    .map((f) => parseArticle(join(dir, f), readFileSync(join(dir, f), "utf8")))
    .sort((a, b) => a.no.n - b.no.n || a.no.s - b.no.s);
  return { id, dir, arts };
}
