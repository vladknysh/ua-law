// Finds cross-references in article text, e.g. "пунктом 1 частини першої статті 40 цього Кодексу",
// "статтями 36, 38 і 39 Кодексу законів про працю України", "частиною другою цієї статті".
// Numbers come from the HTML with superscripts as "^" ("статтями 258-258^5"), so "-" between numbers
// is always a range. Only references whose act is named (this act or another act we check) are kept;
// a bare "статті 40" with no act named is counted as unscoped, since it may point anywhere.
import { type No, type Art, parseNo, norm } from "./corpus.ts";
import { ordinalWord, isTens, tensValue } from "./ordinals.ts";
import { ACTS } from "./acts.ts";

/** Every checked act by the words naming it, longest first so "кримінального процесуального кодексу" beats "кримінального кодексу". */
const NAMED: [string[], string][] = ACTS.flatMap((a) => a.names.map((n): [string[], string] => [n, a.id])).sort((x, y) => y[0].length - x[0].length);

/** One item of a list: a single number, or a range "258-258^5" (both ends inclusive). */
export type Span = { from: No; to?: No };
/** `part = 0`: the whole article. `point = null`: no point named. */
export type Target = { art: Span; part: number; point: Span | null };
export type Found = { srcArt: No; line: number; act: string; tgt: Target; quote: string };
export type Scan = { found: Found[]; unscoped: number; external: Map<string, number> };

type Tok = { k: "num"; v: string; at: number } | { k: "word"; v: string; at: number } | { k: "sep"; v: string; at: number };

const tokenize = (s: string): Tok[] =>
  [...s.matchAll(/(\d+(?:\^[\d.]+)?)|([\p{L}']+)|(\s?[-–—]\s?|,)/gu)].map((m) =>
    m[1] ? { k: "num", v: m[1], at: m.index } : m[2] ? { k: "word", v: m[2].toLowerCase(), at: m.index } : { k: "sep", v: m[3]!.trim(), at: m.index },
  );

const LIST = new Set([",", "і", "й", "та", "або", "чи"]);
const RANGE = new Set(["-", "–", "—", "по"]);

/** Parse "1, 2 і 6", "36-41" or "258-258^5" from token i. Returns spans and the index after the list. */
function numList(t: Tok[], i: number): [Span[], number] {
  const out: Span[] = [];
  let range = false;
  while (t[i]?.k === "num") {
    const no = parseNo(t[i]!.v);
    if (range && out.length) out.at(-1)!.to = no;
    else out.push({ from: no });
    i++;
    const sep = t[i];
    if (sep && (sep.k === "sep" || sep.k === "word") && (LIST.has(sep.v) || RANGE.has(sep.v)) && t[i + 1]?.k === "num") {
      range = RANGE.has(sep.v);
      i++;
    } else break;
  }
  return [out, i];
}

/** Parse "першої", "другою - четвертою", "двадцять першої та другої", "1-4" from token i. */
function ordList(t: Tok[], i: number): [Span[], number] {
  const out: Span[] = [];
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
    if (v === undefined && w?.k === "num") { v = Number(w.v); i++; }
    if (v === undefined) break;
    if (range && out.length) out.at(-1)!.to = { n: v, s: 0 };
    else out.push({ from: { n: v, s: 0 } });
    const sep = t[i];
    if (sep && (LIST.has(sep.v) || RANGE.has(sep.v))) { range = RANGE.has(sep.v); i++; } else break;
  }
  return [out, i];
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
      let points: Span[] = [];
      let parts: Span[] = [];
      let j = i;
      if (/^пункт/.test(t[j]!.v)) {
        const [l, k] = numList(t, j + 1);
        if (!l.length) continue;
        points = l;
        j = k;
      }
      if (t[j]?.k === "word" && /^частин/.test(t[j]!.v)) {
        const [l, k] = ordList(t, j + 1);
        if (!l.length) { i = j; continue; }
        parts = l;
        j = k;
      }
      let arts: Span[] = [];
      let act: string | null = null;
      if (startsWords(t, j, ["цієї", "статті"])) {
        arts = [{ from: art.no }];
        act = selfAct;
        j += 2;
      } else if (t[j]?.k === "word" && /^статт/.test(t[j]!.v)) {
        const [l, k] = numList(t, j + 1);
        if (!l.length) { i = j; continue; }
        arts = l;
        const tl = tail(t, k, selfWords);
        if (tl.act === "self") act = selfAct;
        else if (tl.act === "external") { external.set(tl.label!, (external.get(tl.label!) ?? 0) + 1); i = k; continue; }
        else if (tl.act === null) { unscoped++; i = k; continue; }
        else act = tl.act;
        j = k;
      } else { i = Math.max(i, j - 1); continue; }
      const quote = text.slice(t[start]!.at, (t[j]?.at ?? text.length)).trim().slice(0, 160);
      // A part range ("частинами шостою - дев'ятою") is expanded here: parts are plain numbers.
      const partNos = parts.length ? parts.flatMap((p) => (p.to ? Array.from({ length: Math.max(0, p.to.n - p.from.n) + 1 }, (_, k) => p.from.n + k) : [p.from.n])) : [0];
      for (const a of arts)
        for (const p of partNos)
          for (const q of points.length ? points : [null])
            found.push({ srcArt: art.no, line: idx + 1, act: act!, tgt: { art: a, part: p, point: q }, quote });
      i = j - 1;
    }
  });
  return { found, unscoped, external };
}
