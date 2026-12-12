// Finds cross-references in article text, e.g. "пунктом 1 частини першої статті 40 цього Кодексу",
// "статтями 36, 38 і 39 Кодексу законів про працю України", "частиною другою цієї статті".
// Numbers come from the HTML with superscripts as "^" ("статтями 258-258^5"), so "-" between numbers
// is always a range. Only references whose act is named (this act or another act we check) are kept;
// a bare "статті 40" with no act named is counted as unscoped, since it may point anywhere.
import { type No, type Art, parseNo, norm } from "./corpus.ts";
import { ordinalWord, isTens, tensValue } from "./ordinals.ts";
import { ACTS, titleKey } from "./acts.ts";

/** Every checked act by the words naming it, longest first so "кримінального процесуального кодексу" beats "кримінального кодексу". */
const NAMED: [string[], string][] = ACTS.flatMap((a) => a.names.map((n): [string[], string] => [n, a.id])).sort((x, y) => y[0].length - x[0].length);

/** One item of a list: a single number, or a range "258-258^5" (both ends inclusive). */
export type Span = { from: No; to?: No };
/** `part = 0`: the whole article. `point = null`: no point named. */
export type Target = { art: Span; part: No; point: Span | null };
/** `partInside`: the part is strictly inside a part range ("частинами шостою - дев'ятою" → 7, 8). */
export type Found = { srcArt: No; line: number; act: string; tgt: Target; quote: string; partInside?: boolean };
export type Scan = { found: Found[]; unscoped: number; external: Map<string, number> };

type Tok = { k: "num"; v: string; at: number } | { k: "word"; v: string; at: number } | { k: "sep"; v: string; at: number };

const tokenize = (s: string): Tok[] =>
  // Brackets are separators too, so a list never runs across one: in "статтями 41 (крім пункту 5 частини першої) та
  // статтею 45" the bracket's point belongs to art. 41, not to art. 45 (audit 21).
  [...s.matchAll(/(\d+(?:\^[\d.]+)?)|(qtitle\d+|[\p{L}']+)|(\s?[-–—]\s?|,|[()])/gu)].map((m) =>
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
    // Old texts write 9¹ as "9-1": a "range" that runs down from a plain number is a superscript.
    if (range && out.length && !no.s && !out.at(-1)!.from.s && !out.at(-1)!.to && no.n < out.at(-1)!.from.n && t[i - 1]?.v === "-") out.at(-1)!.from = { n: out.at(-1)!.from.n, s: no.n };
    else if (range && out.length) out.at(-1)!.to = no;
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
    let no: No | undefined = v === undefined ? undefined : { n: v, s: 0 };
    if (no === undefined && w?.k === "num") { no = parseNo(w.v); i++; } // "частини 4^1"
    if (no === undefined) break;
    // Old texts write 9¹ as "9-1": a "range" that runs down from a plain number is a superscript.
    if (range && out.length && !no.s && !out.at(-1)!.from.s && !out.at(-1)!.to && no.n < out.at(-1)!.from.n && t[i - 1]?.v === "-") out.at(-1)!.from = { n: out.at(-1)!.from.n, s: no.n };
    else if (range && out.length) out.at(-1)!.to = no;
    else out.push({ from: no });
    const sep = t[i];
    if (sep && (LIST.has(sep.v) || RANGE.has(sep.v))) { range = RANGE.has(sep.v); i++; } else break;
  }
  return [out, i];
}

const startsWords = (t: Tok[], i: number, ws: string[]) => ws.every((w, k) => t[i + k]?.k === "word" && t[i + k]!.v === w);

/** Which act the words at i name. `self` is this act's own "цього Кодексу/Закону". */
function tail(t: Tok[], i: number, selfWords: string[][], quoted: string[], titles: Map<string, string>): { act: string | "self" | "external" | null; label?: string } {
  if (selfWords.some((ws) => startsWords(t, i, ws))) return { act: "self" };
  // "Кримінального кодексу УРСР 1960 року", "Цивільного кодексу Української РСР": the Soviet-era code of that name.
  for (const [ws, id] of NAMED) if (startsWords(t, i, ws)) return /^(урср|усрр|рсфср|української)$/.test(t[i + ws.length]?.v ?? "") ? { act: "external", label: "кодексу урср" } : { act: id };
  // Закону України "Про відпустки": a law named by its quoted title.
  const q = startsWords(t, i, ["закону", "україни"]) ? t[i + 2] : startsWords(t, i, ["закону"]) ? t[i + 1] : undefined;
  const qi = q?.k === "word" ? q.v.match(/^qtitle(\d+)$/)?.[1] : undefined;
  if (qi !== undefined) {
    const id = titles.get(titleKey(quoted[Number(qi)]!));
    return id ? { act: id } : { act: "external", label: "закону (не в реєстрі чинних)" };
  }
  // "Законом", "Податкового кодексу" etc.: an act outside the set we check.
  const a = t[i], b = t[i + 1];
  if (a?.k === "word" && b?.k === "word" && (b.v === "кодексу" || a.v === "закону" || a.v === "кодексу" || a.v === "постанови" || a.v === "указу"))
    return { act: "external", label: `${a.v} ${b.v}` };
  return { act: null };
}

const PENDING = "?";
/** Act words that name an act on their own ("Законом", "кодексу"), as opposed to "законодавства", "незаконне". */
const ACT_WORD = new Set(["закон", "закону", "законом", "законі", "законів", "законах", "законами", "законам", "основ", "основах"]);

/** Text between two references that is only list material: separators, part/point/article words, ordinals,
 * numbers, and whole brackets ("(умисне вбивство)"). */
function listGap(gap: string): boolean {
  let s = gap;
  for (let k = 0; k < 3; k++) s = s.replace(/\([^()]*\)/g, " ");
  if (/[()";:.]/.test(s)) return false;
  return tokenize(s).every((w) => w.k !== "word" || LIST.has(w.v) || RANGE.has(w.v) || w.v === "також" || w.v === "а" ||
    /^(частин|пункт|підпункт|абзац|статт|стат)/.test(w.v) || ordinalWord(w.v) !== undefined || isTens(w.v));
}

/** Scan one article for references. `selfAct` resolves "цього Кодексу"; "цієї статті" resolves to the article itself; `bare` see below. */
export function scanArticle(art: Art, selfAct: string, selfWords: string[][], titles: Map<string, string> = new Map(), bare = false, listTail = bare): Scan {
  const found: Found[] = [];
  let unscoped = 0;
  const external = new Map<string, number>();
  art.lines.forEach((raw, idx) => {
    if (idx === 0) return;
    // Editorial notes in braces cite amending laws, not provisions in force; quotes may hold other acts' words.
    // Quoted text becomes one placeholder word ("qtitle0"), so a law's title can name the act it cites.
    const quoted: string[] = [];
    const text = norm(raw).replace(/\{[^}]*\}/g, " ").replace(/"([^"]*)"/g, (_m, q: string) => ` qtitle${quoted.push(q) - 1} `);
    const t = tokenize(text);
    // In a list of other acts' provisions ("24) частини п'ятої статті 48 Гірничого закону … та частини шостої
    // цієї статті"), "цієї статті" is the article just named, not this one. Only list items that open with a
    // citation are such lists; in prose ("… статті 24 КЗпП … частин другої - шостої цієї статті") it is this one.
    const citeList = /^(?:\d+(?:\^\d+)?\)\s*)?(?:абзац|пункт|підпункт|частин|статт)/.test(raw.trim());
    let otherArt = false;
    // With `bare` (codes only), a reference with no act named ("статті 12") means this act when the paragraph
    // names no act at all: in the KPK, lists of bare numbers name the Criminal Code at the end of the sentence.
    // Whole act words only ("законодавства", "незаконне", "порядку" are not acts), self names ("цим Кодексом") removed.
    // Laws are left out: their bare references sit in amendment lists whose act is named paragraphs earlier.
    const namesNoAct = bare && !tokenize(text.toLowerCase().replace(/(?:цього|цим|цей|цьому|цієї|цією)\s+(?:кодекс|закон|конституці)\S*/g, " "))
      .some((w) => w.k === "word" && (ACT_WORD.has(w.v) || /^(кодекс|конституці|регламент|угод|договор|конвенці|указ|qtitle)/.test(w.v)));
    // With `listTail`, a bare reference followed, across list material only, by one that names its act takes that
    // act: "частиною першою статті 130, статтею 161^1 (…) і статтею 173^2 Кримінального кодексу України".
    const pending: { start: number; end: number; found: Found[] }[] = [];
    const settle = (at: number, act: string | null) => {
      let cur = at;
      while (pending.length) {
        const g = pending.at(-1)!;
        if (!listGap(text.slice(g.end, cur))) break;
        pending.pop();
        unscoped--;
        if (act) found.push(...g.found.map((f) => ({ ...f, act })));
        cur = g.start;
      }
      pending.length = 0;
    };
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
      let singular = false;
      if (startsWords(t, j, ["цієї", "статті"])) {
        if (citeList && otherArt) { unscoped++; i = j + 1; continue; }
        arts = [{ from: art.no }];
        act = selfAct;
        j += 2;
      } else if (t[j]?.k === "word" && /^статт/.test(t[j]!.v)) {
        // "частина четверта статті 185^3, 185^10, 191": singular "статті" with a list is part 4 of 185³ and the
        // other articles whole; plural "статей 5, 6" would mean the part of each.
        singular = t[j]!.v !== "статей" && t[j]!.v !== "статтях" && t[j]!.v !== "статтями";
        const [l, k] = numList(t, j + 1);
        if (!l.length) { i = j; continue; }
        arts = l;
        const tl = tail(t, k, selfWords, quoted, titles);
        if (tl.act !== "self") otherArt = true;
        if (tl.act === "self") act = selfAct;
        else if (tl.act === "external") { if (listTail) settle(t[start]!.at, null); external.set(tl.label!, (external.get(tl.label!) ?? 0) + 1); i = k; continue; }
        else if (tl.act === null && !namesNoAct && !listTail) { unscoped++; i = k; continue; }
        else if (tl.act === null && !namesNoAct) { unscoped++; act = PENDING; }
        else if (tl.act === null) act = selfAct;
        else act = tl.act;
        j = k;
      } else { i = Math.max(i, j - 1); continue; }
      const quote = text.slice(t[start]!.at, (t[j]?.at ?? text.length)).trim().slice(0, 160);
      // A part range ("частинами шостою - дев'ятою") is expanded here: parts are plain numbers.
      const partNos: { no: No; inside?: boolean }[] = parts.length
        ? parts.flatMap((p) => (p.to ? Array.from({ length: Math.max(0, p.to.n - p.from.n) + 1 }, (_, k) => ({ no: { n: p.from.n + k, s: 0 }, inside: k > 0 && p.from.n + k < p.to!.n })) : [{ no: p.from }]))
        : [{ no: { n: 0, s: 0 } }];
      const here: Found[] = [];
      for (const [ai, a] of arts.entries())
        for (const p of singular && ai > 0 && (parts.length || points.length) ? [{ no: { n: 0, s: 0 } }] : partNos)
          for (const q of points.length && !(singular && ai > 0) ? points : [null])
            here.push({ srcArt: art.no, line: idx + 1, act: act!, tgt: { art: a, part: p.no, point: q }, quote, ...(p.inside ? { partInside: true } : {}) });
      if (act === PENDING) pending.push({ start: t[start]!.at, end: t[j]?.at ?? text.length, found: here });
      else { if (listTail) settle(t[start]!.at, act); found.push(...here); }
      i = j - 1;
    }
  });
  return { found, unscoped, external };
}
