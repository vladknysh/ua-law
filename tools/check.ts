// The reference check shared by gen.ts (codes and laws) and secrefs.ts (Cabinet resolutions): split a
// reference into concrete targets and check each against the target act's parsed structure.
import { type Art, type No, ord, sameNo } from "./corpus.ts";
import { type Found } from "./refs.ts";
import { readArchived, readArchivedOld } from "./html.ts";

export type Fault = "noArticle" | "articleRepealed" | "noPart" | "partRepealed" | "noPoint" | "pointRepealed";
/** A concrete target, as Lean sees it: one article, optionally one part and one point. */
export type One = { art: No; part: No; point: No | null };
export type Ref1 = Omit<Found, "tgt"> & { tgt: One; range?: "end" | "inside" };

/** Mirror of `UaLaw.check` in Core.lean. Lean re-checks every answer, so a mismatch fails the build. */
export function check(arts: Art[], t: One): Fault | null {
  const a = arts.find((x) => sameNo(x.no, t.art));
  if (!a) return "noArticle";
  if (a.excluded) return "articleRepealed";
  const has = (pts: No[], x: No) => pts.some((p) => sameNo(p, x));
  const pointFault = (ps: Art["parts"], x: No): Fault => (ps.some((p) => has(p.gone.map((g) => g.no), x)) ? "pointRepealed" : "noPoint");
  // Older laws call numbered paragraphs "пункти": "пунктом 6 цієї статті" is paragraph "6.".
  if (!t.part.n) return t.point && !a.parts.some((p) => has(p.points, t.point!) || (sameNo(p.no, t.point!) && !p.excluded)) ? pointFault(a.parts, t.point) : null;
  const p = a.parts.find((x) => sameNo(x.no, t.part));
  if (!p) return "noPart";
  if (p.excluded) return "partRepealed";
  return t.point && !has(p.points, t.point) ? pointFault([p], t.point) : null;
}

const key = ord;

/** When an act was restated as a whole ("{Кодекс в редакції Закону № 3404-IV від 08.02.2006}"), as yyyymmdd. A text
 * last edited before that cites the old numbering (the 2000 budget's "статті 90 Лісового кодексу"). */
const restatedCache = new Map<string, string>();
export function restated(nreg: string): string {
  if (!restatedCache.has(nreg)) {
    const src = readArchived(nreg) ?? readArchivedOld(nreg);
    const m = src?.lines.slice(0, 40).map((l) => l.text.match(/^\{(?:Кодекс|Закон|Конституцію)\s+в редакції Закону № \S+ від (\d\d)\.(\d\d)\.(\d{4})/)).find(Boolean);
    restatedCache.set(nreg, m ? `${m[3]}${m[2]}${m[1]}` : "");
  }
  return restatedCache.get(nreg)!;
}

/**
 * Turn a reference with ranges into concrete targets. A range "258-258^5" covers every article that
 * exists between its ends; its two ends are checked as written (a repealed end is a fault, marked
 * `range: "end"`), the articles inside are not (a gap inside a range is normal drafting).
 */
export function concrete(arts: Art[], f: Found): Ref1[] {
  const out: Ref1[] = [];
  const { art, part, point } = f.tgt;
  const artNos: { no: No; range?: "end" | "inside" }[] = art.to
    ? [{ no: art.from, range: "end" }, ...arts.filter((a) => !a.excluded && key(a.no) > key(art.from) && key(a.no) < key(art.to!)).map((a) => ({ no: a.no, range: "inside" as const })), { no: art.to, range: "end" }]
    : [{ no: art.from }];
  for (const { no, range } of artNos) {
    if (!point) { out.push({ ...f, tgt: { art: no, part, point: null }, range }); continue; }
    if (!point.to) { out.push({ ...f, tgt: { art: no, part, point: point.from }, range }); continue; }
    const a = arts.find((x) => sameNo(x.no, no));
    const pts = (a?.parts ?? []).filter((p) => !part.n || sameNo(p.no, part)).flatMap((p) => p.points);
    out.push({ ...f, tgt: { art: no, part, point: point.from }, range: "end" });
    for (const q of pts) if (key(q) > key(point.from) && key(q) < key(point.to)) out.push({ ...f, tgt: { art: no, part, point: q }, range: "inside" });
    out.push({ ...f, tgt: { art: no, part, point: point.to }, range: "end" });
  }
  return out;
}

/** The note that repealed what a reference points at, if any: "{Статтю 147 виключено на підставі Закону № 2275-VIII від 06.02.2018}". */
export function repealNote(arts: Art[], t: One, fault: Fault): string | undefined {
  const a = arts.find((x) => sameNo(x.no, t.art));
  if (fault === "articleRepealed") return a?.lines.find((l) => l.includes("{"));
  const p = a?.parts.find((x) => sameNo(x.no, t.part));
  if (fault === "partRepealed") return p?.note;
  if (fault === "pointRepealed") return (p ? [p] : a?.parts ?? []).flatMap((q) => q.gone).find((g) => t.point && sameNo(g.no, t.point))?.note;
}

