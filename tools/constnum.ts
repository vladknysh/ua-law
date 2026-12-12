// Numbers the Constitution sets (ages, terms, deadlines, counts, voting thresholds) and what the laws that implement
// them say about the same thing. Notes in plain words: docs/constnum-notes.md.
//
// PAIRS below is the hand-read list: each side is a verbatim quote tied to a paragraph anchor and the value the quote
// states. The script
//   1. checks every quote word for word under the article it names (as tools/rules-worktime.ts does),
//   2. parses the numerals in each quote ("двадцяти одного року", "не менш як двома третинами", "шістдесятиденного")
//      and checks the declared value is among them,
//   3. checks citations: a law that cites the Constitution instead of stating the number must cite the article, part
//      and point that holds it; points it cites beyond the Constitution's must be marked repealed in the Constitution,
//   4. checks silence: a law marked silent on a number must have no paragraph matching the given pattern,
//   5. classifies each pair (same, stricter, different, silent, stale) and fails if that disagrees with the hand label,
//   6. scans the Constitution (розділи I to XIV) for every numeral and lists the ones no pair covers,
// then writes build/constnum.json and UaLaw/Rules/ConstNumbers.lean (the pairs as Lean data, Lean re-proves each
// verdict by `decide`).
//   node tools/constnum.ts            check, then write both files
//   node tools/constnum.ts --check    check only, and fail if the Lean file on disk is stale
import { readFileSync, writeFileSync } from "node:fs";
import { readArchived, type Line } from "./html.ts";

const CONST = "254к/96-вр";

// ---------------------------------------------------------------- values

type Unit = "members" | "years" | "months" | "days" | "hours" | "sessions" | "terms" | "signatures" | "times";
/** When a time limit starts counting; "none" when the quote names no start or the limit is not a deadline. */
type Start = "none" | "termination" | "appointment" | "publication" | "results" | "receipt" | "detention" | "proposal" | "request" | "decision";
/** ge: "не менш як", eq: "половина складу", gt: "більшість" (more than). */
type Cmp = "ge" | "eq" | "gt";
type Cal = "lastSunOct5" | "lastSunMar5" | "firstTueFebSep" | "sep15" | "jan1dec31";
type Value =
  | { k: "count"; n: number; unit: Unit; start?: Start }
  | { k: "share"; num: number; den: number; cmp: Cmp; inferredDen?: boolean }
  | { k: "points"; ps: number[] }
  | { k: "date"; cal: Cal }
  | { k: "defers" } // the law cites the Constitution instead of stating the number
  | { k: "unstated" }; // the law states the rule without the number

/** atLeast: a higher number in the law is stricter (ages, experience); atMost: a lower one is (deadlines, limits). */
type Dir = "atLeast" | "atMost" | "exact";
type Kind = "same" | "stricter" | "different" | "silent" | "stale";

type Cite = { art: string; part?: number; point?: number };
type Claim = { nreg: string; art: string; anchor: string; quote: string; value: Value; cites?: Cite; implicit?: string };
type Pair = {
  id: string; topic: string; dir: Dir; kind: Kind;
  con: Claim;
  law?: Claim;
  /** For a law silent on the number: no paragraph of `nreg` (outside editorial notes) matches `pattern`. */
  absent?: { nreg: string; pattern: RegExp; what: string };
  note?: string;
};

const cnt = (n: number, unit: Unit, start: Start = "none"): Value => ({ k: "count", n, unit, start });
const sh = (num: number, den: number, cmp: Cmp = "ge"): Value => ({ k: "share", num, den, cmp });
const MAJ = sh(1, 2, "gt");
const DEFERS: Value = { k: "defers" };
const C = (art: string, anchor: string, quote: string, value: Value, implicit?: string): Claim => ({ nreg: CONST, art, anchor, quote, value, implicit });
const L = (nreg: string, art: string, anchor: string, quote: string, value: Value, extra: Partial<Claim> = {}): Claim => ({ nreg, art, anchor, quote, value, ...extra });

const VK = "396-20", RULES = "1861-17", MP = "2790-12", CAB = "794-18", CC = "2136-19", JUD = "1402-19", HCJ = "1798-19";

// ---------------------------------------------------------------- the pairs (each read by hand)

const PAIRS: Pair[] = [
  // Elections and referendum.
  { id: "votingAge", topic: "voting age", dir: "exact", kind: "same",
    con: C("ст. 70", "n4394", "досягли на день їх проведення вісімнадцяти років", cnt(18, "years")),
    law: L(VK, "ст. 7", "n46", "Право голосу мають громадяни України, яким на день голосування виповнилося 18 років", cnt(18, "years")) },
  { id: "referendumSignatures", topic: "referendum by popular initiative: signatures", dir: "atLeast", kind: "same",
    con: C("ст. 72", "n4399", "на вимогу не менш як трьох мільйонів громадян України", cnt(3_000_000, "signatures")),
    law: L("1135-20", "ст. 28", "n176", "на вимогу не менш як 3 мільйонів громадян України", cnt(3_000_000, "signatures")) },
  { id: "referendumRegions", topic: "referendum: share of regions with signatures", dir: "atLeast", kind: "same",
    con: C("ст. 72", "n4399", "зібрано не менш як у двох третинах областей", sh(2, 3)),
    law: L("1135-20", "ст. 28", "n176", "зібрано не менш як у двох третинах областей", sh(2, 3)) },
  { id: "referendumPerRegion", topic: "referendum: signatures per region", dir: "atLeast", kind: "same",
    con: C("ст. 72", "n4399", "не менш як по сто тисяч підписів у кожній області", cnt(100_000, "signatures")),
    law: L("1135-20", "ст. 28", "n176", "не менш як по 100 тисяч підписів у кожній області", cnt(100_000, "signatures")) },

  // The Rada: size, term, elections, members.
  { id: "radaSize", topic: "number of MPs", dir: "exact", kind: "silent",
    con: C("ст. 76", "n4406", "чотириста п’ятдесят народних депутатів України", cnt(450, "members")),
    law: L(VK, "ст. 186", "n2446", "від кількісного складу Верховної Ради України, визначеного Конституцією України", DEFERS, { cites: { art: "76" } }),
    note: "The seat allocation subtracts from the size \"визначеного Конституцією\"; the Code never writes 450 except as the cap on a list (ст. 154 ч. 7, #n1906)." },
  { id: "mpAge", topic: "MP: minimum age", dir: "atLeast", kind: "same",
    con: C("ст. 76", "n5012", "на день виборів досяг двадцяти одного року", cnt(21, "years")),
    law: L(VK, "ст. 134", "n1560", "на день виборів досяг двадцяти одного року", cnt(21, "years")) },
  { id: "mpResidence", topic: "MP: years of residence", dir: "atLeast", kind: "same",
    con: C("ст. 76", "n5012", "проживає в Україні протягом останніх п’яти років", cnt(5, "years")),
    law: L(VK, "ст. 134", "n1560", "проживає в Україні протягом п’яти останніх перед днем виборів років", cnt(5, "years")) },
  { id: "radaElectionDay", topic: "regular Rada elections: day", dir: "exact", kind: "same",
    con: C("ст. 77", "n4412", "в останню неділю жовтня п’ятого року повноважень Верховної Ради України", { k: "date", cal: "lastSunOct5" }),
    law: L(VK, "ст. 136", "n1575", "в останню неділю жовтня п’ятого року повноважень Верховної Ради України", { k: "date", cal: "lastSunOct5" }) },
  { id: "radaEarly", topic: "early Rada elections: deadline", dir: "atMost", kind: "same",
    con: C("ст. 77", "n4414", "проводяться в період шістдесяти днів з дня опублікування рішення", cnt(60, "days", "publication")),
    law: L(VK, "ст. 136", "n1577", "в останню неділю шістдесятиденного строку з дня опублікування Указу Президента України", cnt(60, "days", "publication")) },
  { id: "mpIncompatibility", topic: "MP: days to end incompatible activity", dir: "atMost", kind: "silent",
    con: C("ст. 78", "n5019", "у двадцятиденний строк з дня виникнення таких обставин", cnt(20, "days")),
    absent: { nreg: MP, pattern: /двадцят|20 дн/i, what: "Law on the status of an MP: no 20-day period anywhere" } },
  { id: "mpIncompatibilityEnd", topic: "MP: mandate ends if incompatibility not removed in 20 days", dir: "atMost", kind: "silent",
    con: C("ст. 81", "n5026", "якщо протягом двадцяти днів з дня виникнення обставин", cnt(20, "days")),
    law: L(MP, "ст. 4", "n51", "порушення вимог частини першої статті 3 цього Закону", { k: "unstated" }),
    note: "The law's own ground for ending the mandate names no 20-day window." },

  // The Rada: sessions and votes.
  { id: "radaQuorum", topic: "Rada competent once two thirds are elected", dir: "atLeast", kind: "same",
    con: C("ст. 82", "n5034", "не менш як двох третин від її конституційного складу", sh(2, 3)),
    law: L(RULES, "ст. 15", "n137", "не менш як двох третин народних депутатів від конституційного складу Верховної Ради", sh(2, 3)) },
  { id: "firstSession", topic: "first session of a new Rada: latest day", dir: "atMost", kind: "same",
    con: C("ст. 82", "n5035", "не пізніше ніж на тридцятий день після офіційного оголошення результатів виборів", cnt(30, "days", "results")),
    law: L(RULES, "ст. 15", "n137", "не пізніше ніж на тридцятий день після офіційного оголошення про обрання не менш як двох третин", cnt(30, "days", "results")),
    note: "Start worded differently: results of the elections vs the announcement that two thirds are elected. Read as the same day under the all-proportional system (see notes)." },
  { id: "sessionDays", topic: "regular sessions: opening days", dir: "exact", kind: "same",
    con: C("ст. 83", "n4454", "починаються першого вівторка лютого і першого вівторка вересня кожного року", { k: "date", cal: "firstTueFebSep" }),
    law: L(RULES, "ст. 10", "n95", "починаються першого вівторка лютого і першого вівторка вересня кожного року", { k: "date", cal: "firstTueFebSep" }) },
  { id: "extraSession", topic: "extraordinary session on demand of a third of MPs", dir: "atLeast", kind: "silent",
    con: C("ст. 83", "n5038", "на вимогу не менш як третини народних депутатів України", sh(1, 3)),
    law: L(RULES, "ст. 11", "n100", "відповідно до частини другої статті 83 Конституції України", DEFERS, { cites: { art: "83", part: 2 } }) },
  { id: "martialSessionVR", topic: "Rada meets within two days of a martial-law decree", dir: "atMost", kind: "same",
    con: C("ст. 83", "n5039", "збирається на засідання у дводенний строк без скликання", cnt(2, "days")),
    law: L("389-19", "ст. 5", "n33", "збирається на засідання у дводенний строк без скликання", cnt(2, "days")) },
  { id: "martialSessionRules", topic: "Rada meets within two days of a martial-law decree (Rules)", dir: "atMost", kind: "same",
    con: C("ст. 83", "n5039", "збирається на засідання у дводенний строк без скликання", cnt(2, "days")),
    law: L(RULES, "ст. 11", "n103", "не пізніш як у дводенний строк без скликання", cnt(2, "days")) },
  { id: "coalitionMonth", topic: "coalition formed within one month", dir: "atMost", kind: "silent",
    con: C("ст. 83", "n5043", "формується протягом одного місяця з дня відкриття першого засідання", cnt(1, "months")),
    absent: { nreg: RULES, pattern: /коаліц/i, what: "Rules of Procedure: the word \"коаліція\" does not occur" } },
  { id: "coalitionMajority", topic: "coalition: a majority of MPs", dir: "atLeast", kind: "same",
    con: C("ст. 83", "n5042", "до складу якої входить більшість народних депутатів України від конституційного складу Верховної Ради України", MAJ),
    law: L(CAB, "ст. 8", "n48", "до складу якої входить більшість народних депутатів України від конституційного складу Верховної Ради України", MAJ) },
  { id: "closedSitting", topic: "closed sitting by majority", dir: "atLeast", kind: "same",
    con: C("ст. 84", "n4459", "за рішенням більшості від конституційного складу Верховної Ради України", MAJ),
    law: L(RULES, "ст. 4", "n54", "більшістю голосів народних депутатів від конституційного складу Верховної Ради", MAJ) },
  { id: "nbuCouncilRada", topic: "NBU Council: share the Rada appoints", dir: "exact", kind: "different",
    con: C("ст. 85", "n5067", "половини складу Ради Національного банку України", sh(1, 2, "eq")),
    law: L("679-14", "ст. 10", "n828", "Верховна Рада України призначає чотирьох членів Ради Національного банку шляхом прийняття відповідної постанови. Президент України призначає чотирьох членів Ради Національного банку шляхом видання відповідного указу. Голова Національного банку, який призначається на посаду Верховною Радою України за поданням Президента України, входить до складу Ради Національного банку за посадою", { k: "share", num: 4, den: 9, cmp: "eq", inferredDen: true }),
    note: "4 of 9 seats: four by the Rada, four by the President, the Governor ex officio. The Governor is himself appointed by the Rada on the President's submission, so 5 of 9 by another count; neither is half." },
  { id: "nbuCouncilPresident", topic: "NBU Council: share the President appoints", dir: "exact", kind: "different",
    con: C("ст. 106", "n4639", "призначає на посади та звільняє з посад половину складу Ради Національного банку України", sh(1, 2, "eq")),
    law: L("679-14", "ст. 10", "n828", "Президент України призначає чотирьох членів Ради Національного банку шляхом видання відповідного указу. Голова Національного банку, який призначається на посаду Верховною Радою України за поданням Президента України, входить до складу Ради Національного банку за посадою", { k: "share", num: 4, den: 9, cmp: "eq", inferredDen: true }) },
  { id: "mediaCouncilRada", topic: "National Council on TV and radio: share the Rada appoints", dir: "exact", kind: "same",
    con: C("ст. 85", "n5068", "половини складу Національної ради України з питань телебачення і радіомовлення", sh(1, 2, "eq")),
    law: L("2849-20", "ст. 73", "n1197", "Верховна Рада України і Президент України призначають по половині складу Національної ради", sh(1, 2, "eq")) },
  { id: "mediaCouncilPresident", topic: "National Council on TV and radio: share the President appoints", dir: "exact", kind: "same",
    con: C("ст. 106", "n4640", "половину складу Національної ради України з питань телебачення і радіомовлення", sh(1, 2, "eq")),
    law: L("2849-20", "ст. 73", "n1197", "Верховна Рада України і Президент України призначають по половині складу Національної ради", sh(1, 2, "eq")) },
  { id: "martialDecree", topic: "Rada approves a martial-law decree within two days", dir: "atMost", kind: "same",
    con: C("ст. 85", "n5079", "затвердження протягом двох днів з моменту звернення Президента України", cnt(2, "days", "request")),
    law: L(RULES, "ст. 189", "n1497", "затверджує протягом двох днів з моменту звернення Президента України", cnt(2, "days", "request")) },
  { id: "inquiryMp", topic: "inquiry to the President: a third of MPs", dir: "atLeast", kind: "same",
    con: C("ст. 85", "n5082", "не менш як однією третиною від конституційного складу Верховної Ради України", sh(1, 3)),
    law: L(MP, "ст. 15", "n151", "не менш як однією третиною від конституційного складу Верховної Ради України", sh(1, 3)) },
  { id: "inquiryRules", topic: "inquiry to the President: a third of MPs (Rules)", dir: "atLeast", kind: "same",
    con: C("ст. 85", "n5082", "не менш як однією третиною від конституційного складу Верховної Ради України", sh(1, 3)),
    law: L(RULES, "ст. 225", "n1728", "не менш як однієї третини народних депутатів від конституційного складу Верховної Ради", sh(1, 3)) },
  { id: "noConfidenceThird", topic: "no-confidence in the Cabinet: who may propose", dir: "atLeast", kind: "same",
    con: C("ст. 87", "n4509", "не менш як однієї третини народних депутатів України від конституційного складу", sh(1, 3)),
    law: L(CAB, "ст. 14", "n105", "не менш як третини від її конституційного складу", sh(1, 3)) },
  { id: "noConfidenceThirdRules", topic: "no-confidence in the Cabinet: who may propose (Rules)", dir: "atLeast", kind: "same",
    con: C("ст. 87", "n4509", "не менш як однієї третини народних депутатів України від конституційного складу", sh(1, 3)),
    law: L(RULES, "ст. 231", "n1794", "не менш як однієї третини народних депутатів від конституційного складу Верховної Ради", sh(1, 3)) },
  { id: "noConfidenceVote", topic: "no-confidence in the Cabinet: vote", dir: "atLeast", kind: "same",
    con: C("ст. 87", "n4509", "більшістю від конституційного складу Верховної Ради України", MAJ),
    law: L(CAB, "ст. 14", "n107", "проголосувала більшість від конституційного складу Верховної Ради України", MAJ) },
  { id: "noConfidenceOnce", topic: "no-confidence: at most once per session", dir: "atMost", kind: "same",
    con: C("ст. 87", "n5088", "більше одного разу протягом однієї чергової сесії", cnt(1, "times")),
    law: L(CAB, "ст. 14", "n109", "більше ніж один раз протягом чергової сесії", cnt(1, "times")) },
  { id: "noConfidenceYear", topic: "no-confidence: not within a year of the Programme", dir: "exact", kind: "same",
    con: C("ст. 87", "n5088", "протягом року після схвалення Програми діяльності Кабінету Міністрів України", cnt(1, "years"), "\"протягом року\" is one year"),
    law: L(CAB, "ст. 14", "n109", "протягом року після схвалення Програми діяльності Кабінету Міністрів України", cnt(1, "years"), { implicit: "\"протягом року\" is one year" }) },
  { id: "investigativeCommission", topic: "temporary investigative commission: a third of MPs", dir: "atLeast", kind: "same",
    con: C("ст. 89", "n5091", "не менш як одна третина від конституційного складу Верховної Ради України", sh(1, 3)),
    law: L("400-20", "ст. 4", "n25", "не менш як одна третина від конституційного складу Верховної Ради України", sh(1, 3)) },
  { id: "dissolutionThirtyDays", topic: "dissolution if sittings cannot start for 30 days", dir: "exact", kind: "silent",
    con: C("ст. 90", "n5098", "протягом тридцяти днів однієї чергової сесії пленарні засідання не можуть розпочатися", cnt(30, "days")),
    absent: { nreg: RULES, pattern: /не можуть розпочатися|тридцяти днів однієї/i, what: "Rules of Procedure: no rule on sittings that cannot start" } },
  { id: "lawsMajority", topic: "laws adopted by majority", dir: "atLeast", kind: "same",
    con: C("ст. 91", "n4535", "більшістю від її конституційного складу", MAJ),
    law: L(RULES, "ст. 47", "n390", "більшістю голосів народних депутатів від конституційного складу Верховної Ради", MAJ) },

  // Laws, budget.
  { id: "signing", topic: "President signs or returns a law within 15 days", dir: "atMost", kind: "silent",
    con: C("ст. 94", "n4578", "протягом п'ятнадцяти днів після отримання закону", cnt(15, "days", "receipt")),
    law: L(RULES, "ст. 132", "n1021", "у визначений частиною другою статті 94 Конституції України строк", DEFERS, { cites: { art: "94", part: 2 } }) },
  { id: "vetoOverride", topic: "veto override", dir: "atLeast", kind: "same",
    con: C("ст. 94", "n4581", "не менш як двома третинами від її конституційного складу", sh(2, 3)),
    law: L(RULES, "ст. 135", "n1042", "не менш як дві третини голосів народних депутатів від конституційного складу", sh(2, 3)) },
  { id: "budgetDraft", topic: "draft budget submitted by 15 September", dir: "atMost", kind: "same",
    con: C("ст. 96", "n4592", "не пізніше 15 вересня кожного року", { k: "date", cal: "sep15" }),
    law: L("2456-17", "ст. 37", "n729", "не пізніше 15 вересня року, що передує плановому", { k: "date", cal: "sep15" }) },
  { id: "budgetDraftRules", topic: "draft budget submitted by 15 September (Rules)", dir: "atMost", kind: "same",
    con: C("ст. 96", "n4592", "не пізніше 15 вересня кожного року", { k: "date", cal: "sep15" }),
    law: L(RULES, "ст. 153", "n1214", "не пізніше 15 вересня поточного року", { k: "date", cal: "sep15" }) },
  { id: "budgetYear", topic: "budget year", dir: "exact", kind: "same",
    con: C("ст. 96", "n4591", "на період з 1 січня по 31 грудня", { k: "date", cal: "jan1dec31" }),
    law: L("2456-17", "ст. 3", "n154", "починається 1 січня кожного року і закінчується 31 грудня того ж року", { k: "date", cal: "jan1dec31" }) },

  // The President.
  { id: "presElectionDay", topic: "regular presidential elections: day", dir: "exact", kind: "same",
    con: C("ст. 103", "n4610", "в останню неділю березня п’ятого року повноважень Президента України", { k: "date", cal: "lastSunMar5" }),
    law: L(VK, "ст. 78", "n796", "в останню неділю березня п’ятого року повноважень Президента України", { k: "date", cal: "lastSunMar5" }) },
  { id: "presAge", topic: "President: minimum age", dir: "atLeast", kind: "same",
    con: C("ст. 103", "n4606", "досяг тридцяти п'яти років", cnt(35, "years")),
    law: L(VK, "ст. 75", "n772", "досяг тридцяти п’яти років", cnt(35, "years")) },
  { id: "presResidence", topic: "President: years of residence", dir: "atLeast", kind: "same",
    con: C("ст. 103", "n4606", "проживає в Україні протягом десяти останніх перед днем виборів років", cnt(10, "years")),
    law: L(VK, "ст. 75", "n772", "проживає в Україні протягом десяти останніх перед днем виборів років", cnt(10, "years")) },
  { id: "presTerms", topic: "President: at most two terms in a row", dir: "atMost", kind: "same",
    con: C("ст. 103", "n4607", "більше ніж два строки підряд", cnt(2, "terms")),
    law: L(VK, "ст. 75", "n781", "більш як два строки підряд", cnt(2, "terms")) },
  { id: "presEarly", topic: "early presidential elections: 90 days from when", dir: "atMost", kind: "different",
    con: C("ст. 103", "n4610", "в період дев’яноста днів з дня припинення повноважень", cnt(90, "days", "termination")),
    law: L(VK, "ст. 78", "n799", "в останню неділю дев’яностоденного строку з дня їх призначення Верховною Радою України", cnt(90, "days", "appointment")),
    note: "Same 90 days, later start: the Code counts from the Rada's resolution calling the election, which comes after the President's powers end." },
  { id: "presOath", topic: "new President takes office within 30 days", dir: "atMost", kind: "same",
    con: C("ст. 104", "n4614", "не пізніше ніж через тридцять днів після офіційного оголошення результатів виборів", cnt(30, "days", "results")),
    law: L(RULES, "ст. 165", "n1317", "не пізніше ніж через тридцять днів після офіційного оголошення результатів чергових виборів", cnt(30, "days", "results")) },
  { id: "presOathEarly", topic: "President elected early: oath within 5 days", dir: "atMost", kind: "same",
    con: C("ст. 104", "n4618", "у п'ятиденний строк після офіційного оголошення результатів виборів", cnt(5, "days", "results")),
    law: L(RULES, "ст. 165", "n1317", "не пізніше ніж через п'ять днів після офіційного оголошення результатів позачергових виборів", cnt(5, "days", "results")) },
  { id: "pmSubmission", topic: "President submits the PM by the 15th day", dir: "atMost", kind: "same",
    con: C("ст. 106", "n4635", "в строк не пізніше ніж на п’ятнадцятий день після одержання такої пропозиції", cnt(15, "days", "proposal")),
    law: L(CAB, "ст. 8", "n47", "в строк не пізніше ніж на п’ятнадцятий день після", cnt(15, "days", "proposal")) },
  { id: "countersignCab", topic: "acts the PM must countersign (ст. 25)", dir: "exact", kind: "stale",
    con: C("ст. 106", "n5137", "пунктами 5, 18, 21 цієї статті", { k: "points", ps: [5, 18, 21] }),
    law: L(CAB, "ст. 25", "n260", "пунктами 5, 18, 21, 23 частини першої статті 106 Конституції України", { k: "points", ps: [5, 18, 21, 23] }, { cites: { art: "106", part: 1 } }) },
  { id: "countersignPm", topic: "acts the PM must countersign (ст. 42)", dir: "exact", kind: "stale",
    con: C("ст. 106", "n5137", "пунктами 5, 18, 21 цієї статті", { k: "points", ps: [5, 18, 21] }),
    law: L(CAB, "ст. 42", "n344", "пунктами 5, 18, 21 і 23 частини першої статті 106 Конституції України", { k: "points", ps: [5, 18, 21, 23] }, { cites: { art: "106", part: 1 } }) },
  { id: "countersignMinister", topic: "acts a minister must countersign (ст. 44)", dir: "exact", kind: "stale",
    con: C("ст. 106", "n5137", "пунктами 5, 18, 21 цієї статті", { k: "points", ps: [5, 18, 21] }),
    law: L(CAB, "ст. 44", "n369", "пунктами 5, 18, 21 і 23 частини першої статті 106 Конституції України", { k: "points", ps: [5, 18, 21, 23] }, { cites: { art: "106", part: 1 } }) },
  { id: "incapacity", topic: "President's incapacity confirmed by majority", dir: "atLeast", kind: "same",
    con: C("ст. 110", "n4679", "більшістю від її конституційного складу", MAJ),
    law: L(RULES, "ст. 170", "n1347", "більшістю голосів народних депутатів від конституційного складу Верховної Ради", MAJ) },
  { id: "impeachInit", topic: "impeachment initiated by majority", dir: "atLeast", kind: "same",
    con: C("ст. 111", "n4682", "ініціюється більшістю від конституційного складу Верховної Ради України", MAJ),
    law: L("39-20", "ст. 3", "n37", "більшістю голосів народних депутатів України від її конституційного складу приймає рішення щодо ініціювання імпічменту", MAJ) },
  { id: "impeachAccuse", topic: "impeachment: accusation", dir: "atLeast", kind: "same",
    con: C("ст. 111", "n4685", "не менш як двома третинами від її конституційного складу", sh(2, 3)),
    law: L("39-20", "ст. 19", "n167", "відповідно до частини п’ятої статті 111 Конституції України проголосувало не менш як дві третини народних депутатів України", sh(2, 3), { cites: { art: "111", part: 5 } }) },
  { id: "impeachRemove", topic: "impeachment: removal", dir: "atLeast", kind: "same",
    con: C("ст. 111", "n4686", "не менш як трьома четвертими від її конституційного складу", sh(3, 4)),
    law: L("39-20", "ст. 21", "n193", "проголосувало не менш як три чверті народних депутатів України від конституційного складу", sh(3, 4)) },
  { id: "localAdminNoConfidence", topic: "no-confidence in a head of a state administration", dir: "atLeast", kind: "same",
    con: C("ст. 118", "n4735", "дві третини депутатів від складу відповідної ради", sh(2, 3)),
    law: L("586-14", "ст. 34", "n403", "дві третини від складу відповідної ради", sh(2, 3)) },

  // Courts and prosecution.
  { id: "judgeRetire", topic: "judge's tenure ends at 65", dir: "exact", kind: "same",
    con: C("ст. 126", "n5184", "досягнення суддею шістдесяти п’яти років", cnt(65, "years")),
    law: L(JUD, "ст. 53", "n465", "до досягнення ним шістдесяти п’яти років", cnt(65, "years")) },
  { id: "judgeMinAge", topic: "judge: minimum age", dir: "atLeast", kind: "same",
    con: C("ст. 127", "n5192", "не молодший тридцяти", cnt(30, "years")),
    law: L(JUD, "ст. 69", "n2339", "не молодший тридцяти", cnt(30, "years")) },
  { id: "judgeMaxAge", topic: "judge: maximum age at appointment", dir: "atMost", kind: "same",
    con: C("ст. 127", "n5192", "не старший шістдесяти п’яти років", cnt(65, "years")),
    law: L(JUD, "ст. 69", "n2339", "не старший шістдесяти п’яти років", cnt(65, "years")) },
  { id: "judgeExperience", topic: "judge: years in law", dir: "atLeast", kind: "same",
    con: C("ст. 127", "n5192", "стаж професійної діяльності у сфері права щонайменше п’ять років", cnt(5, "years")),
    law: L(JUD, "ст. 69", "n2339", "стаж професійної діяльності у сфері права щонайменше п’ять років", cnt(5, "years")) },
  { id: "supremeJudgeExperience", topic: "Supreme Court judge: years of experience", dir: "atLeast", kind: "stricter",
    con: C("ст. 127", "n5192", "стаж професійної діяльності у сфері права щонайменше п’ять років", cnt(5, "years")),
    law: L(JUD, "ст. 38", "n283", "має стаж роботи на посаді судді не менше десяти років", cnt(10, "years")),
    note: "ст. 127 ч. 2 lets a law add requirements (\"Законом можуть бути передбачені додаткові вимоги\"). Every alternative in ст. 38 ч. 1 asks for ten years." },
  { id: "hcjSize", topic: "High Council of Justice: members", dir: "exact", kind: "same",
    con: C("ст. 131", "n5222", "складається з двадцяти одного члена", cnt(21, "members")),
    law: L(HCJ, "ст. 5", "n44", "складається з двадцяти одного члена", cnt(21, "members")) },
  { id: "hcjJudges", topic: "High Council of Justice: members the judges' congress elects", dir: "exact", kind: "same",
    con: C("ст. 131", "n5222", "з яких десятьох - обирає з’їзд суддів України", cnt(10, "members")),
    law: L(HCJ, "ст. 5", "n44", "з яких десятьох - обирає з’їзд суддів України", cnt(10, "members")) },
  { id: "hcjTerm", topic: "High Council of Justice: term", dir: "exact", kind: "same",
    con: C("ст. 131", "n5225", "становить чотири роки", cnt(4, "years")),
    law: L(HCJ, "ст. 5", "n46", "строком на чотири роки", cnt(4, "years")) },
  { id: "hcjTerms", topic: "High Council of Justice: not two terms in a row", dir: "atMost", kind: "same",
    con: C("ст. 131", "n5225", "два строки поспіль", cnt(2, "terms")),
    law: L(HCJ, "ст. 5", "n46", "два строки поспіль", cnt(2, "terms")) },
  { id: "hcjQuorum", topic: "High Council of Justice: competent with 15 members", dir: "atLeast", kind: "same",
    con: C("ст. 131", "n5229", "щонайменше п’ятнадцяти її членів", cnt(15, "members")),
    law: L(HCJ, "ст. 18", "n161", "щонайменше п’ятнадцяти членів", cnt(15, "members")) },
  { id: "pgTerm", topic: "Prosecutor General: term", dir: "exact", kind: "same",
    con: C("ст. 131^1", "n5265", "Строк повноважень Генерального прокурора становить шість років", cnt(6, "years")),
    law: L("1697-18", "ст. 40", "n382", "Строк повноважень Генерального прокурора становить шість років", cnt(6, "years")) },
  { id: "pgTerms", topic: "Prosecutor General: not two terms in a row", dir: "atMost", kind: "same",
    con: C("ст. 131^1", "n5265", "два строки поспіль", cnt(2, "terms")),
    law: L("1697-18", "ст. 40", "n382", "два строки поспіль", cnt(2, "terms")) },

  // Local government.
  { id: "localElectionDay", topic: "regular local elections: day", dir: "exact", kind: "same",
    con: C("ст. 141", "n5151", "в останню неділю жовтня п’ятого року повноважень", { k: "date", cal: "lastSunOct5" }),
    law: L(VK, "ст. 194", "n2515", "в останню неділю жовтня п’ятого року повноважень", { k: "date", cal: "lastSunOct5" }) },
  { id: "localTerm", topic: "local council: term", dir: "exact", kind: "silent",
    con: C("ст. 141", "n4881", "депутати якої обрані на чергових виборах, становить п’ять років", cnt(5, "years")),
    law: L("280/97-вр", "ст. 45", "n730", "Строк повноважень місцевої ради, обраної на чергових місцевих виборах, визначається Конституцією України", DEFERS, { cites: { art: "141" } }) },
  { id: "localHeadTerm", topic: "village, town and city head: term", dir: "exact", kind: "silent",
    con: C("ст. 141", "n4883", "Строк повноважень сільського, селищного, міського голови, обраного на чергових виборах, становить п’ять років", cnt(5, "years")),
    law: L("280/97-вр", "ст. 12", "n107", "Строк повноважень сільського, селищного, міського голови, обраного на чергових місцевих виборах, визначається Конституцією України", DEFERS, { cites: { art: "141" } }) },

  // The Constitutional Court.
  { id: "ccSize", topic: "Constitutional Court: judges", dir: "exact", kind: "same",
    con: C("ст. 148", "n4907", "входять вісімнадцять суддів Конституційного Суду України", cnt(18, "members")),
    law: L(CC, "ст. 9", "n42", "Склад Суду становить 18 суддів Конституційного Суду", cnt(18, "members")) },
  { id: "ccSix", topic: "Constitutional Court: judges each appointing body names", dir: "exact", kind: "same",
    con: C("ст. 148", "n5233", "призначають по шість суддів Конституційного Суду України", cnt(6, "members")),
    law: L(CC, "ст. 9", "n43", "призначають по шість суддів Конституційного Суду", cnt(6, "members")) },
  { id: "ccAge", topic: "Constitutional Court judge: minimum age", dir: "atLeast", kind: "same",
    con: C("ст. 148", "n5235", "на день призначення досяг сорока років", cnt(40, "years")),
    law: L(CC, "ст. 11", "n48", "на день призначення досяг сорока років", cnt(40, "years")) },
  { id: "ccExperience", topic: "Constitutional Court judge: years in law", dir: "atLeast", kind: "same",
    con: C("ст. 148", "n5235", "стаж професійної діяльності у сфері права щонайменше п’ятнадцять років", cnt(15, "years")),
    law: L(CC, "ст. 11", "n48", "стаж професійної діяльності у сфері права щонайменше п’ятнадцять років", cnt(15, "years")) },
  { id: "ccTerm", topic: "Constitutional Court judge: term", dir: "exact", kind: "same",
    con: C("ст. 148", "n5237", "призначається на дев’ять років без права бути призначеним повторно", cnt(9, "years")),
    law: L(CC, "ст. 16", "n95", "призначається на дев’ять років без права бути призначеним повторно", cnt(9, "years")) },
  { id: "ccChair", topic: "Constitutional Court: Chair's single term", dir: "exact", kind: "same",
    con: C("ст. 148", "n5239", "лише на один трирічний строк", cnt(3, "years")),
    law: L(CC, "ст. 33", "n202", "лише на один трирічний строк", cnt(3, "years")) },
  { id: "ccRetire", topic: "Constitutional Court judge: powers end at 70", dir: "exact", kind: "same",
    con: C("ст. 149^1", "n5279", "досягнення ним сімдесяти років", cnt(70, "years")),
    law: L(CC, "ст. 20", "n117", "досягнення ним сімдесяти років", cnt(70, "years")) },
  { id: "ccDismiss", topic: "Constitutional Court: dismissal of a judge", dir: "atLeast", kind: "same",
    con: C("ст. 149^1", "n5289", "щонайменше двома третинами від його конституційного складу", sh(2, 3)),
    law: L(CC, "ст. 21", "n129", "щонайменше двома третинами від його конституційного складу", sh(2, 3)) },
  { id: "ccPetition", topic: "constitutional petition by MPs", dir: "atLeast", kind: "same",
    con: C("ст. 150", "n4923", "щонайменше сорока п’яти народних депутатів України", cnt(45, "members")),
    law: L(CC, "ст. 52", "n354", "щонайменше сорок п’ять народних депутатів України", cnt(45, "members")) },
  { id: "ccReferendum", topic: "referendum question review by MPs", dir: "atLeast", kind: "same",
    con: C("ст. 151", "n5249", "щонайменше сорока п’яти народних депутатів України", cnt(45, "members")),
    law: L(CC, "ст. 7", "n31", "щонайменше сорока п’яти народних депутатів України", cnt(45, "members")) },
  { id: "ccTreaties", topic: "opinion on treaties requested by MPs", dir: "atLeast", kind: "same",
    con: C("ст. 151", "n4925", "щонайменше сорока п’яти народних депутатів України", cnt(45, "members")),
    law: L(CC, "ст. 7", "n30", "щонайменше сорока п’яти народних депутатів України", cnt(45, "members")) },

  // Rights.
  { id: "detention72", topic: "detention without a court: 72 hours", dir: "atMost", kind: "same",
    con: C("ст. 29", "n4255", "протягом сімдесяти двох годин має бути перевірена судом", cnt(72, "hours", "detention")),
    law: L("4651-17", "ст. 211", "n2015", "не може перевищувати сімдесяти двох годин з моменту затримання", cnt(72, "hours", "detention")) },
  { id: "detention60", topic: "detainee brought to court", dir: "atMost", kind: "stricter",
    con: C("ст. 29", "n4255", "протягом сімдесяти двох годин має бути перевірена судом", cnt(72, "hours", "detention")),
    law: L("4651-17", "ст. 211", "n2016", "не пізніше шістдесяти годин з моменту затримання повинна бути звільнена або доставлена до суду", cnt(60, "hours", "detention")) },

  // Amending the Constitution.
  { id: "amendSubmit", topic: "amendment bill: who may submit", dir: "atLeast", kind: "silent",
    con: C("ст. 154", "n4932", "не менш як третиною народних депутатів України від конституційного складу", sh(1, 3)),
    law: L(RULES, "ст. 142", "n1082", "народні депутати у кількості, зазначеній у статті 154 та частині першій статті 156 Конституції України", DEFERS, { cites: { art: "154" } }) },
  { id: "amendProtected", topic: "amending розділи I, III, XIII: who may submit", dir: "atLeast", kind: "silent",
    con: C("ст. 156", "n4934", "подається до Верховної Ради України Президентом України або не менш як двома третинами від конституційного складу", sh(2, 3)),
    law: L(RULES, "ст. 142", "n1082", "народні депутати у кількості, зазначеній у статті 154 та частині першій статті 156 Конституції України", DEFERS, { cites: { art: "156", part: 1 } }) },
  { id: "amendNextSession", topic: "amendment: final vote at the next regular session", dir: "atMost", kind: "different",
    con: C("ст. 155", "n4933", "якщо на наступній черговій сесії Верховної Ради України за нього проголосувало не менш як дві третини", cnt(1, "sessions"), "\"наступній черговій сесії\" is the first regular session after the preliminary approval"),
    law: L(RULES, "ст. 149", "n1181", "не був розглянутий на наступній черговій сесії після попереднього схвалення, то такий законопроект розглядається Верховною Радою на наступній за нею черговій сесії", cnt(2, "sessions"), { implicit: "\"на наступній за нею черговій сесії\" is the second regular session after the preliminary approval" }),
    note: "The Rules give a second session the Constitution does not. The same Rules say the opposite in ч. 6 (#n1179): adopted only if preliminarily approved \"на попередній черговій сесії\"." },
  { id: "amendYear", topic: "rejected amendment bill: one-year wait", dir: "atLeast", kind: "silent",
    con: C("ст. 158", "n4938", "не раніше ніж через рік з дня прийняття рішення щодо цього законопроекту", cnt(1, "years"), "\"через рік\" is one year"),
    law: L(RULES, "ст. 149", "n1176", "застосовуються вимоги частини першої статті 158 Конституції України", DEFERS, { cites: { art: "158", part: 1 } }) },
];

// ---------------------------------------------------------------- numerals

const NORM = (s: string) => s.toLowerCase().replace(/[’ʼ`']/g, "'");
const W: Record<string, number> = {};
const put = (n: number, ...forms: string[]) => { for (const f of forms) W[f] = n; };
put(1, "один", "одного", "одному", "одним", "одна", "однієї", "одній", "однією", "одну", "одне");
put(2, "два", "двох", "двом", "двома", "дві");
put(3, "три", "трьох", "трьом", "трьома");
put(4, "чотири", "чотирьох", "чотирьом", "чотирма");
put(5, "п'ять", "п'яти", "п'ятьох", "п'ятьма");
put(6, "шість", "шести", "шістьох", "шістьма");
put(7, "сім", "семи", "сімох", "сьома");
put(8, "вісім", "восьми", "вісьмох", "вісьма");
put(9, "дев'ять", "дев'яти", "дев'ятьох");
put(10, "десять", "десяти", "десятьох", "десятьма");
const TEENS = ["одинадцят", "дванадцят", "тринадцят", "чотирнадцят", "п'ятнадцят", "шістнадцят", "сімнадцят", "вісімнадцят", "дев'ятнадцят"];
TEENS.forEach((t, i) => put(11 + i, t + "ь", t + "и", t + "ьох", t + "ьма"));
put(20, "двадцять", "двадцяти"); put(30, "тридцять", "тридцяти"); put(40, "сорок", "сорока"); put(50, "п'ятдесят", "п'ятдесяти");
put(60, "шістдесят", "шістдесяти"); put(70, "сімдесят", "сімдесяти"); put(80, "вісімдесят", "вісімдесяти"); put(90, "дев'яносто", "дев'яноста");
put(100, "сто", "ста"); put(200, "двісті", "двохсот"); put(300, "триста", "трьохсот"); put(400, "чотириста", "чотирьохсот"); put(500, "п'ятсот", "п'ятисот");
const MULT: [RegExp, number][] = [[/^тисяч/, 1000], [/^мільйон/, 1_000_000]];
// Ordinals ("п’ятого року", "на тридцятий день") and the first half of compounds ("шістдесятиденного", "дводенний").
const ORD_STEMS: [string, number][] = [
  ["другий", 2], ["третій", 3], ["четверт", 4], ["п'ятнадцят", 15], ["двадцят", 20], ["тридцят", 30], ["п'ят", 5], ["шост", 6], ["сьом", 7], ["восьм", 8], ["дев'ят", 9], ["десят", 10],
];
const COMPOUND: [string, number][] = [
  ["дев'яносто", 90], ["шістдесяти", 60], ["тридцяти", 30], ["двадцяти", 20], ["п'ятнадцяти", 15], ["десяти", 10], ["семи", 7], ["шести", 6], ["п'яти", 5], ["чотири", 4], ["три", 3], ["дво", 2],
];
const ORD_END = /^(ий|ого|ому|им|ій|ої|у|а|е|ою)$/;

export type Num = { n: number } | { frac: [number, number] } | { majority: true };

/** Every numeral in a text: cardinals in words or digits (with "тисяч", "мільйонів"), ordinals, "N-денний"
 * compounds, fractions ("двома третинами", "три чверті", "половини") and "більшість". */
export function numerals(text: string): Num[] {
  const toks = NORM(text).match(/[\p{L}']+|\d+/gu) ?? [];
  const out: Num[] = [];
  for (let i = 0; i < toks.length; i++) {
    const t = toks[i]!;
    if (/^більш(іст|ост)/.test(t)) { out.push({ majority: true }); continue; }
    if (/^половин/.test(t)) { out.push({ frac: [1, 2] }); continue; }
    // A cardinal run: hundreds + tens + units, digits, then a multiplier.
    let n = 0, used = 0, last = Infinity;
    for (let j = i; j < toks.length; j++) {
      const w = toks[j]!;
      const v = /^\d+$/.test(w) ? Number(w) : W[w];
      if (v === undefined || v >= last) break;
      n += v; last = v < 10 ? 0 : v; used++;
      if (/^\d+$/.test(w)) break;
    }
    if (used) {
      const next = toks[i + used];
      // Fractions: "двома третинами", "однією третиною", "трьома четвертими", "три чверті".
      if (next && /^трет(ин|ьо)/.test(next) && /^трет?ин/.test(next)) { out.push({ frac: [n, 3] }); i += used; continue; }
      if (next && (/^четверт(ими|их)$/.test(next) || /^чверт/.test(next))) { out.push({ frac: [n, 4] }); i += used; continue; }
      const m = next ? MULT.find(([re]) => re.test(next)) : undefined;
      if (m) { n *= m[1]; i += used; } else i += used - 1;
      out.push({ n });
      continue;
    }
    if (/^трет?ин/.test(t)) { out.push({ frac: [1, 3] }); continue; } // "не менш як третини народних депутатів"
    const dash = t.match(/^(\d+)$/); if (dash) continue;
    const comp = COMPOUND.find(([s]) => t.startsWith(s) && /^(денн|річн|місячн)/.test(t.slice(s.length)));
    if (comp) { out.push({ n: comp[1] }); continue; }
    const ord = ORD_STEMS.find(([s]) => t.startsWith(s) && (s.endsWith("ий") || s.endsWith("ій") ? t === s : ORD_END.test(t.slice(s.length))));
    if (ord) out.push({ n: ord[1] });
  }
  // "10-денний": digits followed by a "-денний" word.
  for (const m of NORM(text).matchAll(/(\d+)-(денн|річн)/g)) out.push({ n: Number(m[1]) });
  return out;
}

const CAL_RE: Record<Cal, RegExp> = {
  lastSunOct5: /останню неділю жовтня п'ятого року/,
  lastSunMar5: /останню неділю березня п'ятого року/,
  firstTueFebSep: /першого вівторка лютого і першого вівторка вересня/,
  sep15: /15 вересня/,
  jan1dec31: /1 січня.*31 грудня/,
};

/** Does the quote state the declared value? Implicit values ("протягом року") carry their reading in `implicit`. */
function stated(c: Claim): string | undefined {
  const v = c.value, q = NORM(c.quote), nums = numerals(c.quote);
  switch (v.k) {
    case "count": return c.implicit || nums.some((x) => "n" in x && x.n === v.n) ? undefined : `no ${v.n} in the quote (found ${JSON.stringify(nums)})`;
    case "share":
      if (v.cmp === "gt") return nums.some((x) => "majority" in x) ? undefined : "no \"більшість\" in the quote";
      if (v.inferredDen) return nums.some((x) => "n" in x && x.n === v.num) ? undefined : `no ${v.num} in the quote`;
      return nums.some((x) => "frac" in x && x.frac[0] * v.den === v.num * x.frac[1]) ? undefined : `no ${v.num}/${v.den} in the quote (found ${JSON.stringify(nums)})`;
    case "points": {
      const ps = [...q.matchAll(/\d+/g)].map((m) => Number(m[0])).filter((n) => n !== 106);
      return JSON.stringify(ps) === JSON.stringify(v.ps) ? undefined : `points ${JSON.stringify(ps)} in the quote`;
    }
    case "date": return CAL_RE[v.cal].test(q) ? undefined : `quote does not match ${CAL_RE[v.cal]}`;
    case "defers": return /конституц/.test(q) ? undefined : "quote does not name the Constitution";
    case "unstated": return nums.some((x) => "n" in x && x.n !== 1 && x.n !== 3) ? "quote states a number" : undefined;
  }
}

// ---------------------------------------------------------------- comparison (mirrored in ConstNumbers.lean)

const sameStart = (a: Value, b: Value) => a.k === "count" && b.k === "count" && (a.start ?? "none") === (b.start ?? "none");

function agree(c: Value, l: Value): boolean {
  if (c.k === "count" && l.k === "count") return c.n === l.n && c.unit === l.unit && sameStart(c, l);
  if (c.k === "share" && l.k === "share") return c.num * l.den === l.num * c.den && c.cmp === l.cmp;
  if (c.k === "points" && l.k === "points") return JSON.stringify(c.ps) === JSON.stringify(l.ps);
  if (c.k === "date" && l.k === "date") return c.cal === l.cal;
  return false;
}

function stricter(d: Dir, c: Value, l: Value): boolean {
  if (c.k === "count" && l.k === "count" && c.unit === l.unit && sameStart(c, l))
    return d === "atLeast" ? l.n > c.n : d === "atMost" ? l.n < c.n : false;
  if (c.k === "share" && l.k === "share" && c.cmp === l.cmp)
    return d === "atLeast" ? l.num * c.den > c.num * l.den : d === "atMost" ? l.num * c.den < c.num * l.den : false;
  return false;
}

/** Points the law cites beyond the Constitution's, when each is a point the Constitution repealed. */
const staleExtra = (c: Value, l: Value, repealed: number[]) =>
  c.k === "points" && l.k === "points" && l.ps.some((p) => !c.ps.includes(p)) &&
  l.ps.filter((p) => !c.ps.includes(p)).every((p) => repealed.includes(p)) && c.ps.every((p) => l.ps.includes(p));

function classify(p: Pair, repealed: number[]): Kind {
  const l = p.law?.value;
  if (!l || l.k === "defers" || l.k === "unstated") return "silent";
  if (agree(p.con.value, l)) return "same";
  if (stricter(p.dir, p.con.value, l)) return "stricter";
  if (staleExtra(p.con.value, l, repealed)) return "stale";
  return "different";
}

// ---------------------------------------------------------------- the texts

const srcs = new Map<string, { lines: Line[]; datred: string }>();
const srcOf = (nreg: string) => {
  let s = srcs.get(nreg);
  if (!s) {
    s = readArchived(nreg);
    if (!s) throw new Error(`${nreg}: not in build/ogd (link build/ogd to the main checkout's archive)`);
    srcs.set(nreg, s);
  }
  return s;
};
const isNote = (t: string) => t.startsWith("{");

/** The nearest "Стаття N." above a paragraph. */
const artOf = (lines: Line[], i: number): string => {
  for (let j = i; j >= 0; j--) {
    const a = lines[j]!.text.match(/^Стаття ([\d^]+)\./);
    if (a) return `ст. ${a[1]}`;
  }
  return "заголовок";
};

/** Article, part and point of a Constitution paragraph: the heading paragraph is part 1, each later paragraph that is
 * not a point ("5) ...") or an editorial note starts the next part. */
function posOf(lines: Line[], i: number): Cite {
  let h = i;
  while (h >= 0 && !/^Стаття [\d^]+\./.test(lines[h]!.text)) h--;
  const art = lines[h]!.text.match(/^Стаття ([\d^]+)\./)![1]!;
  let part = 0, point: number | undefined;
  for (let j = h; j <= i; j++) {
    const t = lines[j]!.text;
    if (isNote(t)) continue;
    const pt = t.match(/^(\d+)(\^\d+)?\) /);
    if (pt && j !== h) point = Number(pt[1]); else { part++; point = undefined; }
  }
  return { art, part, point };
}

const ORDS = ["", "першої", "другої", "третьої", "четвертої", "п'ятої", "шостої", "сьомої", "восьмої", "дев'ятої", "десятої"];

const bad: string[] = [];
const quoteOk = (c: Claim): number | undefined => {
  const { lines } = srcOf(c.nreg);
  const at = `${c.nreg} ${c.art} #${c.anchor}`;
  const hits = lines.flatMap((l, i) => (l.anchor === c.anchor ? [i] : []));
  if (!hits.length) { bad.push(`${at}: no such anchor`); return; }
  const inArt = hits.filter((i) => artOf(lines, i) === c.art);
  if (!inArt.length) { bad.push(`${at}: paragraph is under ${artOf(lines, hits[0]!)}`); return; }
  const i = inArt.find((i) => NORM(lines[i]!.text.replace(/\s+/g, " ")).includes(NORM(c.quote)));
  if (i === undefined) { bad.push(`${at}: quote not found: ${c.quote}`); return; }
  const why = stated(c);
  if (why) bad.push(`${at}: value ${JSON.stringify(c.value)}: ${why}`);
  return i;
};

const constLines = srcOf(CONST).lines;
/** Points of art. N part 1 that the Constitution marks repealed ("{Пункт 23 частини першої статті 106 виключено"). */
const repealedPoints = (art: string) =>
  constLines.flatMap((l) => {
    const m = l.text.match(new RegExp(`^\\{Пункт (\\d+) частини першої статті ${art.replace("^", "\\^")} виключено`));
    return m ? [Number(m[1])] : [];
  });

type Row = { id: string; topic: string; kind: Kind; dir: Dir; con: Claim & { pos: Cite }; law?: Claim; absent?: { nreg: string; what: string }; repealed: number[]; note?: string };
const rows: Row[] = [];
const ids = new Set<string>();
for (const p of PAIRS) {
  if (ids.has(p.id)) bad.push(`${p.id}: duplicate id`); ids.add(p.id);
  const ci = quoteOk(p.con);
  const pos = ci === undefined ? { art: "?" } : posOf(constLines, ci);
  if (p.law) {
    const li = quoteOk(p.law);
    const cite = p.law.cites;
    if (cite && li !== undefined) {
      const text = NORM(srcOf(p.law.nreg).lines[li]!.text);
      const artWord = cite.art.replace("^", "\\^");
      if (!new RegExp(`стат(ті|тею|тях|тями) ([\\d^, і-]+ )?${artWord}`).test(text) && !(cite.art === "76" || cite.art === "141"))
        bad.push(`${p.id}: law paragraph does not cite art. ${cite.art}`);
      const ordForms = (o: string) => [o, o.replace(/ої$/, "ою"), o.replace(/ої$/, "ій")];
      if (cite.part && !ordForms(ORDS[cite.part]!).some((o) => new RegExp(`частин\\S* ${o} статті ${cite.art}`).test(text)))
        bad.push(`${p.id}: law paragraph does not cite part ${cite.part} of art. ${cite.art}`);
      // The cited place must be where the Constitution states the number (a point list sits in a later part, so only
      // the article is compared for points).
      if (cite.art !== pos.art) bad.push(`${p.id}: law cites art. ${cite.art}, the number is in art. ${pos.art}`);
      else if (p.law.value.k !== "points" && cite.part && cite.part !== pos.part) bad.push(`${p.id}: law cites part ${cite.part}, the number is in part ${pos.part}`);
    }
  }
  if (p.absent) {
    const hit = srcOf(p.absent.nreg).lines.find((l) => !isNote(l.text) && p.absent!.pattern.test(l.text));
    if (hit) bad.push(`${p.id}: ${p.absent.nreg} is not silent: [${hit.anchor}] ${hit.text.slice(0, 120)}`);
  }
  const repealed = p.law?.cites ? repealedPoints(p.law.cites.art) : [];
  const got = classify(p, repealed);
  if (got !== p.kind) bad.push(`${p.id}: labelled ${p.kind}, compares as ${got}`);
  rows.push({ id: p.id, topic: p.topic, kind: p.kind, dir: p.dir, con: { ...p.con, pos }, law: p.law, absent: p.absent && { nreg: p.absent.nreg, what: p.absent.what }, repealed, note: p.note });
}

// ---------------------------------------------------------------- every numeral in the Constitution

/** Numerals in розділи I to XIV, with cross-references ("статті 83", "пунктами 1, 4 частини другої"), point labels
 * and section numbers stripped. Ordinals "перш*" are left out (they are mostly "першої сесії"). */
type Found = { art: string; anchor: string; nums: Num[]; text: string; covered: boolean };
const covered = new Set(rows.map((r) => r.con.anchor));
const found: Found[] = [];
{
  let on = false;
  for (let i = 0; i < constLines.length; i++) {
    const t = constLines[i]!.text;
    if (/^Розділ I /.test(t)) on = true;
    if (/^Розділ XV/.test(t)) break;
    if (!on || isNote(t) || /^Розділ /.test(t)) continue;
    const body = t.replace(/^Стаття [\d^]+\.\s*/, "").replace(/^\d+(\^\d+)?\) /, "")
      .replace(/(пункт\S*|частин\S*|стат\S*|розділ\S*)\s+[\d^IVXLC, і-]+(\s+(і|та)\s+[\d^IVXLC]+)?/g, "")
      .replace(/(частин\S*|пункт\S*) \S+ (цієї |статті)/g, "")
      .replace(/№ \S+|\d{2}\.\d{2}\.\d{4}|\d{1,2} \S+ \d{4} року/g, "");
    const nums = numerals(body).filter((x) => !("n" in x) || x.n !== 1 || /\bодн/.test(NORM(body)));
    if (nums.length) found.push({ art: artOf(constLines, i), anchor: constLines[i]!.anchor, nums, text: t, covered: covered.has(constLines[i]!.anchor) });
  }
}
const numCount = found.reduce((s, f) => s + f.nums.length, 0);

// ---------------------------------------------------------------- Lean

const lstr = (s: string) => `"${s.replace(/\\/g, "\\\\").replace(/"/g, '\\"')}"`;
const lval = (v: Value): string => {
  switch (v.k) {
    case "count": return `.count ${v.n} .${v.unit} .${v.start ?? "none"}`;
    case "share": return `.share ${v.num} ${v.den} .${v.cmp}`;
    case "points": return `.points [${v.ps.join(", ")}]`;
    case "date": return `.date .${v.cal}`;
    case "defers": return ".defers";
    case "unstated": return ".unstated";
  }
};
// Fields of a structure instance must start at the first field's column.
const lclaim = (c: Claim) => `\n      { nreg := ${lstr(c.nreg)}, art := ${lstr(c.art)}, anchor := ${lstr(c.anchor)}\n        text := ${lstr(c.quote)}\n        value := ${lval(c.value)} }`;

function lean(): string {
  const datred = (n: string) => srcOf(n).datred;
  const acts = [...new Set(PAIRS.flatMap((p) => [p.con.nreg, p.law?.nreg ?? p.absent!.nreg]))];
  const head = `/-!
# Numbers in the Constitution and in the laws that implement them

Generated by tools/constnum.ts from the official texts (Rada archive editions: ${acts.map((n) => `${n} ${datred(n)}`).join(", ")}).
Do not edit by hand: change \`PAIRS\` in tools/constnum.ts and rerun it. Notes in plain words: docs/constnum-notes.md.

Each \`Pair\` holds a number the Constitution sets (\`con\`) and what an implementing law says about the same thing
(\`law\`), each as a verbatim quote tied to a paragraph anchor; tools/constnum.ts checks every quote word for word and
that the quote states the value. \`classify\` compares the two values; the theorems below prove that every pair listed
as the same agrees, that every pair listed as different, stricter or stale does not agree, and how it differs.

## Assumptions (not in the text)

* A share is compared as a fraction with its comparison: "не менш як дві третини" is \`.share 2 3 .ge\`, "більшість" is
  \`.share 1 2 .gt\`, "половина складу" is \`.share 1 2 .eq\`.
* The NBU Council (Law 679-XIV ст. 10) has nine members: four from the Rada, four from the President, the Governor ex
  officio. Each side's share is 4/9; the quote states the four, the nine is the sum.
* "протягом року", "через рік" are one year; "на наступній черговій сесії" is one session after the preliminary
  approval, "на наступній за нею черговій сесії" two.
* A deadline is compared with its start. The Rules' "офіційного оголошення про обрання не менш як двох третин" and the
  Constitution's "офіційного оголошення результатів виборів" are read as the same day (\`.results\`): under the
  all-proportional Code every seat is filled by the one announcement.
-/
namespace UaLaw.Rules.ConstNumbers

inductive Measure | members | years | months | days | hours | sessions | terms | signatures | times
  deriving DecidableEq, Repr

/-- When a time limit starts counting. -/
inductive Start | none | termination | appointment | publication | results | receipt | detention | proposal | request | decision
  deriving DecidableEq, Repr

/-- ge: "не менш як", eq: "половина складу", gt: "більшість" (more than). -/
inductive Cmp | ge | eq | gt
  deriving DecidableEq, Repr

inductive Cal | lastSunOct5 | lastSunMar5 | firstTueFebSep | sep15 | jan1dec31
  deriving DecidableEq, Repr

inductive Value
  | count (n : Nat) (u : Measure) (s : Start)
  | share (num den : Nat) (c : Cmp)
  /-- Point numbers of an article (who countersigns which acts). -/
  | points (ps : List Nat)
  | date (c : Cal)
  /-- The law cites the Constitution instead of stating the number. -/
  | defers
  /-- The law states the rule without the number. -/
  | unstated
  deriving DecidableEq, Repr

/-- atLeast: a higher number in the law is stricter (ages, experience); atMost: a lower one is (deadlines). -/
inductive Dir | atLeast | atMost | exact
  deriving DecidableEq, Repr

inductive Kind | same | stricter | different | silent | stale
  deriving DecidableEq, Repr

structure Claim where
  nreg : String
  art : String
  anchor : String
  text : String
  value : Value
  deriving Repr

structure Pair where
  topic : String
  dir : Dir
  kind : Kind
  con : Claim
  /-- none: the law has no paragraph on it at all (tools/constnum.ts checks the absence). -/
  law : Option Claim
  /-- Points the Constitution marks repealed in the article the law cites. -/
  repealed : List Nat := []
  deriving Repr

def agree : Value → Value → Bool
  | .count n u s, .count n' u' s' => n == n' && u == u' && s == s'
  | .share a b c, .share a' b' c' => a * b' == a' * b && c == c'
  | .points ps, .points ps' => ps == ps'
  | .date c, .date c' => c == c'
  | _, _ => false

def stricter : Dir → Value → Value → Bool
  | .atLeast, .count n u s, .count n' u' s' => u == u' && s == s' && n' > n
  | .atMost, .count n u s, .count n' u' s' => u == u' && s == s' && n' < n
  | .atLeast, .share a b c, .share a' b' c' => c == c' && a' * b > a * b'
  | .atMost, .share a b c, .share a' b' c' => c == c' && a' * b < a * b'
  | _, _, _ => false

/-- The law cites every point the Constitution does, plus points the Constitution has repealed. -/
def staleExtra (repealed : List Nat) : Value → Value → Bool
  | .points ps, .points ps' =>
    let extra := ps'.filter (fun p => !ps.contains p)
    !extra.isEmpty && extra.all repealed.contains && ps.all ps'.contains
  | _, _ => false

def classify (p : Pair) : Kind :=
  match p.law with
  | none => .silent
  | some l =>
    if l.value == .defers || l.value == .unstated then .silent
    else if agree p.con.value l.value then .same
    else if stricter p.dir p.con.value l.value then .stricter
    else if staleExtra p.repealed p.con.value l.value then .stale
    else .different

def lawValue (p : Pair) : Value := (p.law.map (·.value)).getD .unstated
`;
  const defs = rows.map((r) => `/-- ${r.topic}${r.note ? `. ${r.note.replace(/-\//g, "- /")}` : ""} -/
def ${r.id} : Pair :=
  { topic := ${lstr(r.topic)}, dir := .${r.dir}, kind := .${r.kind}
    con :=${lclaim(r.con)}
    law := ${r.law ? `some${lclaim(r.law)}` : "none"}${r.repealed.length ? `\n    repealed := [${r.repealed.join(", ")}]` : ""} }
`).join("\n");
  const all = `def pairs : List Pair := [${rows.map((r) => r.id).join(", ")}]\n`;
  const by = (k: Kind) => rows.filter((r) => r.kind === k).map((r) => r.id);
  const thms = [
    `/-- Every pair's hand label is what \`classify\` computes. -/\ntheorem labels : pairs.all (fun p => classify p == p.kind) = true := by decide\n`,
    `/-- The pairs listed as the same agree. -/\ntheorem same_agree : [${by("same").join(", ")}].all (fun p => agree p.con.value (lawValue p)) = true := by decide\n`,
    ...by("stricter").map((id) => `/-- ${id}: the law is stricter than the Constitution, in the direction \`dir\`. -/\ntheorem ${id}_stricter : agree ${id}.con.value (lawValue ${id}) = false ∧ stricter ${id}.dir ${id}.con.value (lawValue ${id}) = true := by decide\n`),
    ...by("different").map((id) => `/-- ${id}: the numbers differ and the law is not stricter. -/\ntheorem ${id}_differs : agree ${id}.con.value (lawValue ${id}) = false ∧ stricter ${id}.dir ${id}.con.value (lawValue ${id}) = false := by decide\n`),
    ...by("stale").map((id) => `/-- ${id}: the law cites points the Constitution has repealed. -/\ntheorem ${id}_stale : agree ${id}.con.value (lawValue ${id}) = false ∧ staleExtra ${id}.repealed ${id}.con.value (lawValue ${id}) = true := by decide\n`),
    `/-- The pairs listed as silent: the law has no paragraph, cites the Constitution, or states the rule without the number. -/\ntheorem silent_no_number : [${by("silent").join(", ")}].all (fun p => match lawValue p with | .defers | .unstated => true | _ => false) = true := by decide\n`,
  ];
  // Concrete statements of each difference, in numbers.
  const concrete = `/-- The NBU Council: half of it is not four of nine. -/
theorem nbu_not_half : (1 : Nat) * 9 ≠ 4 * 2 := by decide

/-- Early presidential elections: the same 90 days, from different days. -/
theorem presEarly_start : presEarly.con.value = .count 90 .days .termination ∧ lawValue presEarly = .count 90 .days .appointment := by decide

/-- Amending the Constitution: one session in the Constitution, two in the Rules. -/
theorem amend_sessions : amendNextSession.con.value = .count 1 .sessions .none ∧ lawValue amendNextSession = .count 2 .sessions .none := by decide

/-- Countersignature: the Cabinet law adds point 23 of ст. 106, repealed in 2016. -/
theorem countersign_extra : (match lawValue countersignCab with | .points ps => ps.filter (fun p => p ∉ [5, 18, 21]) | _ => []) = [23] ∧ countersignCab.repealed = [23] := by decide
`;
  return `${head}\n${defs}\n${all}\n${thms.join("\n")}\n${concrete}\nend UaLaw.Rules.ConstNumbers\n`;
}

// ---------------------------------------------------------------- output

if (bad.length) { console.error(bad.join("\n")); process.exit(1); }
const counts = Object.fromEntries((["same", "stricter", "different", "silent", "stale"] as Kind[]).map((k) => [k, rows.filter((r) => r.kind === k).length]));
const leanPath = new URL("../UaLaw/Rules/ConstNumbers.lean", import.meta.url).pathname;
const leanText = lean();
const quotes = rows.reduce((s, r) => s + 1 + (r.law ? 1 : 0), 0);
for (const r of rows) console.log(`${r.kind.padEnd(9)} ${r.id.padEnd(24)} ${r.con.art} #${r.con.anchor} vs ${r.law ? `${r.law.nreg} ${r.law.art} #${r.law.anchor}` : `${r.absent!.nreg} (absent)`}`);
const uncovered = found.filter((f) => !f.covered);
console.log(`\nConstitution розділи I to XIV: ${numCount} numerals in ${found.length} paragraphs; ${found.length - uncovered.length} paragraphs covered by a pair.`);
console.log(`${rows.length} pairs (${JSON.stringify(counts)}), ${quotes} quotes checked word for word.`);
if (process.argv.includes("--check")) {
  let disk = "";
  try { disk = readFileSync(leanPath, "utf8"); } catch {}
  if (disk !== leanText) { console.error(`${leanPath} is stale: rerun node tools/constnum.ts`); process.exit(1); }
  console.log("ConstNumbers.lean is up to date.");
} else {
  writeFileSync(leanPath, leanText);
  const out = {
    editions: Object.fromEntries([...srcs].map(([n, s]) => [n, s.datred])),
    counts: { constitutionNumerals: numCount, constitutionParagraphs: found.length, pairs: rows.length, ...counts },
    pairs: rows,
    uncovered: uncovered.map((f) => ({ art: f.art, anchor: f.anchor, nums: f.nums, text: f.text })),
  };
  writeFileSync(new URL("../build/constnum.json", import.meta.url).pathname, JSON.stringify(out, null, 1));
  console.log(`wrote ${leanPath} and build/constnum.json`);
}
