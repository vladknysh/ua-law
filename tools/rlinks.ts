// The Rada's hyperlinks inside an act's HTML, by paragraph anchor: for "<a name="n65"></a> … <a href=
// "…/laws/show/2456-17#n2878">пунктом 4</a> …", anchor n65 → [{ nreg: "2456-17", text: "пунктом 4" }]. Links within
// the same act use ".../laws/show/4651-17/paran617".
// The editors link a reference to the act it means, which makes these links ground truth for act resolution.
import { readFileSync } from "node:fs";
import { textIndex } from "./html.ts";

const OGD = new URL("../build/ogd/texts/", import.meta.url).pathname;
const utf8 = new TextDecoder("utf-8", { fatal: true }), cp1251 = new TextDecoder("windows-1251");
export type RLink = { nreg: string; text: string };

export function linksByAnchor(nreg: string): Map<string, RLink[]> {
  const out = new Map<string, RLink[]>();
  const row = textIndex().get(nreg);
  if (!row || row.format !== "2") return out;
  const buf = readFileSync(OGD + row.file);
  let html: string;
  try { html = utf8.decode(buf); } catch { html = cp1251.decode(buf); }
  let anchor = "";
  for (const m of html.matchAll(/<a name="?(n\d+)"?|href="https?:\/\/zakon\.rada\.gov\.ua\/laws\/show\/([^"#]+?)(?:\/paran\d+)?(?:#n\d+)?"[^>]*>((?:(?!<\/a>).){0,120})<\/a>/gs)) {
    if (m[1]) { anchor = m[1]; continue; }
    const text = m[3]!.replace(/<span style="font-size:0px">-<\/span>/g, "").replace(/<[^>]+>/g, "").replace(/\s+/g, " ").trim();
    out.set(anchor, [...(out.get(anchor) ?? []), { nreg: decodeURIComponent(m[2]!), text }]);
  }
  return out;
}
