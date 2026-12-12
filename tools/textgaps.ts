// Four of Lexifina's categories we had not measured, over every act in force (codes and laws, build/ogd):
//   D2 an amount in a replaced currency (карбованці, крб., рублі): operative or descriptive.
//   B3 a rule that applies "тимчасово, до <date>" / "протягом <year> року" with the date past, still worded as in force.
//      `restated` marks the strict B3 (dead on arrival): the paragraph was restated or added by a law adopted after its
//      own end date.
//   E4 a one-off transitional task ("Кабінету Міністрів України до 1 січня 2015 року привести …") whose deadline passed.
//   E5 garbled text: a doubled word, an unclosed "(" or "«", a "{" note never closed, a note glued onto the operative
//      paragraph, a paragraph ending mid-word, a list point with no text.
// Today is fixed at 2026-12-12 so the counts don't drift between runs; pass --today=YYYY-MM-DD to move it.
// Hand verdicts (D2 and the doubled words, the two sets small enough to read whole) live in textgaps-review.json.
// Writes build/textgaps.json. Notes, precision and the strongest hits: docs/textgaps-notes.md.
//   node tools/textgaps.ts
import { readFileSync, writeFileSync } from "node:fs";
import { ACTS, adopted, laws } from "./acts.ts";
import { readArchived, readArchivedOld, type Line } from "./html.ts";

const TODAY = process.argv.find((a) => a.startsWith("--today="))?.slice(8) ?? "2026-12-12";
const today = Date.parse(TODAY);

type Category = "D2" | "B3" | "E4" | "E5";
type Hit = {
  cat: Category; kind: string; rada: string; title: string; where: string; quote: string;
  end?: string;      // B3/E4: the past end date or deadline (yyyy-mm-dd)
  restated?: string; // B3: the restating law adopted after `end` ("4495-VI of 2012-03-13")
  score?: number;    // E4: how much the spent task still binds someone (higher first)
  verdict?: string; why?: string; // hand review, where there is one
};

const MONTHS = ["січня", "лютого", "березня", "квітня", "травня", "червня", "липня", "серпня", "вересня", "жовтня", "листопада", "грудня"];
const DATE = String.raw`(\d{1,2})\s+(${MONTHS.join("|")})\s+(\d{4})\s+(?:року|р\.)`;
const dateOf = (d: string, m: string, y: string) => Date.UTC(+y, MONTHS.indexOf(m), +d);
const iso = (t: number) => new Date(t).toISOString().slice(0, 10);
const yearEnd = (y: string) => Date.UTC(+y, 11, 31);

// Budget laws for past years are spent as a whole (flagged elsewhere); programmes and ratifications describe, not rule.
const SPENT_ACT = /бюджет України на (19|20)\d\d|Державного бюджету|Програм|ратифікаці|приєднання|прийняття (Статуту|Угоди|Конвенції)/i;
// An amendment instruction quotes text it changes or inserts: not the act's own rule.
const AMENDING = /^["“„]|замінити|слова\s+["“„]|викласти в такій редакції|доповнити\s+(?:статтею|пунктом|частиною|абзацом|підпунктом|словами)|виключити/;
const COMMENCE = /набира(є|ють) чинності|вводиться в дію/;

// D2. A Soviet rouble ("1986-1990 роках … 3,0 тис. карбованців") or a karbovanets amount. Russian and Belarusian
// roubles today are foreign currencies, not replaced ones.
const CURRENCY = /(?<![\p{L}])карбован\p{L}*|(?<![\p{L}])крб\.?(?![\p{L}])|(?<![\p{L}])рубл(?:ів|я|ь|ями|ях|і|ю|ем)(?![\p{L}])/u;
const FOREIGN_ROUBLE = /(російськ|білоруськ)\p{L}*\s+рубл/u;

// B3. The scope of a rule: "Тимчасово, до <date>", "до <date> включно, <verb>", "протягом <year> року <verb>".
const OPERATIVE = String.raw`(?:не\s+)?(?:застосову\p{L}+|звільня\p{L}+|звільнен\p{L}*|ді(?:є|ють)|встановлю\p{L}+|ма(?:є|ють)\s+право|дозволя\p{L}+|здійсню\p{L}+|нарахову\p{L}+|оподатковую\p{L}+|стягу\p{L}+|сплачу\p{L}+|зупиня\p{L}+|зупинен\p{L}*|проводя\p{L}+|продовжу\p{L}+|вважа\p{L}+|виплачу\p{L}+|нада(?:є|ють)ся|призначає\p{L}+|підляга\p{L}+|мож(?:е|уть)|допуска\p{L}+|забороня\p{L}+|розпочина\p{L}+|відновити|установити|встановити)`;
const TEMP = new RegExp(String.raw`тимчасово,?\s+(?:до|по)\s+${DATE}`, "giu");
const UNTIL_VERB = new RegExp(String.raw`(?<![\p{L}])(?:до|по)\s+${DATE}(?:\s*\(?включно\)?)?,?\s+(?:\S+\s+){0,2}?${OPERATIVE}(?![\p{L}])`, "giu");
const DURING_VERB = new RegExp(String.raw`(?<![\p{L}])протягом\s+(\d{4})\s+року,?\s+(?:\S+\s+){0,2}?${OPERATIVE}(?![\p{L}])`, "giu");
// A participle or past-tense verb just before the date: "складених до", "що здійснювала … до", "надана … до".
const RETRO = /(?<![\p{L}])\p{L}{2,}(?:(?:[еаяє]н|[иія]т)(?:і|их|ий|а|е|ого|ої|ому|им|ими|ою)|(?:[аяи]в|ла|ли|ло|вся|лася|лися|лось))(?![\p{L}])/u;
// "з 1 січня 2024 року по 31 грудня 2024 року - 31 рік": a row of a ladder (tools/periods.ts), still applied to the
// people it names. Not spent.
const RANGE_BEFORE = new RegExp(String.raw`з\s+${DATE}\s*$`, "iu");

// E4. A task the act sets once: an infinitive addressed to someone, with a dated deadline.
const TASK = /(?<![\p{L}])(забезпечити|розробити|подати|привести|затвердити|прийняти|вжити|створити|утворити|провести|підготувати|переглянути|внести|здійснити|завершити|опублікувати|передати|ліквідувати|сформувати|перереєструвати|отримати|пройти|укласти|погодити|реорганізувати|інвентаризувати|оформити|переоформити|запровадити|вирішити|надати|визначити|розмістити)(?![\p{L}])/u;
const DEADLINE = new RegExp(String.raw`(?<![\p{L}])(?:до|не пізніше)\s+${DATE}|(?<![\p{L}])протягом\s+(\d{4})\s+року|(?<![\p{L}])у\s+(\d{4})\s+році`, "giu");
// "Кабінету Міністрів України у тримісячний строк з дня набрання чинності цим Законом …": a term counted from the act's
// own commencement. Only terms up to two years, in acts adopted at least four years ago, so even a delayed
// commencement has run out; and only paragraphs no later law added or restated ("цим Законом" would then be unclear).
const RELATIVE = /(?:у|в)\s+(\S+?)\s*(?:місячний|денний|річний)\s+строк\s+з\s+дня\s+набрання\s+чинності\s+цим\s+(?:Законом|Кодексом)|протягом\s+(\S+)\s+(?:місяц|днів|дн|рок)\S*\s+з\s+дня\s+набрання\s+чинності\s+цим\s+(?:Законом|Кодексом)/iu;
const LONG_TERM = /^(?:три|чотир|п[’'`]?ят|шест|сем|восьм|дев|десят)\S*$/u; // with "річний"/"років": over two years
const OLD_ENOUGH = Number(TODAY.slice(0, 4)) - 4 + TODAY.slice(5).replace("-", "");
const TRANSITIONAL = /^(?:(?:Розділ|РОЗДІЛ)\s+)?(?:[IVXLCХІ]+\.?\s+)?(?:ПРИКІНЦЕВІ|ПЕРЕХІДНІ|Прикінцеві|Перехідні)(?![\p{L}])/u;
// Someone outside the state who stays bound, and a consequence that still runs.
const PRIVATE = /суб[’'`]єкт\p{L}* господарювання|власник\p{L}*|підприємств\p{L}*|юридичн\p{L}* ос\p{L}+|фізичн\p{L}* ос\p{L}+|громадян\p{L}*|банк\p{L}*|ліцензіат\p{L}*|оператор\p{L}*|учасник\p{L}*|платник\p{L}*|страховик\p{L}*|кредитн\p{L}* спіл\p{L}+|забудовник\p{L}*/u;
const CONSEQUENCE = /анулю\p{L}+|припиня\p{L}+|втрача\p{L}+|вважа\p{L}+ся|позбавля\p{L}+|штраф|не допуска\p{L}+|забороня\p{L}+|підляга\p{L}+ ліквідац/u;

// E5. Words legitimately written twice are judged by hand (textgaps-review.json): "бюджету бюджету Автономної
// Республіки Крим" is two different nouns' cases.
const DOUBLED = /(?<![\p{L}])(\p{Script=Cyrillic}{3,})\s+\1(?![\p{L}])/iu;
const TABLE = /\||-{5}|_{5}/;

const REVIEW: Record<string, { verdict: string; why: string }> =
  JSON.parse(readFileSync(new URL("./textgaps-review.json", import.meta.url), "utf8"));
const keyOf = (h: Pick<Hit, "cat" | "kind" | "rada" | "where">) => `${h.cat} ${h.kind} ${h.rada}#${h.where}`;

/** Count of `ch` in `s`, and of its closing pair. */
const count = (s: string, ch: string) => s.split(ch).length - 1;
/** "(" left open in a paragraph. List markers ("1)", "а)") only add ")", so they can hide an open "(" but never fake one. */
const openParens = (t: string) => count(t, "(") - count(t, ")");

/** Law that restated or added a paragraph, from the note right after it: "{Пункт 9^4 … в редакції Закону № N від D}". */
function restatedBy(lines: Line[], i: number): { law: string; date: number }[] {
  const out: { law: string; date: number }[] = [];
  for (let k = i + 1; k < lines.length && k <= i + 2 && lines[k]!.text.startsWith("{"); k++) {
    const note = lines[k]!.text;
    // Only the clauses that put the words there: "в редакції", "доповнено … згідно із".
    for (const m of note.matchAll(/(?:в редакції|доповнено[^}]*?згідно\s+із)\s+Закон\S*\s+№\s*(\S+)\s+від\s+(\d{2})\.(\d{2})\.(\d{4})/g))
      out.push({ law: `${m[1]} of ${m[4]}-${m[3]}-${m[2]}`, date: Date.UTC(+m[4]!, +m[3]! - 1, +m[2]!) });
  }
  return out;
}

const hits: Hit[] = [];
const freq = new Map<string, number>();
const corpus: { rada: string; title: string; old: boolean; lines: Line[] }[] = [];
for (const spec of [...ACTS, ...laws()]) {
  const fresh = readArchived(spec.rada), src = fresh ?? readArchivedOld(spec.rada);
  if (!src) continue;
  corpus.push({ rada: spec.rada, title: spec.title, old: !fresh, lines: src.lines });
  for (const l of src.lines) for (const w of l.text.toLowerCase().match(/\p{L}[\p{L}’'-]*/gu) ?? []) freq.set(w, (freq.get(w) ?? 0) + 1);
}
// For "ends mid-word": the corpus's words seen at least 3 times, sorted, to find a longer word a stub starts.
const known = [...freq].filter(([, n]) => n >= 3).map(([w]) => w).sort();
const longerThan = (w: string) => {
  let lo = 0, hi = known.length;
  while (lo < hi) { const m = (lo + hi) >> 1; if (known[m]! < w) lo = m + 1; else hi = m; }
  for (const c of known.slice(lo, lo + 2)) if (c !== w && c.startsWith(w)) return c;
  return undefined;
};

const adoptedOn = adopted();
for (const { rada, title, old, lines } of corpus) {
  const spentAct = SPENT_ACT.test(title);
  const add = (h: Omit<Hit, "rada" | "title" | "where" | "quote">, l: Line) => {
    const hit: Hit = { ...h, rada, title, where: l.anchor, quote: l.text.slice(0, 600) };
    // Budget laws for 1992-1996 and programmes: spent or descriptive as a whole, so no row needs reading.
    const r = REVIEW[keyOf(hit)] ?? (hit.kind === "spent-act" ? { verdict: "descriptive", why: "budget law or programme for a past year" } : undefined);
    hits.push(r ? { ...hit, ...r } : hit);
  };
  let transitional = false, depth = 0, noteOpenedAt: Line | undefined;
  lines.forEach((l, i) => {
    const t = l.text;
    if (t.length < 100 && TRANSITIONAL.test(t)) transitional = true;

    // E5 notes. Braces are tracked across paragraphs: a long note ("{У тексті Закону: …}") may span several.
    // Old-format acts have no braces of their own (html.ts writes them), so they are skipped.
    if (!old) {
      const before = depth;
      depth += count(t, "{") - count(t, "}");
      if (before === 0 && depth > 0) noteOpenedAt = l;
      // Still open when an article or a numbered point starts: the note swallowed it.
      if (before > 0 && /^(Стаття\s+\d|\d+(\^\d+)?\.\s+\p{Lu})/u.test(t) && noteOpenedAt) {
        add({ cat: "E5", kind: "note-unclosed" }, noteOpenedAt);
        depth = 0; noteOpenedAt = undefined;
      }
      if (depth < 0) depth = 0;
      // "{…} Невикористана частина …": note and rule in one paragraph. Tools that skip notes lose the rule.
      const tail = t.startsWith("{") ? t.replace(/^(\s*\{[^{}]*\})+\s*/, "") : "";
      if (tail.length >= 20 && !tail.startsWith("{") && /\p{Ll}/u.test(tail) && !/^\(?\s*(Відомості|ВВР)/.test(tail))
        add({ cat: "E5", kind: "note-glued" }, l);
    }
    if (t.startsWith("{")) return;

    // D2: every hit, the review says operative or descriptive.
    if (CURRENCY.test(t) && !FOREIGN_ROUBLE.test(t)) add({ cat: "D2", kind: spentAct ? "spent-act" : "amount" }, l);

    const amending = AMENDING.test(t);
    if (!spentAct && !amending && !COMMENCE.test(t)) {
      // B3.
      // A note glued to the paragraph ("{Тимчасово, … до 1 січня 2021 року, не застосовуються …}") is not its rule.
      const tb = t.replace(/\{[^{}]*\}/g, " ");
      const ends: number[] = [];
      for (const re of [TEMP, UNTIL_VERB]) for (const m of tb.matchAll(re)) {
        const before = tb.slice(0, m.index);
        if (RANGE_BEFORE.test(before)) continue;
        // "накладних, складених до 1 липня 2015 року", "порушення, вчинені … до 31 грудня 2024 року": the date picks
        // past events the rule still governs, it does not end the rule.
        if (re === UNTIL_VERB && RETRO.test(before.split(/\s+/).slice(-7).join(" "))) continue;
        ends.push(dateOf(m[1]!, m[2]!, m[3]!));
      }
      for (const m of tb.matchAll(DURING_VERB)) {
        if (RETRO.test(tb.slice(0, m.index).split(/\s+/).slice(-7).join(" "))) continue;
        ends.push(yearEnd(m[1]!));
      }
      const pastEnds = ends.filter((e) => e < today);
      // A rule with a later end date in the same paragraph ("до 31 грудня 2024 року, а з 1 січня 2025 року до …") is
      // a ladder, not spent; keep only paragraphs whose every scope ended.
      if (pastEnds.length && pastEnds.length === ends.length) {
        const end = Math.max(...pastEnds);
        const late = restatedBy(lines, i).filter((r) => r.date > end).at(-1);
        add({ cat: "B3", kind: late ? "restated-after-end" : "past-end", end: iso(end), ...(late ? { restated: late.law } : {}) }, l);
      } else if (!ends.length && (TASK.test(tb) || /:$/.test(tb)) && RELATIVE.test(tb) && transitional) {
        const m = tb.match(RELATIVE)!, n = (m[1] ?? m[2] ?? "").toLowerCase();
        const years = /річний|рок/.test(m[0]);
        const notes = lines.slice(i + 1, i + 3).filter((x) => x.text.startsWith("{")).map((x) => x.text).join(" ");
        if ((adoptedOn.get(rada) ?? "99999999") <= OLD_ENOUGH && !(years && (LONG_TERM.test(n) || (/^\d+$/.test(n) && +n > 2))) && !/доповнено|в редакції/.test(notes))
          add({ cat: "E4", kind: "relative-deadline", end: `adopted ${adoptedOn.get(rada)}`, score: 0 }, l);
      } else if (!ends.length && TASK.test(tb)) {
        // E4: a task with a deadline, only where transitional provisions are (or in an amending law, which is all
        // transitional once applied).
        const deadlines: number[] = [];
        for (const m of tb.matchAll(DEADLINE)) {
          if (m[1]) deadlines.push(dateOf(m[1], m[2]!, m[3]!));
          else deadlines.push(yearEnd(m[4] ?? m[5]!));
        }
        if (deadlines.length && deadlines.every((d) => d < today) && (transitional || /внесення змін/i.test(title))) {
          const end = Math.max(...deadlines);
          const score = (PRIVATE.test(tb) ? 2 : 0) + (CONSEQUENCE.test(tb) ? 2 : 0) + (ACTS.some((a) => a.rada === rada) ? 1 : 0)
            + (/Кабінет\p{L}* Міністрів/u.test(tb) ? 0 : 1);
          add({ cat: "E4", kind: score >= 3 ? "binds" : "task", end: iso(end), score }, l);
        }
      }
    }

    // E5 text. Tables and old-format acts (hard-wrapped <pre>, our own paragraph joins) are left out.
    if (old || TABLE.test(t) || !l.anchor) return;
    const dbl = t.match(DOUBLED);
    // A doubled word inside quoted old text ("слова "голосування голосування" замінити") is being fixed, not in force.
    if (dbl && !amending) add({ cat: "E5", kind: "doubled-word" }, l);
    if (openParens(t) > 0 && !/^["“„]/.test(t)) add({ cat: "E5", kind: "unclosed-paren" }, l);
    if (count(t, "«") !== count(t, "»")) add({ cat: "E5", kind: "unbalanced-guillemets" }, l);
    if (/^(\d+(\^\d+)*(\.\d+)*[.)]|[а-яґєії](\^\d+)?\))\s*[;.:,]?\s*$/u.test(t)) add({ cat: "E5", kind: "empty-point" }, l);
    const last = t.match(/(\p{L}[\p{L}’'-]*)\s*$/u)?.[1]?.toLowerCase();
    if (last && t.length >= 30 && last.length >= 3 && freq.get(last) === 1 && longerThan(last)) add({ cat: "E5", kind: "ends-mid-word" }, l);
  });
  if (!old && depth > 0 && noteOpenedAt) add({ cat: "E5", kind: "note-unclosed" }, noteOpenedAt);
}

// UaLaw/Cases/TextGaps.lean states the solid hits as theorems over quotes. Each quote must be a substring of the official
// paragraph at its anchor, and a dated row (⟨quote, yyyymmdd⟩) must carry the date its quote states.
const LEAN = readFileSync(new URL("../UaLaw/Cases/TextGaps.lean", import.meta.url), "utf8");
const para = new Map(corpus.flatMap((a) => a.lines.map((l) => [`${a.rada}#${l.anchor}`, l.text] as const)));
const leanErrors: string[] = [];
let leanQuotes = 0;
for (const m of LEAN.matchAll(/⟨"([^"]+)", "([^"]+)",\s*"((?:[^"\\]|\\.)*)"⟩(?:, (\d{8})⟩)?/g)) {
  leanQuotes++;
  const [, rada, anchor, raw, ends] = m, text = raw!.replace(/\\(.)/g, "$1"), src = para.get(`${rada}#${anchor}`);
  if (!src?.includes(text)) leanErrors.push(`${rada}#${anchor}: quote not in the official paragraph: ${text.slice(0, 80)}`);
  const d = text.match(new RegExp(DATE, "u"));
  if (ends && (!d || iso(dateOf(d[1]!, d[2]!, d[3]!)).replaceAll("-", "") !== ends))
    leanErrors.push(`${rada}#${anchor}: row says ${ends}, quote says ${d?.[0] ?? "no date"}`);
}

// E4: strongest first.
hits.sort((a, b) => a.cat.localeCompare(b.cat) || (b.score ?? 0) - (a.score ?? 0));
const counts: Record<string, Record<string, number>> = {};
for (const h of hits) (counts[h.cat] ??= {})[h.kind] = (counts[h.cat]![h.kind] ?? 0) + 1;
const unreviewed = hits.filter((h) => (h.cat === "D2" || h.kind === "doubled-word") && !h.verdict).map(keyOf);
writeFileSync(new URL("../build/textgaps.json", import.meta.url), JSON.stringify({ today: TODAY, counts, unreviewed, hits }, null, 1));
for (const [cat, kinds] of Object.entries(counts).sort())
  console.log(`${cat} ${Object.values(kinds).reduce((s, n) => s + n, 0)}: ${Object.entries(kinds).map(([k, n]) => `${k} ${n}`).join(", ")}`);
const real = hits.filter((h) => h.verdict === "real" || h.verdict === "operative");
console.log(`hand review: ${real.length} real/operative of ${hits.filter((h) => h.verdict).length} reviewed; ${unreviewed.length} unreviewed`);
for (const k of unreviewed) console.log(`  unreviewed ${k}`);
console.log(`UaLaw/Cases/TextGaps.lean: ${leanQuotes} quotes checked against the official text`);
for (const e of leanErrors) console.error(`  ${e}`);
if (leanErrors.length || unreviewed.length) process.exit(1);
