/-!
# Procedural time limits: appeal, cassation, review, across the procedure codes

Hand-encoded from the official texts in the Rada archive: the Civil Procedure Code (ЦПК, 1618-15, edition 25.11.2026),
the Commercial Procedure Code (ГПК, 1798-12, edition 25.11.2026), the Code of Administrative Procedure (КАС, 2747-15,
edition 23.10.2026), the Criminal Procedure Code (КПК, 4651-17, edition 28.11.2026) and the Code of Administrative
Offences (КУпАП, 8073-10, edition 15.11.2026, ст. 287 to 297^2). Notes in plain words: docs/deadlines-notes.md.

Every number sits in one row of `table`, next to the article, the paragraph anchor and a verbatim quote.
tools/rules-deadlines.ts reads the rows from this file and fails unless each quote is found word for word in the
paragraph with that anchor, under that article, and the quote states exactly one time limit, equal to the row's.
Other facts the model relies on (who the one-year cap binds, when a term starts) are quoted in the checker with the
Lean snippet that encodes them.

## Assumptions (not in the text)

* Time is whole days from an epoch. A term of n days from an event on day e ends on day e + n: the day of the event
  is not counted (ЦПК 123 ч. 1 #n6868, ГПК 116 ч. 1 #n2314, КАС 120 ч. 1 #n10384: "Перебіг процесуального строку
  починається з наступного дня"). The move of a last day off a weekend or holiday is not modelled.
* "Одного року" is 365 days. A month is the calendar month (ends on the same date), modelled only in `monthLen`.
* "Не вручені у день його проголошення або складення" is read as: served on a later day than the day the term
  started from.
* The verdicts say what the text gives a filer; "goodReason" means the court may renew for other good reasons
  (ЦПК 354 ч. 3 and its parallels), which the model does not decide.
-/
namespace UaLaw.Rules.Deadlines

inductive Code | tspk | hpk | kas | kpk | kupap
  deriving DecidableEq, Repr

inductive TUnit | day | month | year
  deriving DecidableEq, Repr

/-- The procedural steps compared. The first group exists in ЦПК, ГПК and КАС; the rest are code-specific. -/
inductive Step
  /-- Appeal against the judgment (рішення; КПК: вирок; КУпАП 294: постанова судді). -/
  | appealJudgment
  /-- Appeal against a ruling (ухвала). -/
  | appealRuling
  /-- Renewal as of right when the full judgment or ruling was served late: the window from service. -/
  | lateJudgment | lateRuling
  | cassation | lateCassation
  /-- The outer limit: no appeal or cassation after this long from the full judgment, whatever the reason. -/
  | appealCap | cassationCap
  /-- After the court leaves a late complaint without movement: time to ask for renewal. -/
  | renewalAsk | cassationRenewalAsk
  /-- The court's time to decide an appeal or cassation, and the extension it may grant. -/
  | hearAppealJudgment | hearAppealRuling | hearAppealExtra
  | hearCassationJudgment | hearCassationRuling
  /-- Review: newly discovered circumstances, a Constitutional Court decision, an international court's decision. -/
  | reviewNew | reviewConstCourt | reviewIntl
  /-- Review: outer limits from the judgment's entry into force, and the exception after the ten years. -/
  | reviewCapNew | reviewCapOther | reviewIntlAfterCap
  /-- ЦПК 354: adoption judgments. -/
  | appealAdoption
  /-- КПК 395: rulings of the investigating judge, and detention rulings during trial; КПК 422^1 their hearing. -/
  | appealInvestigatingJudge | appealDetention | hearDetentionAppeal
  /-- КПК 117: renewal after martial law for art. 615 proceedings. -/
  | renewalMartial
  /-- КУпАП 289, 292: complaint against a body's ruling (general, and the photo-recorded kinds), and its hearing. -/
  | offenceComplaint | offenceComplaintPhoto | hearOffenceComplaint
  /-- КАС 286: claim against a body's offence ruling (general, and road safety), first instance, appeal, hearing. -/
  | offenceClaim | offenceClaimRoad | offenceClaimFirst | offenceClaimAppeal | hearOffenceClaimAppeal
  deriving DecidableEq, Repr

structure Row where
  code : Code
  step : Step
  n : Nat
  unit : TUnit
  art : String
  anchor : String
  quote : String

/-- One row: code, step, the number, its unit, the article, the paragraph anchor, the verbatim quote. Keep each row
on one line: tools/rules-deadlines.ts parses them. -/
def r (code : Code) (step : Step) (n : Nat) (unit : TUnit) (art anchor quote : String) : Row :=
  { code, step, n, unit, art, anchor, quote }

def table : List Row := [
  -- ЦПК (1618-15)
  r .tspk .appealJudgment 30 .day "354" "n8570" "Апеляційна скарга на рішення суду подається протягом тридцяти днів",
  r .tspk .appealRuling 15 .day "354" "n8570" "а на ухвалу суду - протягом п’ятнадцяти днів з дня його (її) проголошення",
  r .tspk .appealAdoption 10 .day "354" "n10526" "Апеляційна скарга на рішення суду про усиновлення дитини подається протягом десяти днів з дня його проголошення",
  r .tspk .lateJudgment 30 .day "354" "n8573" "на рішення суду - якщо апеляційна скарга подана протягом тридцяти днів з дня вручення йому повного рішення суду",
  r .tspk .lateRuling 15 .day "354" "n8574" "на ухвали суду - якщо апеляційна скарга подана протягом п’ятнадцяти днів з дня вручення йому відповідної ухвали суду",
  r .tspk .appealCap 1 .year "358" "n8617" "якщо апеляційна скарга подана після спливу одного року з дня складення повного судового рішення",
  r .tspk .renewalAsk 10 .day "357" "n8601" "При цьому протягом десяти днів з дня вручення ухвали особа має право звернутися до суду апеляційної інстанції з заявою про поновлення строку",
  r .tspk .hearAppealJudgment 60 .day "371" "n8700" "Апеляційна скарга на рішення суду першої інстанції має бути розглянута протягом шістдесяти днів",
  r .tspk .hearAppealRuling 30 .day "371" "n8700" "апеляційна скарга на ухвалу суду першої інстанції - протягом тридцяти днів",
  r .tspk .hearAppealExtra 15 .day "371" "n8701" "може продовжити строк розгляду справи, але не більш як на п’ятнадцять днів",
  r .tspk .cassation 30 .day "390" "n8810" "Касаційна скарга на судове рішення подається протягом тридцяти днів з дня його проголошення.",
  r .tspk .lateCassation 30 .day "390" "n8812" "якщо касаційна скарга подана протягом тридцяти днів з дня вручення йому такого судового рішення",
  r .tspk .cassationCap 1 .year "394" "n8856" "якщо касаційна скарга подана після спливу одного року з дня складення повного судового рішення",
  r .tspk .cassationRenewalAsk 10 .day "393" "n8838" "протягом десяти днів з дня вручення ухвали про залишення касаційної скарги без руху",
  r .tspk .hearCassationJudgment 60 .day "407" "n8952" "має бути розглянута протягом шістдесяти днів",
  r .tspk .hearCassationRuling 30 .day "407" "n8952" "- протягом тридцяти днів з дня постановлення ухвали про відкриття касаційного провадження у справі",
  r .tspk .reviewNew 30 .day "424" "n10474" "учасниками справи протягом тридцяти днів з дня, коли особа дізналася або могла дізнатися про існування обставин",
  r .tspk .reviewConstCourt 30 .day "424" "n10477" "учасниками справи протягом тридцяти днів з дня офіційного оприлюднення відповідного рішення Конституційного Суду України",
  r .tspk .reviewIntl 30 .day "424" "n10478" "не пізніше тридцяти днів з дня, коли така особа дізналася або могла дізнатися про набуття цим рішенням статусу остаточного",
  r .tspk .reviewCapNew 3 .year "424" "n10481" "не пізніше трьох років з дня набрання таким судовим рішенням законної сили",
  r .tspk .reviewCapOther 10 .year "424" "n10482" "не пізніше десяти років з дня набрання таким судовим рішенням законної сили",
  r .tspk .reviewIntlAfterCap 30 .day "424" "n10483" "подана протягом тридцяти днів з дня, коли така особа дізналася або могла дізнатися про набуття цим рішенням статусу остаточного",
  -- ГПК (1798-12)
  r .hpk .appealJudgment 20 .day "256" "n3544" "Апеляційна скарга на рішення суду подається протягом двадцяти днів",
  r .hpk .appealRuling 10 .day "256" "n3544" "а на ухвалу суду - протягом десяти днів з дня його (її) проголошення",
  r .hpk .lateJudgment 20 .day "256" "n3547" "рішення суду - якщо апеляційна скарга подана протягом двадцяти днів з дня вручення йому повного рішення суду",
  r .hpk .lateRuling 10 .day "256" "n3548" "ухвали суду - якщо апеляційна скарга подана протягом десяти днів з дня вручення йому відповідної ухвали суду",
  r .hpk .appealCap 1 .year "261" "n3592" "якщо апеляційна скарга подана після спливу одного року з дня складення повного судового рішення",
  r .hpk .renewalAsk 10 .day "260" "n3576" "При цьому протягом десяти днів з дня вручення ухвали особа має право звернутися до суду апеляційної інстанції із заявою про поновлення строку",
  r .hpk .hearAppealJudgment 60 .day "273" "n3680" "Апеляційна скарга на рішення суду першої інстанції розглядається протягом шістдесяти днів",
  r .hpk .hearAppealRuling 30 .day "273" "n3681" "Апеляційна скарга на ухвалу суду першої інстанції розглядається протягом тридцяти днів",
  r .hpk .cassation 20 .day "288" "n3782" "Касаційна скарга на судове рішення подається протягом двадцяти днів з дня його проголошення.",
  r .hpk .lateCassation 20 .day "288" "n3784" "якщо касаційна скарга подана протягом двадцяти днів з дня вручення йому такого судового рішення",
  r .hpk .cassationCap 1 .year "293" "n3832" "якщо касаційна скарга подана після спливу одного року з дня складення повного судового рішення",
  r .hpk .cassationRenewalAsk 10 .day "292" "n3810" "протягом десяти днів з дня вручення ухвали про залишення касаційної скарги без руху",
  r .hpk .hearCassationJudgment 60 .day "306" "n3918" "має бути розглянута протягом шістдесяти днів",
  r .hpk .hearCassationRuling 30 .day "306" "n3918" "- протягом тридцяти днів з дня постановлення ухвали про відкриття касаційного провадження у справі",
  r .hpk .reviewNew 30 .day "321" "n5111" "учасниками справи протягом тридцяти днів з дня, коли особа дізналася або могла дізнатися про існування обставин",
  r .hpk .reviewConstCourt 30 .day "321" "n5114" "учасниками справи протягом тридцяти днів з дня офіційного оприлюднення відповідного рішення Конституційного Суду України",
  r .hpk .reviewIntl 30 .day "321" "n5115" "не пізніше тридцяти днів з дня, коли така особа дізналася або могла дізнатися про набуття цим рішенням статусу остаточного",
  r .hpk .reviewCapNew 3 .year "321" "n5118" "не пізніше трьох років з дня набрання таким судовим рішенням законної сили",
  r .hpk .reviewCapOther 10 .year "321" "n5119" "не пізніше десяти років з дня набрання таким судовим рішенням законної сили",
  r .hpk .reviewIntlAfterCap 30 .day "321" "n5120" "подана протягом тридцяти днів з дня, коли така особа дізналася або могла дізнатися про набуття цим рішенням статусу остаточного",
  -- КАС (2747-15)
  r .kas .appealJudgment 30 .day "295" "n11904" "Апеляційна скарга на рішення суду подається протягом тридцяти днів",
  r .kas .appealRuling 15 .day "295" "n11904" "а на ухвалу суду - протягом п’ятнадцяти днів з дня його (її) проголошення",
  r .kas .lateJudgment 30 .day "295" "n11907" "на рішення суду - якщо апеляційна скарга подана протягом тридцяти днів з дня вручення йому повного рішення суду",
  r .kas .lateRuling 15 .day "295" "n11908" "на ухвалу суду - якщо апеляційна скарга подана протягом п’ятнадцяти днів з дня вручення йому відповідної ухвали суду",
  r .kas .appealCap 1 .year "299" "n11950" "якщо апеляційна скарга прокурора, суб’єкта владних повноважень подана після спливу одного року з дня складення повного судового рішення",
  r .kas .renewalAsk 10 .day "298" "n11936" "При цьому протягом десяти днів з дня вручення ухвали особа має право звернутися до суду апеляційної інстанції з заявою про поновлення строку",
  r .kas .hearAppealJudgment 60 .day "309" "n12013" "Апеляційна скарга на рішення суду першої інстанції має бути розглянута протягом шістдесяти днів",
  r .kas .hearAppealRuling 30 .day "309" "n12013" "апеляційна скарга на ухвалу суду першої інстанції - протягом тридцяти днів",
  r .kas .hearAppealExtra 15 .day "309" "n12014" "може продовжити строк розгляду справи, але не більш як на п’ятнадцять днів",
  r .kas .cassation 30 .day "329" "n12142" "Касаційна скарга на судове рішення подається протягом тридцяти днів з дня його проголошення.",
  r .kas .lateCassation 30 .day "329" "n12144" "якщо касаційна скарга подана протягом тридцяти днів з дня вручення йому такого судового рішення",
  r .kas .cassationCap 1 .year "333" "n12187" "якщо касаційна скарга прокурора, суб’єкта владних повноважень подана після спливу одного року з дня складення повного судового рішення",
  r .kas .cassationRenewalAsk 10 .day "332" "n12166" "протягом десяти днів з дня вручення ухвали про залишення касаційної скарги без руху",
  r .kas .hearCassationJudgment 60 .day "342" "n12242" "має бути розглянута протягом шістдесяти днів",
  r .kas .hearCassationRuling 30 .day "342" "n12242" "- протягом тридцяти днів з дня постановлення ухвали про відкриття касаційного провадження у справі",
  r .kas .reviewNew 30 .day "363" "n13919" "учасниками справи протягом тридцяти днів з дня, коли особа дізналася або повинна була дізнатися про існування таких обставин",
  r .kas .reviewConstCourt 30 .day "363" "n13922" "учасниками справи протягом тридцяти днів з дня офіційного оприлюднення відповідного рішення Конституційного Суду України",
  r .kas .reviewIntl 30 .day "363" "n13924" "протягом тридцяти днів з дня, коли особа дізналася або повинна була дізнатися про набуття цим рішенням статусу остаточного",
  r .kas .reviewCapNew 3 .year "363" "n13926" "не пізніше трьох років з дня набрання таким судовим рішенням законної сили",
  r .kas .reviewCapOther 10 .year "363" "n13927" "не пізніше десяти років з дня набрання таким судовим рішенням законної сили",
  r .kas .reviewIntlAfterCap 30 .day "363" "n13928" "подана протягом тридцяти днів з дня, коли така особа дізналася або могла дізнатися про набуття цим рішенням статусу остаточного",
  r .kas .offenceClaimFirst 10 .day "286" "n11773" "вирішується місцевими загальними судами як адміністративними судами протягом десяти днів з дня відкриття провадження у справі",
  r .kas .offenceClaim 10 .day "286" "n11774" "може бути подано протягом десяти днів з дня ухвалення відповідного рішення (постанови)",
  r .kas .offenceClaimRoad 10 .day "286" "n11774" "у сфері забезпечення безпеки дорожнього руху, у тому числі зафіксовані в автоматичному режимі, - протягом десяти днів з дня вручення такого рішення (постанови)",
  r .kas .offenceClaimAppeal 10 .day "286" "n11780" "Апеляційні скарги на судові рішення у справах, визначених цією статтею, можуть бути подані протягом десяти днів з дня його проголошення.",
  r .kas .hearOffenceClaimAppeal 10 .day "286" "n11781" "Суд апеляційної інстанції розглядає справу у десятиденний строк після закінчення строку апеляційного оскарження",
  -- КПК (4651-17)
  r .kpk .appealJudgment 30 .day "395" "n3284" "на вирок або ухвалу про застосування чи відмову у застосуванні примусових заходів медичного або виховного характеру - протягом тридцяти днів з дня їх проголошення",
  r .kpk .appealDetention 5 .day "395" "n6917" "- протягом п’яти днів з дня її оголошення",
  r .kpk .appealRuling 7 .day "395" "n3285" "на інші ухвали суду першої інстанції - протягом семи днів з дня її оголошення",
  r .kpk .appealInvestigatingJudge 5 .day "395" "n3286" "на ухвалу слідчого судді - протягом п’яти днів з дня її оголошення",
  r .kpk .hearDetentionAppeal 3 .day "422^1" "n6928" "розглядаються не пізніш як через три дні після їх надходження до суду апеляційної інстанції",
  r .kpk .cassation 3 .month "426" "n3508" "Касаційна скарга на судові рішення може бути подана протягом трьох місяців з дня проголошення судового рішення судом апеляційної інстанції",
  r .kpk .reviewNew 3 .month "461" "n3732" "Заяву про перегляд судового рішення за нововиявленими обставинами може бути подано протягом трьох місяців",
  r .kpk .reviewConstCourt 30 .day "461" "n5831" "протягом тридцяти днів із дня офіційного оприлюднення відповідного рішення Конституційного Суду України",
  r .kpk .reviewIntl 30 .day "461" "n5832" "не пізніше тридцяти днів із дня, коли така особа дізналася або могла дізнатися про набуття цим рішенням статусу остаточного",
  r .kpk .renewalMartial 60 .day "117" "n7148" "може бути поновлений, якщо заінтересована особа подала клопотання не пізніше 60 днів з дня припинення чи скасування воєнного стану",
  -- КУпАП (8073-10)
  r .kupap .offenceComplaint 10 .day "289" "n4503" "може бути подано протягом десяти днів з дня винесення постанови",
  r .kupap .offenceComplaintPhoto 10 .day "289" "n4503" "- протягом десяти днів з дня набрання постановою законної сили",
  r .kupap .hearOffenceComplaint 10 .day "292" "n4512" "розглядається правомочними органами (посадовими особами) в десятиденний строк з дня її надходження",
  r .kupap .appealJudgment 10 .day "294" "n4524" "Постанова судді у справі про адміністративне правопорушення може бути оскаржена протягом десяти днів з дня винесення постанови",
  r .kupap .hearAppealJudgment 20 .day "294" "n4527" "Апеляційний перегляд здійснюється суддею апеляційного суду протягом двадцяти днів з дня надходження справи до суду.",
  r .kupap .reviewIntl 1 .month "297^2" "n4554" "може бути подана не пізніше одного місяця з дня, коли особі, на користь якої постановлено рішення міжнародної судової установи"
]

/-- The term a code sets for a step, if any. -/
def term? (c : Code) (s : Step) : Option (Nat × TUnit) :=
  (table.find? fun x => x.code == c && x.step == s).map fun x => (x.n, x.unit)

/-- The number alone (0 when the code is silent); used where the unit is known to be days or years. -/
def num (c : Code) (s : Step) : Nat := ((term? c s).map (·.1)).getD 0

def trio : List Code := [.tspk, .hpk, .kas]

/-! ## Theorems: the table -/

/-- No code states two terms for the same step in the table: `term?` is well defined. -/
theorem table_keys_unique : (table.map fun x => (x.code, x.step)).Nodup := by decide +kernel

theorem table_size : table.length = 84 := by decide

/-- ЦПК, as read: appeal 30 days on a judgment and 15 on a ruling, 10 on an adoption judgment; the same windows from
late service; one-year cap; cassation 30 days; hearings 60 and 30 days (extension 15); review 30 days, capped at 3 or
10 years. -/
theorem tspk_terms :
    [term? .tspk .appealJudgment,
      term? .tspk .appealRuling,
      term? .tspk .appealAdoption,
      term? .tspk .lateJudgment,
      term? .tspk .lateRuling,
      term? .tspk .appealCap,
      term? .tspk .renewalAsk,
      term? .tspk .hearAppealJudgment,
      term? .tspk .hearAppealRuling,
      term? .tspk .hearAppealExtra,
      term? .tspk .cassation,
      term? .tspk .lateCassation,
      term? .tspk .cassationCap,
      term? .tspk .cassationRenewalAsk,
      term? .tspk .hearCassationJudgment,
      term? .tspk .hearCassationRuling,
      term? .tspk .reviewNew,
      term? .tspk .reviewConstCourt,
      term? .tspk .reviewIntl,
      term? .tspk .reviewCapNew,
      term? .tspk .reviewCapOther,
      term? .tspk .reviewIntlAfterCap] =
    [some (30, .day),
      some (15, .day),
      some (10, .day),
      some (30, .day),
      some (15, .day),
      some (1, .year),
      some (10, .day),
      some (60, .day),
      some (30, .day),
      some (15, .day),
      some (30, .day),
      some (30, .day),
      some (1, .year),
      some (10, .day),
      some (60, .day),
      some (30, .day),
      some (30, .day),
      some (30, .day),
      some (30, .day),
      some (3, .year),
      some (10, .year),
      some (30, .day)] := by
  decide +kernel

/-- ГПК, as read: appeal 20 and 10 days, cassation 20; everything after filing (hearings, review, caps) as in ЦПК,
but no extension of the appeal hearing. -/
theorem hpk_terms :
    [term? .hpk .appealJudgment,
      term? .hpk .appealRuling,
      term? .hpk .lateJudgment,
      term? .hpk .lateRuling,
      term? .hpk .appealCap,
      term? .hpk .renewalAsk,
      term? .hpk .hearAppealJudgment,
      term? .hpk .hearAppealRuling,
      term? .hpk .hearAppealExtra,
      term? .hpk .cassation,
      term? .hpk .lateCassation,
      term? .hpk .cassationCap,
      term? .hpk .cassationRenewalAsk,
      term? .hpk .hearCassationJudgment,
      term? .hpk .hearCassationRuling,
      term? .hpk .reviewNew,
      term? .hpk .reviewConstCourt,
      term? .hpk .reviewIntl,
      term? .hpk .reviewCapNew,
      term? .hpk .reviewCapOther,
      term? .hpk .reviewIntlAfterCap] =
    [some (20, .day),
      some (10, .day),
      some (20, .day),
      some (10, .day),
      some (1, .year),
      some (10, .day),
      some (60, .day),
      some (30, .day),
      (none : Option (Nat × TUnit)),
      some (20, .day),
      some (20, .day),
      some (1, .year),
      some (10, .day),
      some (60, .day),
      some (30, .day),
      some (30, .day),
      some (30, .day),
      some (30, .day),
      some (3, .year),
      some (10, .year),
      some (30, .day)] := by
  decide +kernel

/-- КАС, as read: the ЦПК numbers (the cap binds only a prosecutor or an authority, see `kas_private_never_barred`),
plus the 10-day chain of ст. 286 for offence rulings. -/
theorem kas_terms :
    [term? .kas .appealJudgment,
      term? .kas .appealRuling,
      term? .kas .lateJudgment,
      term? .kas .lateRuling,
      term? .kas .appealCap,
      term? .kas .renewalAsk,
      term? .kas .hearAppealJudgment,
      term? .kas .hearAppealRuling,
      term? .kas .hearAppealExtra,
      term? .kas .cassation,
      term? .kas .lateCassation,
      term? .kas .cassationCap,
      term? .kas .cassationRenewalAsk,
      term? .kas .hearCassationJudgment,
      term? .kas .hearCassationRuling,
      term? .kas .reviewNew,
      term? .kas .reviewConstCourt,
      term? .kas .reviewIntl,
      term? .kas .reviewCapNew,
      term? .kas .reviewCapOther,
      term? .kas .reviewIntlAfterCap,
      term? .kas .offenceClaim,
      term? .kas .offenceClaimRoad,
      term? .kas .offenceClaimFirst,
      term? .kas .offenceClaimAppeal,
      term? .kas .hearOffenceClaimAppeal] =
    [some (30, .day),
      some (15, .day),
      some (30, .day),
      some (15, .day),
      some (1, .year),
      some (10, .day),
      some (60, .day),
      some (30, .day),
      some (15, .day),
      some (30, .day),
      some (30, .day),
      some (1, .year),
      some (10, .day),
      some (60, .day),
      some (30, .day),
      some (30, .day),
      some (30, .day),
      some (30, .day),
      some (3, .year),
      some (10, .year),
      some (30, .day),
      some (10, .day),
      some (10, .day),
      some (10, .day),
      some (10, .day),
      some (10, .day)] := by
  decide +kernel

/-- КПК, as read: verdict 30 days, other trial rulings 7, investigating judge and detention rulings 5; cassation and
newly discovered circumstances 3 months; exceptional circumstances 30 days. No outer cap, no time to hear an appeal
or cassation (except detention rulings, 3 days), no late-service window (the term starts from service instead,
`kpkStart`). -/
theorem kpk_terms :
    [term? .kpk .appealJudgment,
      term? .kpk .appealRuling,
      term? .kpk .appealInvestigatingJudge,
      term? .kpk .appealDetention,
      term? .kpk .hearDetentionAppeal,
      term? .kpk .cassation,
      term? .kpk .reviewNew,
      term? .kpk .reviewConstCourt,
      term? .kpk .reviewIntl,
      term? .kpk .renewalMartial,
      term? .kpk .appealCap,
      term? .kpk .cassationCap,
      term? .kpk .lateJudgment,
      term? .kpk .hearAppealJudgment,
      term? .kpk .hearCassationJudgment] =
    [some (30, .day),
      some (7, .day),
      some (5, .day),
      some (5, .day),
      some (3, .day),
      some (3, .month),
      some (3, .month),
      some (30, .day),
      some (30, .day),
      some (60, .day),
      (none : Option (Nat × TUnit)),
      (none : Option (Nat × TUnit)),
      (none : Option (Nat × TUnit)),
      (none : Option (Nat × TUnit)),
      (none : Option (Nat × TUnit))] := by
  decide +kernel

/-- КУпАП, as read: 10 days to complain about a body's ruling (from the ruling, or for the photo-recorded kinds from
its entry into force), 10 days to hear it; 10 days to appeal a judge's ruling, 20 days to hear the appeal; review
on an international court's decision one month. No cassation, no outer cap. -/
theorem kupap_terms :
    [term? .kupap .offenceComplaint,
      term? .kupap .offenceComplaintPhoto,
      term? .kupap .hearOffenceComplaint,
      term? .kupap .appealJudgment,
      term? .kupap .hearAppealJudgment,
      term? .kupap .reviewIntl,
      term? .kupap .cassation,
      term? .kupap .appealCap] =
    [some (10, .day),
      some (10, .day),
      some (10, .day),
      some (10, .day),
      some (20, .day),
      some (1, .month),
      (none : Option (Nat × TUnit)),
      (none : Option (Nat × TUnit))] := by
  decide +kernel

/-! ## Theorems: divergences between ЦПК, ГПК and КАС -/

/-- Steps before filing: ГПК is shorter than ЦПК and КАС, which agree. -/
def filingSteps : List Step :=
  [.appealJudgment, .appealRuling, .lateJudgment, .lateRuling, .cassation, .lateCassation]

/-- Steps after filing and review: the three codes agree. -/
def sharedSteps : List Step :=
  [.appealCap, .cassationCap, .renewalAsk, .cassationRenewalAsk, .hearAppealJudgment, .hearAppealRuling,
    .hearCassationJudgment, .hearCassationRuling, .reviewNew, .reviewConstCourt, .reviewIntl, .reviewCapNew,
    .reviewCapOther, .reviewIntlAfterCap]

theorem hpk_shorter_to_file :
    filingSteps.all (fun s => num .hpk s < num .tspk s && term? .tspk s == term? .kas s &&
      (term? .hpk s).isSome) = true ∧
    filingSteps.map (fun s => (num .tspk s, num .hpk s)) =
      [(30, 20), (15, 10), (30, 20), (15, 10), (30, 20), (30, 20)] := by decide +kernel

theorem trio_agree_after_filing :
    sharedSteps.all (fun s => (term? .tspk s).isSome && term? .tspk s == term? .hpk s &&
      term? .tspk s == term? .kas s) = true := by decide +kernel

/-- The one step after filing where they differ: ЦПК 371 ч. 2 and КАС 309 ч. 2 let the appeal court extend the
hearing by up to 15 days; ГПК 273 has no such part. -/
theorem hpk_no_hearing_extension :
    term? .tspk .hearAppealExtra = some (15, .day) ∧ term? .kas .hearAppealExtra = some (15, .day) ∧
    term? .hpk .hearAppealExtra = none := by decide +kernel

/-- Internal consistency: in each of the three codes the late-service window equals the ordinary term, for the
judgment, the ruling and the cassation. -/
theorem late_window_equals_term :
    trio.all (fun c => num c .lateJudgment == num c .appealJudgment && num c .lateRuling == num c .appealRuling &&
      num c .lateCassation == num c .cassation) = true := by decide +kernel

/-- The international-court review: 30 days in ЦПК, ГПК, КАС and КПК, one calendar month in КУпАП 297^2. -/
theorem intl_review_units :
    [Code.tspk, .hpk, .kas, .kpk].all (fun c => term? c .reviewIntl == some (30, .day)) = true ∧
    term? .kupap .reviewIntl = some (1, .month) := by decide +kernel

/-- Days in a calendar month (month 1 to 12). A one-month term from the 1st ends after this many days. -/
def monthLen (leap : Bool) : Nat → Nat
  | 2 => if leap then 29 else 28
  | 4 | 6 | 9 | 11 => 30
  | _ => 31

/-- So the КУпАП month is shorter than 30 days when it runs through February and longer through a 31-day month. -/
theorem month_vs_thirty : monthLen false 2 < 30 ∧ monthLen true 2 < 30 ∧ 30 < monthLen false 1 := by decide

/-! ## The appeal and cassation clock in ЦПК, ГПК and КАС -/

/-- A first-instance decision on a day line. `fullLater`: only the short decision (вступна і резолютивна частини)
was announced, or the case was decided without notice (КАС: in written proceedings), so the term runs from the
full text (ЦПК 354 #n8571, ГПК 256 #n3545, КАС 295 #n11905). -/
structure Decision where
  announced : Nat
  fullLater : Bool := false
  fullMade : Nat
  served : Nat

inductive Party | person | authority
  deriving DecidableEq, Repr

structure Filing where
  day : Nat
  /-- КАС 299 ч. 2: "прокурора, суб’єкта владних повноважень" are `authority`. -/
  party : Party := .person
  /-- The cap's exceptions: a person not notified of the case whose rights the judgment decided (ЦПК 358 ч. 2
  п. 1, ГПК 261 ч. 2 п. 1; in КАС only an authority, 299 ч. 2), and force majeure (п. 2; not in КАС). -/
  notNotified : Bool := false
  forceMajeure : Bool := false

def Decision.start (d : Decision) : Nat := if d.fullLater then d.fullMade else d.announced

inductive Stage | judgment | ruling | cassation
  deriving DecidableEq, Repr

def Stage.term : Stage → Step
  | .judgment => .appealJudgment | .ruling => .appealRuling | .cassation => .cassation
def Stage.late : Stage → Step
  | .judgment => .lateJudgment | .ruling => .lateRuling | .cassation => .lateCassation
def Stage.cap : Stage → Step
  | .judgment | .ruling => .appealCap | .cassation => .cassationCap

/-- Whom the one-year cap binds: everyone in ЦПК and ГПК; in КАС only a prosecutor or an authority. -/
def capBinds : Code → Party → Bool
  | .kas, p => p == .authority
  | .tspk, _ | .hpk, _ => true
  | _, _ => false

def capExempt : Code → Filing → Bool
  | .kas, f => f.notNotified
  | _, f => f.notNotified || f.forceMajeure

inductive Verdict
  /-- Within the term. -/
  | inTime
  /-- Late, but within the late-service window: "має право на поновлення". -/
  | renewalRight
  /-- Late; the court may renew for other good reasons. -/
  | goodReason
  /-- After the one-year cap: the court refuses to open, "незалежно від поважності причин". -/
  | barred
  deriving DecidableEq, Repr

def yearDays : Nat := 365

/-- What ЦПК 354/358, 390/394, ГПК 256/261, 288/293 and КАС 295/299, 329/333 give a filer. -/
def verdict (c : Code) (st : Stage) (d : Decision) (f : Filing) : Verdict :=
  if f.day ≤ d.start + num c st.term then .inTime
  else if capBinds c f.party && decide (d.fullMade + yearDays * num c st.cap < f.day) && !capExempt c f then .barred
  else if decide (d.start < d.served) && decide (f.day ≤ d.served + num c st.late) then .renewalRight
  else .goodReason

/-- КАС: a person (not an authority) is never barred by the cap, however late. -/
theorem kas_person_never_barred (st : Stage) (d : Decision) (f : Filing) (h : f.party = .person) :
    verdict .kas st d f ≠ .barred := by
  have hc : capBinds .kas f.party = false := by rw [h]; rfl
  unfold verdict
  simp only [hc, Bool.false_and]
  split
  · decide
  · simp only [Bool.false_eq_true, ite_false]
    split <;> decide

/-- Judgment announced on day 0 and served the same day; appeal filed on day 25: in time under ЦПК and КАС, late
under ГПК (no late-service right either: it was served on time). -/
theorem day_25 :
    let d : Decision := { announced := 0, fullMade := 0, served := 0 }
    verdict .tspk .judgment d { day := 25 } = .inTime ∧ verdict .kas .judgment d { day := 25 } = .inTime ∧
    verdict .hpk .judgment d { day := 25 } = .goodReason := by decide

/-- The late-service right meets the cap: full text made on day 0 but served on day 350; appeal filed on day 370,
inside the window from service in all three codes. ЦПК and ГПК bar it (370 > 365, and late service is not one of the
cap's exceptions); КАС keeps the right for a person, bars an authority. -/
theorem late_service_vs_cap :
    let d : Decision := { announced := 0, fullMade := 0, served := 350 }
    verdict .tspk .judgment d { day := 370 } = .barred ∧ verdict .hpk .judgment d { day := 370 } = .barred ∧
    verdict .kas .judgment d { day := 370 } = .renewalRight ∧
    verdict .kas .judgment d { day := 370, party := .authority } = .barred ∧
    verdict .tspk .judgment d { day := 370, forceMajeure := true } = .renewalRight ∧
    verdict .kas .judgment d { day := 370, party := .authority, forceMajeure := true } = .barred := by decide

/-- A short decision on day 0, full text made on day 10 and served on day 12: the term runs from day 10 (so to day 40
in ЦПК, 30 in ГПК), and the late-service window from day 12 (to 42 and 32). -/
theorem short_decision :
    let d : Decision := { announced := 0, fullLater := true, fullMade := 10, served := 12 }
    verdict .tspk .judgment d { day := 40 } = .inTime ∧ verdict .tspk .judgment d { day := 42 } = .renewalRight ∧
    verdict .tspk .judgment d { day := 43 } = .goodReason ∧
    verdict .hpk .judgment d { day := 30 } = .inTime ∧ verdict .hpk .judgment d { day := 32 } = .renewalRight ∧
    verdict .hpk .judgment d { day := 33 } = .goodReason := by decide

/-! ## What starts the clock: wording that differs -/

/-- When the term runs from the full text, besides a short announcement. ЦПК and ГПК (appeal and cassation) and
КАС cassation: "розгляд справи (вирішення питання) здійснювався без повідомлення (виклику) учасників справи".
КАС appeal (295 #n11905): "розгляд справи здійснювався в порядку письмового провадження", with no "(вирішення
питання)". Both КАС paragraphs were restated by 4173-IX of 19.12.2024. -/
inductive FullTextTrigger | noNoticeCaseOrQuestion | writtenCase
  deriving DecidableEq, Repr

def fullTextTrigger : Code → Stage → FullTextTrigger
  | .kas, .judgment | .kas, .ruling => .writtenCase
  | _, _ => .noNoticeCaseOrQuestion

theorem kas_trigger_differs :
    fullTextTrigger .kas .ruling ≠ fullTextTrigger .kas .cassation ∧
    fullTextTrigger .tspk .ruling = fullTextTrigger .kas .cassation := by decide

/-- The knowledge standard for review on an international court's decision. ЦПК 424, ГПК 321, КПК 461: "дізналася
або могла дізнатися" in both places. КАС 363 ч. 1 п. 6 (#n13924): "повинна була дізнатися"; КАС 363 ч. 2, last
paragraph (#n13928), on the same event: "могла дізнатися". -/
inductive Knows | could | should
  deriving DecidableEq, Repr

def knows : Code → Step → Knows
  | .kas, .reviewIntl | .kas, .reviewNew => .should
  | _, _ => .could

theorem kas_knowledge_inconsistent :
    knows .kas .reviewIntl ≠ knows .kas .reviewIntlAfterCap ∧
    [Code.tspk, .hpk, .kpk].all (fun c => knows c .reviewIntl == knows c .reviewIntlAfterCap) = true := by decide

/-! ## КПК: the clock starts at service instead -/

/-- КПК 395 ч. 3 (#n3287, #n3288): for a person in custody, and for one ruled against without being summoned, the
appeal term runs from receiving the copy. КПК 426 ч. 2 (#n3508): a convict in custody, cassation from service. -/
structure KpkCase where
  announced : Nat
  custody : Bool := false
  noSummons : Bool := false
  copyServed : Nat

def kpkStart (k : KpkCase) : Nat := if k.custody || k.noSummons then k.copyServed else k.announced

/-- The КПК shift is unbounded: a convict in custody served a year late still has the full 30 days. -/
theorem kpk_custody_from_service :
    kpkStart { announced := 0, custody := true, copyServed := 400 } + num .kpk .appealJudgment = 430 ∧
    kpkStart { announced := 0, copyServed := 400 } + num .kpk .appealJudgment = 30 := by decide

/-! ## КУпАП 289 and КАС 286: the same complaint, two clocks -/

/-- The kinds of offence ruling the two articles name. КУпАП 289 counts from the ruling's entry into force for
`roadAuto`, `autoTransportPhoto`, `art132_2` and `parkingPhoto`; КАС 286 ч. 2 counts from service for road safety
(`roadAuto`, `roadOther`) and from the ruling otherwise. -/
inductive Kind | general | roadOther | roadAuto | autoTransportPhoto | art132_2 | parkingPhoto
  deriving DecidableEq, Repr

/-- A body's ruling: issued on `issued`; on `delivered` it was served, or the post came back undelivered
(`served = false`). КУпАП 291 (#n4508, #n4990): the photo-recorded kinds enter into force on either event. -/
structure OffenceRuling where
  issued : Nat
  delivered : Nat
  served : Bool := true

def kupapPhoto : Kind → Bool
  | .roadAuto | .autoTransportPhoto | .art132_2 | .parkingPhoto => true
  | _ => false

/-- КУпАП 289: the last day to complain. -/
def kupapLast (k : Kind) (o : OffenceRuling) : Nat :=
  if kupapPhoto k then o.delivered + num .kupap .offenceComplaintPhoto else o.issued + num .kupap .offenceComplaint

/-- КАС 286 ч. 2: the last day to sue; `none` while a road-safety ruling has not been served. Parking is read as not
road safety, following КУпАП's own list, which names it apart (an assumption). -/
def kasLast (k : Kind) (o : OffenceRuling) : Option Nat :=
  if k == .roadAuto || k == .roadOther then (if o.served then some (o.delivered + num .kas .offenceClaimRoad) else none)
  else some (o.issued + num .kas .offenceClaim)

/-- A ruling under КУпАП 132^2 (a consignor's waybill) or on automobile transport safety, photo-recorded, issued
on day 0 and served on day 15: КУпАП gives until day 25, КАС until day 10. -/
theorem photo_ruling_two_clocks :
    let o : OffenceRuling := { issued := 0, delivered := 15 }
    kupapLast .art132_2 o = 25 ∧ kasLast .art132_2 o = some 10 ∧
    kupapLast .autoTransportPhoto o = 25 ∧ kasLast .autoTransportPhoto o = some 10 := by decide

/-- An auto-recorded road-safety ruling whose letter comes back undelivered on day 15: under КУпАП it is in force and
the 10 days run out on day 25; under КАС the term has not started. -/
theorem undelivered_road_ruling :
    let o : OffenceRuling := { issued := 0, delivered := 15, served := false }
    kupapLast .roadAuto o = 25 ∧ kasLast .roadAuto o = none := by decide

/-- A road-safety ruling issued on the spot (not auto-recorded) and served three days later: КУпАП counts from the
ruling, КАС from service. -/
theorem road_on_spot :
    let o : OffenceRuling := { issued := 0, delivered := 3 }
    kupapLast .roadOther o = 10 ∧ kasLast .roadOther o = some 13 := by decide

/-- Where the two agree: a general ruling, and an auto-recorded road-safety ruling that was served. -/
theorem two_clocks_agree (o : OffenceRuling) (h : o.served = true) :
    kasLast .general o = some (kupapLast .general o) ∧ kasLast .roadAuto o = some (kupapLast .roadAuto o) := by
  have h1 : num .kas .offenceClaim = num .kupap .offenceComplaint := by decide
  have h2 : num .kas .offenceClaimRoad = num .kupap .offenceComplaintPhoto := by decide
  simp [kasLast, kupapLast, kupapPhoto, h, h1, h2]

end UaLaw.Rules.Deadlines
