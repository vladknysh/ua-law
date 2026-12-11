import { readFileSync, existsSync } from "node:fs";

// The acts we check, with their Rada register number and the words that name them in the genitive
// ("статті 5 Кримінального кодексу України"). Order of `names` matters only for overlapping prefixes:
// longest first is handled by sorting in names().

export type ActSpec = {
  id: string;        // our slug, also the Lean module name
  rada: string;      // register number on zakon.rada.gov.ua / data.rada.gov.ua
  title: string;
  titled: boolean;   // article headings carry a title (codes) or the first part (the Constitution)
  self: string[][];  // how the act names itself: "цього Кодексу"
  names: string[][]; // how other acts name it
};

const code = (id: string, rada: string, title: string, ...names: string[]): ActSpec => ({
  id, rada, title, titled: true, self: [["цього", "кодексу"]], names: names.map((n) => n.split(" ")),
});

export const ACTS: ActSpec[] = [
  { id: "Konstytutsiia", rada: "254к/96-вр", title: "Конституція України", titled: false, self: [["цієї", "конституції"]], names: [["конституції", "україни"]] },
  code("KZpP", "322-08", "Кодекс законів про працю України", "кодексу законів про працю"),
  code("TsK", "435-15", "Цивільний кодекс України", "цивільного кодексу"),
  code("KK", "2341-14", "Кримінальний кодекс України", "кримінального кодексу"),
  code("KPK", "4651-17", "Кримінальний процесуальний кодекс України", "кримінального процесуального кодексу"),
  code("TsPK", "1618-15", "Цивільний процесуальний кодекс України", "цивільного процесуального кодексу"),
  code("HPK", "1798-12", "Господарський процесуальний кодекс України", "господарського процесуального кодексу"),
  code("KAS", "2747-15", "Кодекс адміністративного судочинства України", "кодексу адміністративного судочинства"),
  // 80731-10 is an edition frozen in 2017 ("Текст Кодексу, що містить редакції після 07.05.2017 див. 8073-Х").
  code("KUpAP", "8073-10", "Кодекс України про адміністративні правопорушення", "кодексу україни про адміністративні правопорушення"),
  code("SK", "2947-14", "Сімейний кодекс України", "сімейного кодексу"),
  code("ZK", "2768-14", "Земельний кодекс України", "земельного кодексу"),
  code("MK", "4495-17", "Митний кодекс України", "митного кодексу"),
  code("BK", "2456-17", "Бюджетний кодекс України", "бюджетного кодексу"),
  code("ZhK", "5464-10", "Житловий кодекс України", "житлового кодексу"),
  code("KVK", "1129-15", "Кримінально-виконавчий кодекс України", "кримінально виконавчого кодексу"),
  code("VK", "213/95-вр", "Водний кодекс України", "водного кодексу"),
  code("LK", "3852-12", "Лісовий кодекс України", "лісового кодексу"),
  code("KpN", "132/94-вр", "Кодекс України про надра", "кодексу україни про надра"),
  code("PK", "3393-17", "Повітряний кодекс України", "повітряного кодексу"),
  code("KTM", "176/95-вр", "Кодекс торговельного мореплавства України", "кодексу торговельного мореплавства"),
  code("VyK", "396-20", "Виборчий кодекс України", "виборчого кодексу"),
  code("KTsZ", "5403-17", "Кодекс цивільного захисту України", "кодексу цивільного захисту"),
  code("KPB", "2597-19", "Кодекс України з процедур банкрутства", "кодексу україни з процедур банкрутства"),
];

/**
 * Every law in force from the Rada's register of primary acts (build/ogd/cards.csv: status 5 = in force,
 * types contains 1 = law), ratifications included: the register is what other countries' projects count.
 * Codes already in ACTS are left out. Laws are named by their quoted title: Закону України "Про відпустки".
 */
export type LawSpec = ActSpec & { titleKey: string };

/** Quotes and apostrophes vary; compare titles in one form. */
export const titleKey = (t: string) => t.toLowerCase().replace(/[’ʼ`]/g, "'").replace(/["«»“”„]/g, "").replace(/\s+/g, " ").trim();

function parseCsv(text: string): Record<string, string>[] {
  const rows: string[][] = [];
  let row: string[] = [], cell = "", q = false;
  for (let i = 0; i < text.length; i++) {
    const c = text[i]!;
    if (q) {
      if (c === '"' && text[i + 1] === '"') { cell += '"'; i++; }
      else if (c === '"') q = false;
      else cell += c;
    } else if (c === '"') q = true;
    else if (c === ",") { row.push(cell); cell = ""; }
    else if (c === "\n") { row.push(cell.replace(/\r$/, "")); rows.push(row); row = []; cell = ""; }
    else cell += c;
  }
  if (cell || row.length) { row.push(cell); rows.push(row); }
  const [head, ...rest] = rows;
  return rest.map((r) => Object.fromEntries(head!.map((h, i) => [h, r[i] ?? ""])));
}

export function laws(): LawSpec[] {
  const file = new URL("../build/ogd/cards.csv", import.meta.url).pathname;
  if (!existsSync(file)) return [];
  const codes = new Set(ACTS.map((a) => a.rada));
  return parseCsv(readFileSync(file, "utf8"))
    .filter((r) => r.status === "5" && r.types!.split("|").includes("1") && !codes.has(r.nreg!))
    .map((r) => ({
      id: `L${r.dokid}`, rada: r.nreg!, title: `Закон України "${r.nazva}"`, titled: true,
      self: [["цього", "закону"]], names: [], titleKey: titleKey(r.nazva!),
    }));
}

/** Adoption date (yyyymmdd) by register number, from the register's cards. */
export function adopted(): Map<string, string> {
  const file = new URL("../build/ogd/cards.csv", import.meta.url).pathname;
  if (!existsSync(file)) return new Map();
  return new Map(parseCsv(readFileSync(file, "utf8")).map((r) => [r.nreg!, r.orgdat!]));
}

/** Register numbers as acts cite them ("2469-IX"), by register number ("2469-20"), in one spelling (Latin letters). */
export const actNo = (s: string) => s.toUpperCase().replace(/І/g, "I").replace(/Х/g, "X").replace(/В/g, "B").replace(/Р/g, "P").replace(/\s+/g, "");
export function orgnums(): Map<string, string> {
  const file = new URL("../build/ogd/cards.csv", import.meta.url).pathname;
  if (!existsSync(file)) return new Map();
  return new Map(parseCsv(readFileSync(file, "utf8")).map((r) => [r.nreg!, actNo(r.orgnum!.split("|")[0]!)]));
}

/** Titles of laws no longer in force. A law in force with the same title is a successor ("Про акціонерні товариства":
 * 514-VI until 2023, then 2465-IX); a text citing that title by article may mean either. */
export function deadTitles(): Set<string> {
  const file = new URL("../build/ogd/cards.csv", import.meta.url).pathname;
  if (!existsSync(file)) return new Set();
  return new Set(parseCsv(readFileSync(file, "utf8")).filter((r) => r.status === "1" && r.types!.split("|").includes("1")).map((r) => titleKey(r.nazva!)));
}
