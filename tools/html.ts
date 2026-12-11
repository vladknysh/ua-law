// Reads an act from the Rada's bulk archive (data.rada.gov.ua/ogd/zak/perv/text/texts.zip, unpacked in
// build/ogd/texts/). Unlike the plain text, the HTML keeps superscripts: they are spans whose CSS class has
// `vertical-align:super`. We write them as "^": article 297¹ becomes "297^1", 96¹⁰⁻¹ becomes "96^10.1".
// Every paragraph carries a stable anchor (`<a name="n7213">`), linkable as zakon.rada.gov.ua/laws/show/<nreg>#n7213.
import { existsSync, readFileSync } from "node:fs";

const OGD = new URL("../build/ogd/", import.meta.url).pathname;

export type Line = { text: string; anchor: string };

const ENTITIES: Record<string, string> = { nbsp: " ", quot: '"', amp: "&", lt: "<", gt: ">", laquo: "«", raquo: "»", ndash: "–", mdash: "—", rsquo: "'", lsquo: "'", apos: "'" };
const decode = (s: string) =>
  s.replace(/&(#\d+|#x[0-9a-f]+|\w+);/gi, (m, e: string) =>
    e[0] === "#" ? String.fromCodePoint(e[1] === "x" || e[1] === "X" ? parseInt(e.slice(2), 16) : Number(e.slice(1))) : ENTITIES[e.toLowerCase()] ?? m);

/** Paragraphs of an act as text lines with "^" superscripts, each with its anchor. */
export function htmlToLines(html: string): Line[] {
  const sup = new Set<string>();
  // Only the <style> blocks: scanning the body for "selector{…}" backtracks quadratically on long laws.
  const css = [...html.matchAll(/<style[^>]*>([\s\S]*?)<\/style>/gi)].map((m) => m[1]!).join("\n");
  for (const m of css.matchAll(/([^{}]+)\{([^}]*)\}/g))
    if (/vertical-align:\s*super/.test(m[2]!)) for (const c of m[1]!.matchAll(/\.(rvts\d+)/g)) sup.add(c[1]!);
  const body = html.slice(html.search(/<body/i));
  const out: Line[] = [];
  for (const m of body.matchAll(/<p\b[^>]*>([\s\S]*?)<\/p>/gi)) {
    let inner = m[1]!;
    const anchor = inner.match(/<a name="?(n\d+)"?/)?.[1] ?? "";
    // The Rada hides a hyphen before each superscript (`<span style="font-size:0px">-</span>`): drop it.
    inner = inner.replace(/<span style="font-size:\s*0px">[^<]*<\/span>/gi, "");
    // Superscripts: innermost spans first; links that are themselves superscript too.
    inner = inner.replace(/<(span|a)\b[^>]*class="?(rvts\d+)"?[^>]*>([^<]*)<\/\1>/gi, (all, _t, cls: string, txt: string) =>
      sup.has(cls) ? `^${txt.trim().replace(/-/g, ".")}` : all);
    const text = decode(inner.replace(/<[^>]+>/g, "")).replace(/[ \t\r\n]+/g, " ").replace(/\s+\^/g, "^").trim();
    if (text) out.push({ text, anchor });
  }
  return out;
}

type TextRow = { dokid: string; file: string; format: string; nreg: string; datred: string };
let index: Map<string, TextRow> | undefined;

/** The archive's index: register number → file, format (2 = HTML5 UTF-8, 1 = old cp1251 <pre>) and edition date. */
export function textIndex(): Map<string, TextRow> {
  if (index) return index;
  const [head, ...rows] = readFileSync(`${OGD}texts.csv`, "utf8").trim().split("\n");
  const cols = head!.split(",");
  index = new Map(rows.map((r) => {
    const v = r.split(",");
    const o = Object.fromEntries(cols.map((c, i) => [c, v[i] ?? ""])) as TextRow;
    return [o.nreg, o];
  }));
  return index;
}

/** Lines of one act from the archive, or undefined when it isn't there in the HTML5 format. */
export function readArchived(nreg: string): { lines: Line[]; datred: string } | undefined {
  const row = textIndex().get(nreg);
  if (!row || row.format !== "2" || !existsSync(`${OGD}texts/${row.file}`)) return undefined;
  const buf = readFileSync(`${OGD}texts/${row.file}`);
  // texts.csv says format 2 is UTF-8, but 627 of its files are cp1251 (Law 602-IV, the 2012 budget, …).
  const html = new TextDecoder(utf8(buf) ? "utf-8" : "windows-1251").decode(buf);
  const lines = htmlToLines(html);
  // A few are the old <br> layout with no <p> at all (Law 602-IV on the anthem).
  return { lines: lines.length ? lines : brLines(html), datred: row.datred };
}

const utf8 = (buf: Uint8Array) => { try { new TextDecoder("utf-8", { fatal: true }).decode(buf); return true; } catch { return false; } };

/**
 * The archive's old format (format 1): cp1251, one <pre> of hard-wrapped lines ending in <br>,
 * a paragraph starting at an indented line. No anchors (`where` is "p<n>", the paragraph's ordinal)
 * and no superscripts, so numbers are flattened as in the TXT.
 */
export function readArchivedOld(nreg: string): { lines: Line[]; datred: string } | undefined {
  const row = textIndex().get(nreg);
  if (!row || row.format !== "1" || !existsSync(`${OGD}texts/${row.file}`)) return undefined;
  // And the reverse: a few format-1 files are UTF-8 (Law 2278-VI).
  const buf = readFileSync(`${OGD}texts/${row.file}`);
  const lines = brLines(new TextDecoder(utf8(buf) ? "utf-8" : "windows-1251").decode(buf));
  // This layout writes editorial notes in parentheses: "( Пункт 30 статті 12 виключено на підставі Закону N … )".
  // Rewritten as the braces the newer layout uses, so repeals and Constitutional Court rulings are read the same way.
  // A note can also open the heading's paragraph: "( Положення статті 32 … неконституційними … ) Стаття 32. …".
  const out = lines.flatMap((l): Line[] => {
    const m = l.text.match(/^\(\s*(.*?)\s*\)(?:\s+(Стаття \d.*))?$/);
    if (!m || !OLD_NOTE.test(m[1]!)) return [l];
    return [{ ...l, text: `{${m[1]}}` }, ...(m[2] ? [{ ...l, text: m[2] }] : [])];
  });
  return { lines: out, datred: row.datred };
}

const OLD_NOTE = /виключено|втратил?и? чинність|втрачає чинність|неконституційн|зупинено|в редакції|із змінами|доповнено/;

function brLines(raw: string): Line[] {
  const paras: string[] = [];
  for (const l of raw.split(/<br>\n?|\n/i)) {
    const text = decode(l.replace(/<[^>]+>/g, ""));
    if (/^\s{3,}\S/.test(text) || !paras.length) paras.push(text.trim());
    else paras[paras.length - 1] += " " + text.trim();
  }
  return paras.map((t) => t.replace(/\s+/g, " ").trim()).filter(Boolean).map((text, i) => ({ text, anchor: `p${i + 1}` }));
}
