/-!
# Repeal before replacement (Lexifina E1), measured 12 Dec 2026

Lexifina's E1: a provision is repealed on one day while the provision meant to replace it starts later, so for a while
nothing governs the matter. `node tools/repealgap.ts` looks for it in every act in force in the Rada archive and in the
register cards (docs/repealgap-notes.md). It found no open gap. This file states the cases it raised, each with the
words of the official text that settle it:

* the only repeal timed before its own law's commencement (Law 889-VIII) repealed an act that never entered into force;
* four laws that repeal the old act at their commencement but start the replacing provision later each carry a
  transitional rule that covers exactly the interval.

Each `Quote` is checked by the tool: the text must be a substring of the paragraph at its anchor
(zakon.rada.gov.ua/laws/show/<rada>#<anchor>), and a dated quote (`⟨…⟩, yyyymmdd`) must state that date. A
`-- register` line names a value taken from build/ogd/cards.csv, which the tool compares with the card. Hand-written.
-/
namespace UaLaw.Cases.RepealGap

/-- Words of the official text at one paragraph anchor. -/
structure Quote where
  rada : String
  anchor : String
  text : String

/-- A quote and the day (yyyymmdd) it names. -/
structure Dated where
  quote : Quote
  day : Nat

/-- One handover from an old rule to its replacement: the day the old rule stops applying, the day the replacing rule
starts, and the last day a transitional rule keeps the matter governed in between (`none`: no such rule). Days are
yyyymmdd numbers, so their order is the calendar order. -/
structure Handover where
  oldEnds : Nat
  newStarts : Nat
  bridgedUntil : Option Nat

/-- The matter is ungoverned for at least one day: the old rule stopped before the new one starts and nothing covers
the interval up to the new rule's first day. -/
def Handover.open (h : Handover) : Bool :=
  h.oldEnds < h.newStarts && h.bridgedUntil.all (· < h.newStarts)

/-! ## 1. Law 889-VIII "Про державну службу": the repeal came first, but the repealed law never applied -/

/-- The law's commencement (889-19#n946). -/
def cs_commence : Dated := ⟨⟨"889-19", "n946", "Цей Закон набирає чинності з 1 травня 2016 року"⟩, 20160501⟩
/-- The exception: sub-point 3 of point 2 takes effect on publication (889-19#n950). -/
def cs_early : Quote := ⟨"889-19", "n950", "підпункту 3 пункту 2, підпунктів 1 і 2 пункту 15 цього розділу, які набирають чинності з дня опублікування цього Закону"⟩
/-- Sub-point 3 of point 2: the 2011 Law on civil service, 4050-VI, is repealed (889-19#n954). -/
def cs_repealed : Quote := ⟨"889-19", "n954", "3) Закон України \"Про державну службу\" (Відомості Верховної Ради України, 2012 р., № 26, ст. 273"⟩

-- register 889-19 published 20151231
/-- Publication of Law 889-VIII (Голос України, 31 December 2015): the day the repeal took effect. -/
def cs_published : Nat := 20151231

/-- The repeal of 4050-VI took effect 122 days before Law 889-VIII itself. -/
theorem cs_repeal_first : cs_published < cs_commence.day := by decide

-- register 4050-17 events
/-- The register card of Law 4050-VI: (day, event). Event 4 is adoption, 0 an amendment, 3 loss of force; 1, entry
into force, never occurs: the law was amended five times (5483-VI, 714-VII, 794-VII, 1556-VII, 62-VIII) and repealed
without ever applying. -/
def cs4050_events : List (Nat × Nat) :=
  [(20111117, 4), (20121205, 0), (20131229, 0), (20140302, 0), (20140906, 0), (20141231, 0), (20151231, 3)]

/-- 4050-VI never entered into force, so its early repeal left nothing ungoverned: the 1993 Law 3723-XII governed until
889-VIII started on 1 May 2016 (its card: `20160501:38:889-19`). -/
theorem cs4050_never_in_force : cs4050_events.all (·.2 != 1) = true := by decide

/-! ## 2. Bridged handovers: the old act goes at commencement, one replacing provision starts later -/

/-- Law 1697-VII "Про прокуратуру": the 1991 law goes on 15 July 2015 except its art. 13 on local prosecutor's offices,
which goes on 15 December 2015, the day the new art. 12 on local prosecutor's offices starts. -/
def pr_commence : Dated := ⟨⟨"1697-18", "n866", "Цей Закон набирає чинності з 15 липня 2015 року"⟩, 20150715⟩
def pr_oldArt13 : Dated := ⟨⟨"1697-18", "n869", "статті 13 щодо функціонування в системі органів прокуратури міських, районних, міжрайонних, районних у містах прокуратур, яка втрачає чинність з 15 грудня 2015 року"⟩, 20151215⟩
def pr_newArt12 : Dated := ⟨⟨"1697-18", "n1923", "статті 12 та Додатка до цього Закону щодо переліку та територіальної юрисдикції місцевих прокуратур, які набирають чинності з 15 грудня 2015 року"⟩, 20151215⟩
def prosecutors : Handover := ⟨pr_oldArt13.day, pr_newArt12.day, none⟩
theorem prosecutors_same_day : pr_oldArt13.day = pr_newArt12.day := by decide
theorem prosecutors_closed : prosecutors.open = false := by decide

/-- Air Code 3393-VI: the 1993 code goes when the new one starts (90 days after publication), its art. 9 on the
accident investigation body starts on 1 January 2012, and until then the civil aviation authority does that work. -/
-- register 3393-17 inForce 20110916
def air_commence : Nat := 20110916
def air_art9 : Dated := ⟨⟨"3393-17", "n1230", "крім статті 9 цього Закону, яка набирає чинності з 1 січня 2012 року"⟩, 20120101⟩
def air_bridge : Dated := ⟨⟨"3393-17", "n1231", "Установити, що до 1 січня 2012 року функції Експертної установи з розслідування авіаційних подій здійснюються уповноваженим органом з питань цивільної авіації"⟩, 20120101⟩
def air_oldCode : Quote := ⟨"3393-17", "n1234", "Визнати таким, що втратив чинність з дня набрання чинності цим Кодексом, Повітряний кодекс України"⟩
def airInvestigation : Handover := ⟨air_commence, air_art9.day, some air_bridge.day⟩
theorem air_open_without_bridge : ({ airInvestigation with bridgedUntil := none } : Handover).open = true := by decide
theorem air_closed : airInvestigation.open = false := by decide

/-- Law 1909-IX "Про страхування": the 1996 law goes on 1 January 2024, section XII on selling insurance (brokers and
agents) starts on 1 January 2025, and point 5 keeps intermediaries governed "до дня введення в дію розділу XII". -/
def ins_commence : Dated := ⟨⟨"1909-20", "n2316", "вводиться в дію з 1 січня 2024 року"⟩, 20240101⟩
def ins_old : Quote := ⟨"1909-20", "n2320", "Визнати таким, що втратив чинність з дня введення в дію цього Закону, Закон України \"Про страхування\""⟩
def ins_sectionXII : Dated := ⟨⟨"1909-20", "n2318", "розділу XII \"Реалізація страхових та перестрахових продуктів\", який вводиться в дію з 1 січня 2025 року"⟩, 20250101⟩
def ins_bridge : Quote := ⟨"1909-20", "n2672", "з дня введення в дію цього Закону і до дня введення в дію розділу XII \"Реалізація страхових та перестрахових продуктів\" щодо діяльності страхових посередників застосовуються такі положення"⟩
def insuranceIntermediaries : Handover := ⟨ins_commence.day, ins_sectionXII.day, some ins_sectionXII.day⟩
theorem ins_open_without_bridge : ({ insuranceIntermediaries with bridgedUntil := none } : Handover).open = true := by decide
theorem ins_closed : insuranceIntermediaries.open = false := by decide

/-- Law 3720-IX on motor third-party insurance: the 2004 law goes on 1 January 2025, art. 11 on concluding the contract
starts on 1 January 2026, and point 4 sets how contracts are concluded until then. -/
def mtpl_commence : Dated := ⟨⟨"3720-20", "n776", "вводиться в дію з 1 січня 2025 року"⟩, 20250101⟩
def mtpl_old : Quote := ⟨"3720-20", "n781", "Визнати таким, що втратив чинність з дня введення в дію цього Закону"⟩
def mtpl_art11 : Dated := ⟨⟨"3720-20", "n777", "статті 11, яка вводиться в дію з 1 січня 2026 року"⟩, 20260101⟩
def mtpl_bridge : Quote := ⟨"3720-20", "n895", "До введення в дію статті 11 цього Закону укладення договору обов’язкового страхування цивільно-правової відповідальності здійснюється в такому порядку"⟩
def mtplContracts : Handover := ⟨mtpl_commence.day, mtpl_art11.day, some mtpl_art11.day⟩
theorem mtpl_open_without_bridge : ({ mtplContracts with bridgedUntil := none } : Handover).open = true := by decide
theorem mtpl_closed : mtplContracts.open = false := by decide

/-- Every handover the detector raised and we read is closed. -/
theorem all_closed : [prosecutors, airInvestigation, insuranceIntermediaries, mtplContracts].all (!·.open) = true := by decide

end UaLaw.Cases.RepealGap
