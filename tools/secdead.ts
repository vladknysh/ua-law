// Cabinet resolutions in force that still send the reader to an act no longer in force. The Rada's editors link each
// cited act in the text (<a href="/go/2121-14">), so the target is known exactly; its status comes from the register
// cards (build/all/doc.txt). Links inside editorial notes {…} and in repeal lists are left out. Writes build/secdead.json.
//   node tools/secdead.ts
import { readFileSync, writeFileSync } from "node:fs";
import { cards, plain, secFiles } from "./secfetch.ts";

const ROOT = new URL("../", import.meta.url).pathname;
const byNreg = new Map(cards().map((c) => [c.nreg.toLowerCase(), c]));
const dec = new TextDecoder("windows-1251");
const nazva = new Map(dec.decode(readFileSync(`${ROOT}build/all/doc.txt`)).split("\n").map((l) => l.split("\t")).map((f) => [f[0]!, f[2] ?? ""]));
// When a document lost force: the register's status card has no date here, so the link graph's repeal relation is not
// used; the status alone decides.
// A title also carried by an act in force passed to a successor ("Про Кабінет Міністрів України": 2591-VI, then 794-VII):
// the words still name a live act, only the editors' link is stale.
const key = (t: string) => t.toLowerCase().replace(/[’ʼ'`"«»“”]/g, "").replace(/\s+/g, " ").trim();
const liveTitles = new Set(cards().filter((c) => c.status === 5 || c.status === 8 || c.status === 9).map((c) => key(nazva.get(c.dokid) ?? "")));
const REPEAL = /втратил[аи]? чинність|втрачає чинність|втратили чинність|скасувати|визнати такими|визнати таким|утратил/i;
const AMEND = /замінити|доповнити|виключити|викласти|внести зміни|вносяться|^У (?:пункті|абзаці|підпункті|розпорядженні|постанові|додатку|графі|назві)|^В (?:пункті|абзаці|підпункті|розпорядженні|постанові|додатку|графі|назві)/;
type Hit = { doc: string; where: string; target: string; title: string; status: number; law: boolean; text: string; link: string };
const hits: Hit[] = [];
let links = 0, docs = 0, spent = 0;
for (const file of secFiles()) {
  const nreg = file.slice(0, -5).replace(/_/g, "/");
  // Cabinet acts only (the queue from tools/graphdead.ts brings other issuers).
  const card = byNreg.get(nreg.toLowerCase());
  if (card?.organ !== "2") continue;
  // A resolution for a past period ("Порядок використання у 2007 році коштів", "план на 2004 рік") is spent (audit 11).
  const years = [...(nazva.get(card.dokid) ?? "").matchAll(/(?:на|у|в|до)\s+(?:\d{4}\s*[-–]\s*)?(\d{4})\s+(?:рік|році|роки|року)/g)].map((m) => Number(m[1]));
  if (years.length && Math.max(...years) < new Date().getFullYear()) { spent++; continue; }
  docs++;
  const html = readFileSync(`${ROOT}build/sec/${file}`, "utf8");
  const body = html.slice(html.search(/<body/i));
  let anchor = "";
  let repealList = false;
  for (const m of body.matchAll(/<p\b[^>]*>([\s\S]*?)<\/p>/gi)) {
    const inner = m[1]!;
    anchor = inner.match(/<a name="?(n\d+)"?/)?.[1] ?? anchor;
    const text = plain(inner.replace(/<[^>]+>/g, "").replace(/&nbsp;/g, " ").replace(/\s+/g, " ").trim());
    // A heading or sentence announcing a repeal list ("ПЕРЕЛІК постанов …, що втратили чинність") covers what follows
    // until the next heading-like line; the sentence itself covers its own links.
    if (/^ПЕРЕЛІК|^ЗМІНИ|^Перелік|^Зміни/.test(text)) repealList = REPEAL.test(text);
    if (/^(ЗАТВЕРДЖЕНО|ПОРЯДОК|ПОЛОЖЕННЯ|ІНСТРУКЦІЯ|ПРАВИЛА)\b/.test(text)) repealList = false;
    for (const a of inner.matchAll(/<a href="\/go\/([^"]+)"[^>]*>([\s\S]*?)<\/a>/gi)) {
      links++;
      const target = decodeURIComponent(a[1]!).toLowerCase();
      const c = byNreg.get(target);
      if (!c || c.status !== 1 || liveTitles.has(key(nazva.get(c.dokid) ?? ""))) continue;
      const before = inner.slice(0, a.index).replace(/<[^>]+>/g, "");
      const inNote = (before.match(/\{/g)?.length ?? 0) > (before.match(/\}/g)?.length ?? 0);
      // Amendment instructions ("У пункті 6 … слова … замінити словами …") and edition marks ("у редакції постанови
      // … № 351") name the amending or amended act as history, not as law to apply.
      const around = text.slice(0, 400);
      if (inNote || repealList || REPEAL.test(text) || AMEND.test(around) || /(?:у|в) редакції/.test(before.slice(-80))) continue;
      hits.push({ doc: nreg, where: anchor, target: c.nreg, title: nazva.get(c.dokid) ?? "", status: c.status, law: c.types.includes("1"), link: a[2]!.replace(/<[^>]+>/g, ""), text: text.slice(0, 300) });
    }
  }
}
writeFileSync(`${ROOT}build/secdead.json`, JSON.stringify({ docs, spent, links, hits }, null, 1));
console.log(`${docs} resolutions (${spent} for a past period skipped), ${links} links in their text, ${hits.length} to acts no longer in force (outside notes and repeal lists), ${hits.filter((h) => h.law).length} of them to laws`);
