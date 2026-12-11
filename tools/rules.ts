// Typed rules, hand-encoded from the official text, each with a short quote that must appear word for word
// in the article it cites (quote fidelity, checked here before Lean sees the rule).
// Slice: leave rules stated twice, in the Labour Code (KZpP, 322-08) and the Law "Про відпустки" (504/96-вр).
// Writes UaLaw/Rules/Leave.lean, which proves that every topic gets the same number from both acts.
//   node tools/rules.ts
import { writeFileSync } from "node:fs";
import { loadAct } from "./rada.ts";
import { parseNo, sameNo } from "./corpus.ts";

type Rule = { topic: string; value: number; nreg: "322-08" | "504/96-вр"; art: string; quote: string };

// value: calendar days unless the topic says otherwise. Quotes are copied from the current text.
const RULES: Rule[] = [
  { topic: "annualBasicMinDays", value: 24, nreg: "322-08", art: "75", quote: "не менш як 24 календарних дні" },
  { topic: "annualBasicMinDays", value: 24, nreg: "504/96-вр", art: "6", quote: "не менш як 24 календарних дні" },
  { topic: "under18AnnualDays", value: 31, nreg: "322-08", art: "75", quote: "тривалістю 31 календарний день" },
  { topic: "under18AnnualDays", value: 31, nreg: "504/96-вр", art: "6", quote: "тривалістю 31 календарний день" },
  { topic: "splitMainPartMinDays", value: 14, nreg: "322-08", art: "79", quote: "не менше 14 календарних днів" },
  { topic: "splitMainPartMinDays", value: 14, nreg: "504/96-вр", art: "12", quote: "не менше 14 календарних днів" },
  { topic: "firstYearFullLeaveAfterMonths", value: 6, nreg: "322-08", art: "79", quote: "після закінчення шести місяців безперервної роботи" },
  { topic: "firstYearFullLeaveAfterMonths", value: 6, nreg: "504/96-вр", art: "10", quote: "після закінчення шести місяців безперервної роботи" },
  { topic: "compensationKeepsMinDays", value: 24, nreg: "322-08", art: "83", quote: "не повинна бути менше ніж 24 календарних дні" },
  { topic: "compensationKeepsMinDays", value: 24, nreg: "504/96-вр", art: "24", quote: "не повинна бути менше ніж 24 календарних дні" },
  { topic: "unpaidByAgreementMaxDaysPerYear", value: 30, nreg: "322-08", art: "84", quote: "не більше 30 календарних днів на рік" },
  { topic: "unpaidByAgreementMaxDaysPerYear", value: 30, nreg: "504/96-вр", art: "26", quote: "не більше 30 календарних днів на рік" },
  { topic: "childbirthLeaveMaxDays", value: 14, nreg: "322-08", art: "77^3", quote: "тривалістю до 14 календарних днів" },
  { topic: "childbirthLeaveMaxDays", value: 14, nreg: "504/96-вр", art: "19^1", quote: "тривалістю до 14 календарних днів" },
  { topic: "parentsExtraLeaveTotalMaxDays", value: 17, nreg: "322-08", art: "182^1", quote: "не може перевищувати 17 календарних днів" },
  { topic: "parentsExtraLeaveTotalMaxDays", value: 17, nreg: "504/96-вр", art: "19", quote: "не може перевищувати 17 календарних днів" },
  { topic: "adoptionLeaveDays", value: 56, nreg: "322-08", art: "182", quote: "тривалістю 56 календарних днів" },
  { topic: "adoptionLeaveDays", value: 56, nreg: "504/96-вр", art: "18^1", quote: "тривалістю 56 календарних днів" },
  { topic: "maternityLeaveTotalDays", value: 126, nreg: "322-08", art: "179", quote: "126 календарних днів" },
  { topic: "maternityLeaveTotalDays", value: 126, nreg: "504/96-вр", art: "17", quote: "126 календарних днів" },
];

// Quotes behind UaLaw/Rules/AnnualLeave.lean (hand-written Lean; only the quotes are checked here).
const ANNUAL_LEAVE_QUOTES: Rule[] = [
  "не менш як 24 календарних дні",
  "24 календарних дні із збільшенням за кожних два відпрацьованих роки на 2 календарних дні, але не більше 28 календарних днів",
  "глибиною 150 метрів і нижче, надається щорічна основна відпустка тривалістю 28 календарних днів незалежно від стажу роботи",
  "глибиною до 150 метрів - 24 календарних дні із збільшенням на 4 календарних дні при стажі роботи на даному підприємстві 2 роки і більше",
  "Воєнізованому особовому складу гірничорятувальних частин надається щорічна основна відпустка тривалістю 30 календарних днів",
  "Особам з інвалідністю I і II груп надається щорічна основна відпустка тривалістю 30 календарних днів, а особам з інвалідністю III групи - 26 календарних днів",
  "Особам віком до вісімнадцяти років надається щорічна основна відпустка тривалістю 31 календарний день",
].map((quote) => ({ topic: "annualLeaveFn", value: 0, nreg: "504/96-вр", art: "6", quote }));

const acts = { "322-08": await loadAct("KZpP", "322-08", true), "504/96-вр": await loadAct("ZproV", "504/96-вр", true) };
const bad: string[] = [];
for (const r of [...RULES, ...ANNUAL_LEAVE_QUOTES]) {
  const art = acts[r.nreg].act.arts.find((a) => sameNo(a.no, parseNo(r.art)));
  const text = art?.lines.join(" ").replace(/\s+/g, " ") ?? "";
  if (!art) bad.push(`${r.nreg} ст. ${r.art}: no such article`);
  else if (art.excluded) bad.push(`${r.nreg} ст. ${r.art}: repealed`);
  else if (!text.includes(r.quote)) bad.push(`${r.nreg} ст. ${r.art}: quote not found: ${r.quote}`);
}
if (bad.length) { console.error(bad.join("\n")); process.exit(1); }

const esc = (s: string) => s.replace(/\\/g, "\\\\").replace(/"/g, '\\"');
const lean = `/-!
# Leave rules stated twice (generated by tools/rules.ts)

The Labour Code (КЗпП, 322-08) and the Law "Про відпустки" (504/96-вр) both state the leave rules.
Each rule below carries a quote that tools/rules.ts found word for word in the article it cites.
The theorem: for every topic, both acts give the same number. A future amendment to one act and not
the other breaks this proof at the next regeneration.
-/
namespace UaLaw.Rules.Leave

structure Rule where
  topic : String
  value : Nat
  act : String
  art : String
  quote : String
  deriving Repr

def rules : List Rule := [
${RULES.map((r) => `  { topic := "${r.topic}", value := ${r.value}, act := "${r.nreg}", art := "${r.art}", quote := "${esc(r.quote)}" }`).join(",\n")}
]

/-- Every topic is stated by both acts. -/
theorem both_acts_state_each_topic :
    rules.all (fun r => rules.any (fun q => q.topic == r.topic && q.act != r.act)) = true := by decide

/-- And they agree: no two rules on one topic give different numbers. -/
theorem acts_agree :
    rules.all (fun r => rules.all (fun q => q.topic != r.topic || q.value == r.value)) = true := by decide

end UaLaw.Rules.Leave
`;
writeFileSync(new URL("../UaLaw/Rules/Leave.lean", import.meta.url), lean);
console.log(`${RULES.length} rules, ${new Set(RULES.map((r) => r.topic)).size} topics, plus ${ANNUAL_LEAVE_QUOTES.length} annual-leave quotes: all found`);
