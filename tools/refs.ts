// Finds cross-references in article text, e.g. "пунктом 1 частини першої статті 40 цього Кодексу",
// "статтями 36, 38 і 39 Кодексу законів про працю України", "частиною другою цієї статті".
// Only references whose act is named (this act, the Constitution, or a code in the corpus) are kept;
// a bare "статті 40" with no act named is counted as unscoped, since it may point anywhere.
import { type No, type Art, parseNo, norm } from "./corpus.ts";
import { ordinalWord, isTens, tensValue } from "./ordinals.ts";
import { ACTS } from "./acts.ts";

/** Every checked act by the words naming it, longest first so "кримінального процесуального кодексу" beats "кримінального кодексу". */
const NAMED: [string[], string][] = ACTS.flatMap((a) => a.names.map((n): [string[], string] => [n, a.id])).sort((x, y) => y[0].length - x[0].length);

export type Target = { art: No; part: number; point: No | null };
export type Found = { srcArt: No; line: number; act: string; tgt: Target; quote: string };
export type Scan = { found: Found[]; unscoped: number; external: Map<string, number> };

type Tok = { k: "num"; v: string; at: number } | { k: "word"; v: string; at: number } | { k: "sep"; v: string; at: number };

const tokenize = (s: string): Tok[] =>
  [...s.matchAll(/(\d+(?:-\d+)?)|([\p{L}']+)|(\s[-–—]\s|[–—,])/gu)].map((m) =>
    m[1] ? { k: "num", v: m[1], at: m.index } : m[2] ? { k: "word", v: m[2].toLowerCase(), at: m.index } : { k: "sep", v: m[3]!.trim(), at: m.index },
  );

const LIST = new Set([",", "і", "й", "та", "або", "чи"]);
const RANGE = new Set(["-", "–", "—", "по"]);

type ListItem = { v: number | No; range: boolean };

/** Parse "1, 2 і 6" or "36 - 41" from token i. Returns items and the index after the list. */
function numList(t: Tok[], i: number): [ListItem[], number] {
  const out: ListItem[] = [];
  let range = false;
  while (t[i]?.k === "num") {
    out.push({ v: parseNo(t[i]!.v), range });
    i++;
    const sep = t[i];
    if (sep && (sep.k === "sep" || sep.k === "word") && (LIST.has(sep.v) || RANGE.has(sep.v)) && t[i + 1]?.k === "num") {
      range = RANGE.has(sep.v);
      i++;
    } else break;
  }
  return [out, i];
}

/** Parse "першої", "другою - четвертою", "двадцять першої та другої" from token i. */
function ordList(t: Tok[], i: number): [ListItem[], number] {
  const out: ListItem[] = [];
  let range = false;
  for (;;) {
    let v: number | undefined;
    const w = t[i];
    if (w?.k === "word" && isTens(w.v) && t[i + 1]?.k === "word") {
      const u = ordinalWord(t[i + 1]!.v);
      if (u && u < 10) { v = tensValue(w.v)! + u; i += 2; }
    }
    if (v === undefined && w?.k === "word") {
      const u = ordinalWord(w.v);
      if (u) { v = u; i++; }
    }
    if (v === undefined && w?.k === "num") {
      // "частинами 1-4": numeric parts, possibly an unspaced range.
      const [a, b] = w.v.split("-").map(Number);
      i++;
      if (b !== undefined && b > a!) { out.push({ v: a!, range }); v = b; range = true; } else v = a!;
    }
    if (v === undefined) break;
    out.push({ v, range });
    const sep = t[i];
    if (sep && (LIST.has(sep.v) || RANGE.has(sep.v))) { range = RANGE.has(sep.v); i++; } else break;
  }
  return [out, i];
}

/** Expand ranges: [36, 41 (range)] becomes 36..41. Only plain numbers expand. */
function expand(items: ListItem[]): (number | No)[] {
  const out: (number | No)[] = [];
  for (const it of items) {
    const prev = out.at(-1);
    if (it.range && prev !== undefined) {
      const a = typeof prev === "number" ? prev : prev.s ? undefined : prev.n;
      const b = typeof it.v === "number" ? it.v : it.v.s ? undefined : it.v.n;
      if (a !== undefined && b !== undefined && b > a && b - a < 200) {
        for (let k = a + 1; k <= b; k++) out.push(typeof it.v === "number" ? k : { n: k, s: 0 });
        continue;
      }
    }
    out.push(it.v);
  }
  return out;
}

const startsWords = (t: Tok[], i: number, ws: string[]) => ws.every((w, k) => t[i + k]?.k === "word" && t[i + k]!.v === w);

/** Which act the words at i name. `self` is this act's own "цього Кодексу/Закону". */
function tail(t: Tok[], i: number, selfWords: string[][]): { act: string | "self" | "external" | null; label?: string } {
  if (selfWords.some((ws) => startsWords(t, i, ws))) return { act: "self" };
  for (const [ws, id] of NAMED) if (startsWords(t, i, ws)) return { act: id };
  // "Законом", "Податкового кодексу" etc.: an act outside the set we check.
  const a = t[i], b = t[i + 1];
  if (a?.k === "word" && b?.k === "word" && (b.v === "кодексу" || a.v === "закону" || a.v === "кодексу" || a.v === "постанови" || a.v === "указу"))
    return { act: "external", label: `${a.v} ${b.v}` };
  return { act: null };
}

/** Scan one article for references. `selfAct` resolves "цього Кодексу"; "цієї статті" resolves to the article itself. */
export function scanArticle(art: Art, selfAct: string, selfWords: string[][]): Scan {
  const found: Found[] = [];
  let unscoped = 0;
  const external = new Map<string, number>();
  art.lines.forEach((raw, idx) => {
    if (idx === 0) return;
    // Editorial notes in braces cite amending laws, not provisions in force; quotes may hold other acts' words.
    const text = norm(raw).replace(/\{[^}]*\}/g, " ").replace(/"[^"]*"/g, (m) => " ".repeat(m.length));
    const t = tokenize(text);
    for (let i = 0; i < t.length; i++) {
      const w = t[i]!;
      if (w.k !== "word" || !/^(пункт|частин|статт)/.test(w.v)) continue;
      const start = i;
      let points: (number | No)[] = [];
      let parts: (number | No)[] = [];
      let j = i;
      if (/^пункт/.test(t[j]!.v)) {
        const [l, k] = numList(t, j + 1);
        if (!l.length) continue;
        points = expand(l);
        j = k;
      }
      if (t[j]?.k === "word" && /^частин/.test(t[j]!.v)) {
        const [l, k] = ordList(t, j + 1);
        if (!l.length) { i = j; continue; }
        parts = expand(l);
        j = k;
      }
      let arts: (number | No)[] = [];
      let act: string | null = null;
      if (startsWords(t, j, ["цієї", "статті"])) {
        arts = [art.no];
        act = selfAct;
        j += 2;
      } else if (t[j]?.k === "word" && /^статт/.test(t[j]!.v)) {
        const [l, k] = numList(t, j + 1);
        if (!l.length) { i = j; continue; }
        arts = expand(l);
        const tl = tail(t, k, selfWords);
        if (tl.act === "self") act = selfAct;
        else if (tl.act === "external") { external.set(tl.label!, (external.get(tl.label!) ?? 0) + 1); i = k; continue; }
        else if (tl.act === null) { unscoped++; i = k; continue; }
        else act = tl.act;
        j = k;
      } else { i = Math.max(i, j - 1); continue; }
      const quote = text.slice(t[start]!.at, (t[j]?.at ?? text.length)).trim().slice(0, 160);
      const asNo = (x: number | No): No => (typeof x === "number" ? { n: x, s: 0 } : x);
      for (const a of arts)
        for (const p of parts.length ? parts : [0])
          for (const q of points.length ? points : [null])
            found.push({
              srcArt: art.no, line: idx + 1, act: act!,
              tgt: { art: asNo(a), part: typeof p === "number" ? p : p.n, point: q === null ? null : asNo(q) },
              quote,
            });
      i = j - 1;
    }
  });
  return { found, unscoped, external };
}
