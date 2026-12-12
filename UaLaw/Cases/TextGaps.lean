import UaLaw.Acts.VyK

/-!
# Text gaps: replaced currency, past end dates, spent tasks, garbled text (found 12 Dec 2026)

Lexifina's categories D2, B3, E4 and E5 over the acts in force (tools/textgaps.ts, docs/textgaps-notes.md).
Each case quotes the official text (`Quote`); `node tools/textgaps.ts` reads this file and fails if a quote is not a
substring of the paragraph at its anchor (zakon.rada.gov.ua/laws/show/<rada>#<anchor>), or if a dated row's `ends`
is not the date its quote states. So a quote can't drift from the text, and a date can't drift from its quote.
Hand-written.
-/
namespace UaLaw.Cases.TextGaps
open UaLaw

/-- Words of the official text at one paragraph anchor. -/
structure Quote where
  rada : String
  anchor : String
  text : String

/-! ## Character-level checks, run by the kernel on the quoted strings -/

def count (c : Char) (q : Quote) : Nat := (q.text.toList.filter (· == c)).length

/-- Words split at spaces, punctuation kept on the word ("Кодексу."). `String.splitOn` doesn't reduce in the kernel. -/
def words : List Char → List (List Char)
  | [] => [[]]
  | ' ' :: cs => [] :: words cs
  | c :: cs => match words cs with
    | w :: ws => (c :: w) :: ws
    | [] => [[c]]

/-- Some word, three letters or more, written twice in a row. -/
def doubled : List (List Char) → Bool
  | a :: b :: rest => (a.length ≥ 3 && a == b) || doubled (b :: rest)
  | _ => false

def hasDoubled (q : Quote) : Bool := doubled (words q.text.toList)

/-- A paragraph that opens with a note "{…}" and carries text after it: the rule sits inside the note's paragraph. -/
def afterNote : List Char → List Char
  | '}' :: cs => cs
  | _ :: cs => afterNote cs
  | [] => []

def glued (q : Quote) : Bool :=
  match q.text.toList with
  | '{' :: cs => match afterNote cs with
    | ' ' :: c :: _ => c != '{'
    | _ => false
  | _ => false

/-! ## D2. Amounts in karbovanets

The karbovanets replaced the Soviet rouble one for one in 1992; the 1996 monetary reform (Presidential Decree 762/96)
exchanged 100,000 karbovanets for 1 hryvnia. Every amount below is cured by that conversion (Lexifina's verdict
not_a_defect), but the text in force still names a currency that has not existed for thirty years. -/

def krbPerHryvnia : Nat := 100000
def kopecksPerHryvnia : Nat := 100

/-- `krb` karbovanets are worth less than one kopeck: krb / 100,000 UAH < 1 / 100 UAH. -/
abbrev belowKopeck (krb : Nat) : Prop := krb * kopecksPerHryvnia < krbPerHryvnia

/-- Whole kopecks in `krb` karbovanets, and whether the conversion is exact. -/
def kopecks (krb : Nat) : Nat × Bool :=
  (krb * kopecksPerHryvnia / krbPerHryvnia, krb * kopecksPerHryvnia % krbPerHryvnia == 0)

/-- Law "Про пенсійне забезпечення" (1788-XII), art. 79 (laws/show/1788-12#n639): pensions are rounded to the
karbovanets. The rounding unit is a thousandth of a kopeck. Dead words, not a live rule: since 2017 the act only
grants the right to a long-service pension and amounts are computed under 1058-IV (audit 26). -/
def pensionRounding : Quote := ⟨"1788-12", "n639",
  "частина карбованця менше п’ятдесяти копійок не враховується, а п’ятдесят копійок і більше округлюється до карбованця"⟩
theorem pension_rounding_unit_below_kopeck : belowKopeck 1 := by decide

/-- Law "Про приватизацію державного житлового фонду" (2482-XII), art. 4 (laws/show/2482-12#n44): a housing cheque is
worth 12 thousand karbovanets per citizen, which is 12 kopecks, "subject to periodic indexation" by the Cabinet; free
privatisation is measured in square metres, so this is a dead-currency word, not an operative amount (audit 26). -/
def housingCheque : Quote := ⟨"2482-12", "n44",
  "з розрахунку на кожного громадянина України - 12 тис. карбованців. Ця сума підлягає періодичній індексації"⟩
theorem housing_cheque_12_kopecks : kopecks 12000 = (12, true) := by decide

/-- Chornobyl law (796-XII), art. 54 (laws/show/796-12#n529): the earnings cap for 1986-1990 work in the exclusion zone,
3,000 karbovanets (then Soviet roubles), is 3 kopecks today. Not a defect: the cap applies to wages paid in that
currency; it shows only that the figure can't be read in hryvnias. -/
def chornobylCap : Quote := ⟨"796-12", "n529",
  "у 1986-1990 роках не може перевищувати 3,0 тис. карбованців"⟩
theorem chornobyl_cap_3_kopecks : kopecks 3000 = (3, true) := by decide

/-! ## B3 and E4. End dates and deadlines that passed

Dates are yyyymmdd. Today is fixed to the run date of tools/textgaps.ts. -/

def today : Nat := 20261212

/-- A rule or task with the date its quote says it ends (the last day it runs, or the deadline). -/
structure Dated where
  q : Quote
  ends : Nat

/-- B3. Law 1058-IV (pensions), art. 27 part 3 (laws/show/1058-15#n488): a lower pension cap "тимчасово, по
31 грудня 2017 року". Nine years on, the sentence still reads as a rule. -/
def pensionCap2017 : Dated := ⟨⟨"1058-15", "n488",
  "Тимчасово, по 31 грудня 2017 року, максимальний розмір пенсії"⟩, 20171231⟩

/-- B3. Law on enforcement (1404-VIII), section XIII point 1¹ (laws/show/1404-19#n1050): private enforcement officers
barred from claims of 6 million hryvnias or more "до 1 січня 2018 року". -/
def privateBailiffs2018 : Dated := ⟨⟨"1404-19", "n1050",
  "До 1 січня 2018 року приватний виконавець не може здійснювати примусове виконання рішень"⟩, 20180101⟩

/-- B3. Code of Administrative Procedure, transitional point 2 (laws/show/2747-15#n12736): prosecutors' appeals against
personnel commissions "тимчасово, до 1 вересня 2021 року". -/
def kasProsecutors2021 : Dated := ⟨⟨"2747-15", "n12736",
  "Тимчасово, до 1 вересня 2021 року, рішення кадрової комісії Офісу Генерального прокурора"⟩, 20210901⟩

/-- E4. Land Code, transitional point 6 (laws/show/2768-14#n1926): holders of permanent use rights "повинні до
1 січня 2008 року переоформити" them into ownership or lease. The deadline is 18 years gone. Audit 26 refuted reading it as binding: the
paragraph's own note says the duty lost force (5-рп/2005) "в частині зобов'язання переоформити", so this is spent text. -/
def landReregistration : Dated := ⟨⟨"2768-14", "n1926",
  "повинні до 1 січня 2008 року переоформити у встановленому порядку право власності або право оренди на них"⟩, 20080101⟩

/-- E4. Law on joint-stock companies (2465-IX), section XIX (final and transitional provisions) point 7 (laws/show/2465-20#n2419): companies must bring
their charters in line with the law "до 31 грудня 2023 року". A private duty with a deadline three years gone. -/
def jscCharters : Dated := ⟨⟨"2465-20", "n2419",
  "Акціонерні товариства зобов’язані привести свою діяльність, у тому числі статути та внутрішні положення, у відповідність із цим Законом до 31 грудня 2023 року."⟩, 20231231⟩

def dated : List Dated := [pensionCap2017, privateBailiffs2018, kasProsecutors2021, landReregistration, jscCharters]

/-- Every end date and deadline above has passed. -/
theorem all_past : dated.all (·.ends < today) = true := by decide

/-! ## E5. Garbled text -/

/-- Electoral Code art. 239 (observers at local elections) part 9 (laws/show/396-20#n3313): "встановленому частиною частиною десятою цього Кодексу".
The word is doubled and no article is named. -/
def vyk239 : Quote := ⟨"396-20", "n3313",
  "у порядку, встановленому частиною частиною десятою цього Кодексу."⟩
theorem vyk239_doubled : hasDoubled vyk239 = true := by decide +kernel
/-- …the rule it means is art. 36 part 10 (art. 167 part 8 cites the same rule as "частиною десятою статті 36 цього
Кодексу"; art. 239 part 10 is about recalling an observer, audit 26). It exists: the fix is "частиною десятою статті 36". -/
theorem vyk239_means_art36_part10 : check VyK.act { art := ⟨36, 0⟩, part := ⟨10, 0⟩ } = none := by decide +kernel

/-- Law "Про географічні зазначення спиртних напоїв" (2800-IX), art. 17 part 3 (laws/show/2800-20#n312): "статті статті 61". -/
def spirits : Quote := ⟨"2800-20", "n312", "частини дев’ятої статті статті 61 Закону України"⟩
theorem spirits_doubled : hasDoubled spirits = true := by decide +kernel

/-- Law on the state language (2704-VIII), art. 33 part 7 (laws/show/2704-19#n780): labels and leaflets of medicines
bought through international agencies may be in the original language "до 1 квітня 2023 року року". Doubled, and the
date it sets has passed too. -/
def medicinesLabels : Quote := ⟨"2704-19", "n780",
  "виконуються до 1 квітня 2023 року року мовою оригіналу."⟩
theorem medicines_doubled : hasDoubled medicinesLabels = true := by decide +kernel

/-- Law "Про нафту і газ" (2665-III), art. 27 (laws/show/2665-14#n502): "припинення дії дії спеціальних дозволів". -/
def oilGas : Quote := ⟨"2665-14", "n502", "у вигляді припинення дії дії спеціальних дозволів"⟩
theorem oil_gas_doubled : hasDoubled oilGas = true := by decide +kernel

/-- Law "Про національні меншини (спільноти) України" (2827-IX), art. 3 part 1 (laws/show/2827-20#n20): three "(" and two ")"; the
"(далі - …" bracket never closes, so where the defined term ends is a guess. -/
def minorities : Quote := ⟨"2827-20", "n20",
  "1. Держава гарантує громадянам України, які належать до національних меншин (спільнот) (далі - особи, які належать до національних меншин (спільнот), права, передбачені статтею 5 цього Закону."⟩
theorem minorities_unclosed : count '(' minorities = 3 ∧ count ')' minorities = 2 := by decide +kernel

/-- Law "Про центральні органи виконавчої влади" (3166-VI), art. 10 part 4 (laws/show/3166-17#n137): the
note on point 13's repeal opens "{" and never closes; points 14 onward read as part of the note to anything that
honours the braces. -/
def unclosedNote : Quote := ⟨"3166-17", "n137",
  "{Пункт 13 частини четвертої статті 10 виключено на підставі Закону № 117-IX від 19.09.2019"⟩
theorem unclosed_note : count '{' unclosedNote = 1 ∧ count '}' unclosedNote = 0 := by decide +kernel

/-- Labour Code art. 79 part 7 (laws/show/322-08#n507): the martial-law note and the rule share one paragraph, so a
reader that skips notes (ours did, in tools/periods.ts) loses the rule on carrying over unused leave. -/
def kzpp79 : Quote := ⟨"322-08", "n507",
  "{У період дії воєнного стану не застосовуються норми частини сьомої статті 79 згідно із Законом № 2136-IX від 15.03.2022 з урахуванням змін, внесених Законом № 2352-IX від 01.07.2022} Невикористана частина щорічної відпустки"⟩
theorem kzpp79_glued : glued kzpp79 = true := by decide +kernel

end UaLaw.Cases.TextGaps
