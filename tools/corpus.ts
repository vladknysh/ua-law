// Reads one act folder of the lexifina/ukraine-law corpus (one Markdown file per article)
// into a structural model: articles, their parts (частини) and points (пункти).
import { readdirSync, readFileSync, existsSync } from "node:fs";
import { join } from "node:path";
import { ordinal } from "./ordinals.ts";

export type No = { n: number; s: number };
export type Part = { no: No; excluded: boolean; points: No[]; lines: number[] };
export type Art = { no: No; file: string; title: string; excluded: boolean; numbered: boolean; parts: Part[]; lines: string[] };
export type Act = { id: string; dir: string; arts: Art[] };

export const parseNo = (raw: string): No => {
  const [n, s] = raw.split("-");
  return { n: Number(n), s: s ? Number(s) : 0 };
};
export const showNo = (x: No) => (x.s ? `${x.n}-${x.s}` : `${x.n}`);
export const sameNo = (a: No, b: No) => a.n === b.n && a.s === b.s;

/** Apostrophes vary in the source ('’ʼ) and some notes use a Latin "C" in "Cтаттю": normalise both. */
export const norm = (s: string) => s.replace(/[’ʼ`]/g, "'").replace(/\bC(?=[а-яіїє])/g, "С");

const PART_NUM = /^(\d+)(?:-(\d+))?\.\s/;
const POINT_NUM = /^(\d+)(?:-(\d+))?\)\s?/;
const EXCL_PART = /^\{Частин[уи] ([\p{L}' ]+?) (?:статті \S+ )?(?:виключено|втратила чинність)/u;
const EXCL_ART = /^\{\s*Статт(?:ю|я) [\d-]+ (?:виключено|втратила чинність)/;

/** Split one article file into parts and points. Text after "Примітка" is notes, not parts. */
export function parseArticle(file: string, text: string): Art {
  const lines = norm(text).split("\n");
  const head = lines[0]?.match(/^# Стаття (\d+(?:-\d+)?)/);
  if (!head?.[1]) throw new Error(`no article heading in ${file}`);
  const no = parseNo(head[1]);
  const body = lines.slice(1);
  // Codes put a title line under the heading; the Constitution doesn't. A title never ends in punctuation.
  const title = body[0] && !body[0].startsWith("{") && !/[.:;,-]\s*$/.test(body[0]) && !POINT_NUM.test(body[0]) && !PART_NUM.test(body[0]) ? body[0] : "";
  const excluded = lines.slice(1).filter((l) => l.trim()).every((l) => l.startsWith("{")) &&
    lines.slice(1).some((l) => EXCL_ART.test(l));
  const numbered = body.slice(title ? 1 : 0).some((l) => PART_NUM.test(l));
  const parts: Part[] = [];
  let pos = 0;
  for (let i = title ? 1 : 0; i < body.length; i++) {
    const l = body[i]!.trim();
    const lineNo = i + 2;
    if (!l) continue;
    if (/^Примітк/.test(l)) break;
    const ex = l.match(EXCL_PART);
    if (ex?.[1]) {
      const k = ordinal(ex[1]);
      if (k && !parts.some((p) => sameNo(p.no, { n: k, s: 0 }))) {
        parts.push({ no: { n: k, s: 0 }, excluded: true, points: [], lines: [lineNo] });
        pos = Math.max(pos, k);
      }
      continue;
    }
    if (l.startsWith("{")) continue;
    const pt = l.match(POINT_NUM);
    if (pt) {
      const cur = parts.at(-1);
      if (cur) cur.points.push(parseNo(pt[2] ? `${pt[1]}-${pt[2]}` : pt[1]!));
      else parts.push({ no: { n: ++pos, s: 0 }, excluded: false, points: [parseNo(pt[2] ? `${pt[1]}-${pt[2]}` : pt[1]!)], lines: [lineNo] });
      continue;
    }
    if (numbered) {
      const pn = l.match(PART_NUM);
      if (pn) {
        const pno = parseNo(pn[2] ? `${pn[1]}-${pn[2]}` : pn[1]!);
        parts.push({ no: pno, excluded: false, points: [], lines: [lineNo] });
        if (!pno.s) pos = pno.n;
      } else parts.at(-1)?.lines.push(lineNo);
    } else {
      parts.push({ no: { n: ++pos, s: 0 }, excluded: false, points: [], lines: [lineNo] });
    }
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
