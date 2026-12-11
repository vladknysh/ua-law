/-!
# Working time: the Labour Code and the martial-law regime

Hand-encoded from the official texts: the Labour Code (КЗпП, 322-08, archive edition 04.11.2026) and the Law "Про
організацію трудових відносин в умовах воєнного стану" (2136-IX, register 2136-20, archive edition 19.05.2026).
Every quote below is checked word for word by tools/rules-worktime.ts against the paragraph whose anchor is given.
Notes in plain words: docs/worktime-rules-notes.md.

## What the texts say (322-08 unless marked 2136-IX)

* ст. 50 (#n341) "не може перевищувати 40 годин на тиждень".
* ст. 51 (#n346) "від 16 до 18 років - 36 годин на тиждень", "від 15 до 16 років (учнів віком від 14 до 15 років, які
  працюють в період канікул) - 24 години на тиждень"; pupils in term time "не може перевищувати половини" (#n347);
  harmful work "не більш як 36 годин" (#n348); teachers, doctors and others by other laws (#n350).
* ст. 187 (#n1033) minors are "особи, що не досягли вісімнадцяти років". ст. 188 (#n1036 to #n1038): hiring from 16,
  from 15 with a parent's consent, pupils from 14.
* ст. 52 ч. 2 (#n355) six-day week: "7 годин при тижневій нормі 40 годин, 6 годин при тижневій нормі 36 годин і 4
  годин при тижневій нормі 24 години". ст. 53 (#n359, #n360): one hour less before a holiday, "крім працівників,
  зазначених у статті 51"; before a day off in a six-day week "не може перевищувати 5 годин".
* ст. 54 (#n363) a night shift is "скорочується на одну годину", except "(пункт 2 частини першої і частина третя
  статті 51)"; night is "з 10 години вечора до 6 години ранку" (#n365). Which paragraph is ч. 3 of ст. 51 depends on
  the count (`Worker.art51Part3`).
* ст. 55 (#n368 to #n1437), ст. 175 (#n966), ст. 176 (#n971), ст. 192 (#n1051), ст. 172 (#n953): who may not work at
  night. ст. 63 (#n404 to #n410), ст. 177 (#n974), ст. 220 (#n1168): who may not work overtime. ст. 186^1 (#n1029)
  extends ст. 176, 177 to fathers raising children without the mother, guardians and others.
* ст. 59 (#n385, #n386) rest between shifts "не меншою подвійної тривалості часу роботи в попередній зміні
  (включаючи і час перерви на обід)"; two shifts in a row forbidden. ст. 66 (#n421) a break "не більше двох годин",
  "як правило, через чотири години після початку роботи".
* ст. 65 (#n417) overtime "не повинні перевищувати для кожного працівника чотирьох годин протягом двох днів підряд і
  120 годин на рік". ст. 70 (#n440) weekly rest "не менш як сорок дві години". ст. 71 (#n442) no work on days off.
* ст. 106 (#n648) overtime "в подвійному розмірі годинної ставки"; ст. 107 (#n656) holidays "подвійної годинної або
  денної ставки"; ст. 108 (#n662) night "не нижче 20 відсотків"; ст. 72 (#n451) days off "у подвійному розмірі".
* 2136-IX ст. 6: ч. 1 (#n21) "може бути збільшена до 60 годин на тиждень" for critical infrastructure; ч. 2 (#n22)
  those with reduced hours "не може перевищувати 40 годин"; ч. 5 (#n25) weekly rest "може бути скорочена до 24
  годин"; ч. 6 (#n26) disapplies ст. 53, ч. 1 ст. 65, "частин третьої - п’ятої статті 67", ст. 71, 73, 78^1; ч. 7
  (#n71) pay "збільшеному пропорційно"; ч. 8 (#n72) parts 1, 2, 5 "не застосовуються до праці неповнолітніх".
  ст. 8 (#n30) night work "без їх згоди" barred only for pregnant women, women "які мають дитину віком до одного
  року", and persons with a disability for whom it is medically contraindicated; ч. 2 (#n31) disapplies ст. 54 ч. 1, 2.

## Assumptions (not in the text)

* Ages are whole years; "до N" means "has not reached N" (ст. 187 says so for 18). Both readings of "від A до B" in
  ст. 51 are modelled in `youthBands`; the rest of the module uses the exclusive one.
* "від трьох до чотирнадцяти років": 3 ≤ age < 14.
* Time is whole hours from Monday 00:00 of week 0. A shift's break follows its first four working hours (ст. 66 "як
  правило"). Overtime hours are the last hours of a shift. An hour belongs to the day and week it falls in.
* Weekly rest is looked for inside each calendar week (Monday 00:00 to Sunday 24:00).
* Consent is one flag per kind of work (night, overtime). The exceptional case and union permission of ст. 62, 64, 71
  are one flag each (`overtimeCase`, `restDayCase`): the module checks hours, not the employer's reasons.
* Pay: hourly pay; the night premium is the agreed percent, at least 20; holiday and day-off premiums add one single
  rate on every hour worked that day; an hour on a day that is both gets the holiday premium only; premiums stack.
* The holiday calendar is an input (`Contract.holidays`), not computed from ст. 73.
* Martial law, ст. 1 ч. 3 of 2136-IX ("не застосовуються норми ... у частині відносин, врегульованих цим Законом"):
  `NightReading.listed` keeps every Code rule the wartime law does not name; `.displaced` lets ст. 8 replace all
  Code rules on who may work at night. For hours, rest and overtime the module disapplies only what the law names.
-/
namespace UaLaw.Rules.WorkTime

inductive Regime | code | martial
  deriving DecidableEq, Repr

/-- How ст. 8 of 2136-IX relates to the Code's night-work bans. -/
inductive NightReading | listed | displaced
  deriving DecidableEq, Repr

/-- ст. 63 п. 3: the kinds of school. -/
inductive School | general | vocational | preHigher | higher
  deriving DecidableEq, Repr

/-- ст. 51 п. 1: a pupil working in the holidays or in term time. -/
inductive Pupil | no | holidays | termTime
  deriving DecidableEq, Repr

structure Worker where
  age : Nat
  female : Bool := false
  pregnant : Bool := false
  childAges : List Nat := []
  disabledChild : Bool := false
  /-- ст. 186^1: a father raising children without the mother, a guardian, a foster parent. -/
  soleCarer : Bool := false
  disabled : Bool := false
  /-- Medical recommendations rule out night and overtime work. -/
  medicalBan : Bool := false
  pupil : Pupil := .no
  /-- ст. 63 п. 3: studies at a school of this kind; `classDays` are the schedule's days with classes. -/
  school : Option School := none
  classDays : List Nat := []
  /-- 2136-IX ст. 6 ч. 1: works at a critical-infrastructure site. -/
  critical : Bool := false
  /-- ст. 51 п. 2: harmful conditions. -/
  harmful : Bool := false
  /-- ст. 51 (#n350): a weekly limit set by another law (teachers, doctors). -/
  reducedByLaw : Option Nat := none
  /-- ст. 51 (#n351): reduced hours the employer grants at its own cost. -/
  employerReduced : Bool := false
  /-- ст. 175: a branch on the Cabinet's list, or a family-only enterprise. -/
  nightBranch : Bool := false
  deriving Repr

/-- ст. 187 (#n1033): "особи, що не досягли вісімнадцяти років". -/
def Worker.minor (w : Worker) : Bool := w.age < 18
def Worker.under3 (w : Worker) : Bool := w.childAges.any (· < 3)
def Worker.under1 (w : Worker) : Bool := w.childAges.any (· < 1)
def Worker.child3to14 (w : Worker) : Bool := w.childAges.any (fun a => 3 ≤ a && a < 14)
/-- ст. 176, 177 name women; ст. 186^1 (#n1029) extends both articles to sole carers. -/
def Worker.carer (w : Worker) : Bool := w.female || w.soleCarer
/-- Reduced hours "відповідно до законодавства" (2136-IX ст. 6 ч. 2): harmful work or another law. -/
def Worker.reduced (w : Worker) : Bool := w.harmful || w.reducedByLaw.isSome

/-- Which paragraph is "частина третя статті 51" (cited by ст. 54 ч. 1). Counting #n349 (the list of harmful jobs) as
part of п. 2, as its punctuation suggests, ч. 2 is #n350 (teachers, doctors) and ч. 3 is #n351 (reduced at the
employer's cost): `byPunctuation`. Counting every paragraph after the points as a part, as tools/corpus.ts does, ч. 3
is #n350. -/
def Worker.art51Part3 (byPunctuation : Bool) (w : Worker) : Bool :=
  if byPunctuation then w.employerReduced else w.reducedByLaw.isSome

/-! ## Weekly hours -/

/-- ст. 51 п. 1 bands and the adult norm, under a reading of "від A до B" (`incl` takes B in): every limit whose band
holds the age. Pupils aged 14 count only in the holidays (in term time they get half, ст. 51 абзац 2). -/
def youthBands (incl : Bool) (pupil : Pupil) (a : Nat) : List Nat :=
  let band (lo hi : Nat) : Bool := lo ≤ a && (if incl then a ≤ hi else a < hi)
  (if band 16 18 then [36] else []) ++ (if band 15 16 then [24] else []) ++
    (if pupil == .holidays && band 14 15 then [24] else []) ++ (if 18 ≤ a then [40] else [])

/-- The Code's weekly limit (ст. 50, 51, 188), exclusive reading. Under 14, or 14 and not a pupil: no work at all. -/
def codeMax (w : Worker) : Nat :=
  let a := w.age
  let youth := if a < 14 then 0 else if a < 15 then (if w.pupil == .no then 0 else 24)
    else if a < 16 then 24 else 36
  if a < 18 then (if w.pupil == .termTime then youth / 2 else youth)
  else if w.harmful then 36 else min 40 (w.reducedByLaw.getD 40)

/-- 2136-IX ст. 6: ч. 1 up to 60 at critical sites, ч. 2 at most 40 for those with reduced hours, ч. 8 none of it
for minors. Elsewhere the Code. -/
def martialMax (w : Worker) : Nat :=
  if w.minor then codeMax w
  else if w.critical then (if w.reduced then 40 else 60)
  else codeMax w

def maxNorm : Regime → Worker → Nat
  | .code => codeMax
  | .martial => martialMax

/-- ст. 70 (#n440) 42 hours; 2136-IX ст. 6 ч. 5 (#n25) "до 24 годин", not for minors (ч. 8). -/
def weeklyRestMin : Regime → Worker → Nat
  | .code, _ => 42
  | .martial, w => if w.minor then 42 else 24

/-- 2136-IX ст. 6 ч. 7 (#n71): a salary for a norm raised above the Code's, "збільшеному пропорційно". -/
def raisedSalary (salary codeNorm norm : Nat) : Nat :=
  if codeNorm < norm then salary * norm / codeNorm else salary

/-- ст. 52 ч. 2 (#n355): the daily cap in a six-day week, defined only for weekly norms of 40, 36 and 24. -/
def sixDayCap : Nat → Option Nat
  | 40 => some 7 | 36 => some 6 | 24 => some 4 | _ => none

/-- The most a six-day week can hold under ст. 52 ч. 2: five capped days and a sixth before the day off, which
ст. 53 ч. 2 (#n360) caps at 5 hours (disapplied in wartime). -/
def sixDayWeekMax (r : Regime) (norm : Nat) : Option Nat :=
  (sixDayCap norm).map fun d => 5 * d + (if r == .code then min d 5 else d)

/-- ст. 54 ч. 1 (#n363): a night shift is one hour shorter, except for ст. 51 п. 2 ч. 1 and ч. 3 workers;
2136-IX ст. 8 ч. 2 (#n31) disapplies it. -/
def nightShiftLength (r : Regime) (byPunctuation : Bool) (w : Worker) (len : Nat) : Nat :=
  if r == .code && !(w.harmful || w.art51Part3 byPunctuation) then len - 1 else len

/-- ст. 53 ч. 1 (#n359): the day before a holiday is one hour shorter, except for ст. 51 workers;
2136-IX ст. 6 ч. 6 (#n26) disapplies ст. 53. -/
def preHolidayLength (r : Regime) (w : Worker) (len : Nat) : Nat :=
  if r == .code && !(w.minor || w.reduced || w.employerReduced) then len - 1 else len

/-! ## Who may be put on night work, overtime, days off -/

/-- What the law requires before a kind of work: nothing, the worker's consent, or it is barred. -/
inductive Need | free | consent | banned
  deriving DecidableEq, Repr

def Need.rank : Need → Nat
  | .free => 0 | .consent => 1 | .banned => 2

def Need.max (a b : Need) : Need := if a.rank < b.rank then b else a

/-- ст. 55, 175, 176, 192, 172, 186^1. -/
def codeNight (w : Worker) : Need :=
  if w.pregnant || w.carer && w.under3 || w.minor || w.female && !w.nightBranch || w.disabled && w.medicalBan
  then .banned
  else if w.disabled then .consent else .free

/-- 2136-IX ст. 8 ч. 1 (#n30). -/
def art8Night (w : Worker) : Need :=
  if w.pregnant || w.female && w.under1 || w.disabled && w.medicalBan then .consent else .free

def nightNeed : Regime → NightReading → Worker → Need
  | .code, _ => codeNight
  | .martial, .listed => fun w => (codeNight w).max (art8Night w)
  | .martial, .displaced => art8Night

/-- A provision: act, article, part (0 for the whole article). -/
structure Prov where
  act : String := "322-08"
  art : String
  part : Nat := 0
  deriving DecidableEq, Repr

def P (art : String) (part : Nat := 0) : Prov := { art, part }

/-- What 2136-IX disapplies in working time: ст. 6 ч. 6 (#n26) and ст. 8 ч. 2 (#n31). -/
def wartimeOff : List Prov :=
  [P "53", P "65" 1, P "67" 3, P "67" 4, P "67" 5, P "71", P "73", P "78^1", P "54" 1, P "54" 2]

def Prov.off (p : Prov) : Bool :=
  wartimeOff.any fun q => q.act == p.act && q.art == p.art && (q.part == 0 || q.part == p.part)

/-- A protection: who it covers (the worker, the contract's case flags, the day), what it requires, and the
provisions it rests on. Under martial law it applies while at least one of them is not disapplied. -/
structure Row where
  who : Worker → Bool → Nat → Bool
  need : Need
  src : List Prov

def Row.applies (r : Regime) (row : Row) : Bool := r == .code || row.src.any (!·.off)

def needOf (rows : List Row) (r : Regime) (w : Worker) (case : Bool) (day : Nat) : Need :=
  (rows.filter (·.applies r)).foldl (fun n row => if row.who w case day then n.max row.need else n) .free

/-- ст. 63 (#n405 to #n410), 176, 177, 192, 220, 172, 186^1. `case` is the ст. 62 ч. 3 exceptional case. -/
def overtimeRows : List Row :=
  [ ⟨fun w _ _ => w.pregnant, .banned, [P "63" 1, P "176"]⟩,
    ⟨fun w _ _ => w.female && w.under3, .banned, [P "63" 1, P "176"]⟩,
    ⟨fun w _ _ => w.soleCarer && w.under3, .banned, [P "186^1", P "176"]⟩,
    ⟨fun w _ _ => w.minor, .banned, [P "63" 1, P "192"]⟩,
    ⟨fun w _ d => w.school.isSome && w.classDays.contains d, .banned, [P "63" 1, P "220"]⟩,
    ⟨fun w _ _ => w.female && (w.child3to14 || w.disabledChild), .consent, [P "63" 3, P "177"]⟩,
    ⟨fun w _ _ => w.soleCarer && (w.child3to14 || w.disabledChild), .consent, [P "186^1", P "177"]⟩,
    ⟨fun w _ _ => w.disabled, .consent, [P "63" 4, P "172"]⟩,
    ⟨fun w _ _ => w.disabled && w.medicalBan, .banned, [P "63" 4]⟩,
    ⟨fun _ case _ => !case, .banned, [P "62" 2]⟩ ]

/-- Work on a day off or a holiday: ст. 71 (#n442, with ст. 73 ч. 4 for holidays), ст. 176, 192, 186^1. -/
def restDayRows : List Row :=
  [ ⟨fun _ case _ => !case, .banned, [P "71"]⟩,
    ⟨fun w _ _ => w.pregnant || w.female && w.under3, .banned, [P "176"]⟩,
    ⟨fun w _ _ => w.soleCarer && w.under3, .banned, [P "186^1", P "176"]⟩,
    ⟨fun w _ _ => w.minor, .banned, [P "192"]⟩ ]

/-! ## Schedules -/

/-- A shift: start hour, planned working hours, overtime hours after them, and the break (ст. 66). -/
structure Shift where
  start : Nat
  work : Nat
  extra : Nat := 0
  brk : Nat := 0
  deriving DecidableEq, Repr

def Shift.hours (s : Shift) : Nat := s.work + s.extra
/-- Start to finish, the break included (ст. 59 counts it). -/
def Shift.span (s : Shift) : Nat := s.hours + (if 4 < s.hours then s.brk else 0)
def Shift.stop (s : Shift) : Nat := s.start + s.span
/-- Clock hours worked, each tagged overtime or not. -/
def Shift.slots (s : Shift) : List (Nat × Bool) :=
  (List.range s.hours).map fun i => (s.start + (if i < 4 then i else i + s.brk), s.work ≤ i)

/-- ст. 54 ч. 3 (#n365): "з 10 години вечора до 6 години ранку". -/
def isNight (h : Nat) : Bool := 22 ≤ h % 24 || h % 24 < 6
def dayOf (h : Nat) : Nat := h / 24

structure Contract where
  /-- The weekly norm the employer sets. -/
  norm : Nat
  restDays : List Nat := []
  holidays : List Nat := []
  nightConsent : Bool := false
  overtimeConsent : Bool := false
  overtimeCase : Bool := true
  restDayCase : Bool := false
  /-- Shift work (ст. 58, 59 "Перерви між змінами"): only then does ст. 59 apply (assumption). -/
  shiftWork : Bool := false
  /-- Overtime hours already worked this calendar year. -/
  priorOvertime : Nat := 0
  rate : Nat := 100
  nightPct : Nat := 20
  deriving Repr

inductive Breach
  | aboveMax                    -- the norm exceeds the regime's limit
  | aboveNorm (week : Nat)      -- planned hours in a week exceed the norm
  | night (need : Need)         -- night hours without the consent required, or barred
  | overtime (day : Nat) (need : Need)
  | twoDays (day : Nat)         -- ст. 65: more than 4 overtime hours on this day and the next
  | yearCap                     -- ст. 65: above 120 a year
  | restDay (day : Nat) (need : Need)
  | shortRest (shift : Nat)     -- ст. 59: the rest after this shift is under twice its span
  | weeklyRest (week : Nat)
  deriving DecidableEq, Repr

def allSlots (ss : List Shift) : List (Nat × Bool) := ss.flatMap (·.slots)
def lastHour (ss : List Shift) : Nat := ss.foldl (fun m s => max m s.stop) 0
def weeks (ss : List Shift) : List Nat := List.range ((lastHour ss + 167) / 168)
def days (ss : List Shift) : List Nat := List.range ((lastHour ss + 23) / 24 + 1)

def overtimeOn (ss : List Shift) (d : Nat) : Nat := ((allSlots ss).filter fun (h, o) => o && dayOf h == d).length
def totalOvertime (ss : List Shift) : Nat := ((allSlots ss).filter (·.2)).length

/-- ст. 59 (#n385). -/
def restOk (a b : Shift) : Bool := a.stop + 2 * a.span ≤ b.start

/-- Free stretches inside the week `k` around the shifts (taken in order). -/
def freeGaps (ss : List Shift) (k : Nat) : List Nat :=
  let ws := 168 * k
  let we := ws + 168
  let busy := (ss.filter fun s => s.start < we && ws < s.stop).map fun s => (max s.start ws, min s.stop we)
  ((ws :: busy.map (·.2)).zip (busy.map (·.1) ++ [we])).map fun (a, b) => b - a

def satisfied (need : Need) (consent : Bool) : Bool :=
  match need with | .free => true | .consent => consent | .banned => false

/-- Every rule the schedule breaks, under a regime and a reading of ст. 8. Empty means lawful. -/
def breaches (r : Regime) (nr : NightReading) (w : Worker) (c : Contract) (ss : List Shift) : List Breach :=
  let slots := allSlots ss
  let nightN := nightNeed r nr w
  (if c.norm ≤ maxNorm r w then [] else [.aboveMax]) ++
  ((weeks ss).filter fun k => c.norm < (slots.filter fun (h, o) => !o && h / 168 == k).length).map .aboveNorm ++
  (if slots.any (isNight ·.1) && !satisfied nightN c.nightConsent then [.night nightN] else []) ++
  ((days ss).filterMap fun d =>
    let n := needOf overtimeRows r w c.overtimeCase d
    if overtimeOn ss d > 0 && !satisfied n c.overtimeConsent then some (.overtime d n) else none) ++
  (if r == .code then ((days ss).filter fun d => 4 < overtimeOn ss d + overtimeOn ss (d + 1)).map .twoDays
   else []) ++
  (if r == .code && 120 < c.priorOvertime + totalOvertime ss then [.yearCap] else []) ++
  ((days ss).filterMap fun d =>
    let off := c.restDays.contains d || r == .code && c.holidays.contains d
    let n := needOf restDayRows r w c.restDayCase d
    if off && slots.any (dayOf ·.1 == d) && !satisfied n false then some (.restDay d n) else none) ++
  ((List.range ss.length).filter fun i =>
    match ss[i]?, ss[i + 1]? with
    | some a, some b => c.shiftWork && !restOk a b
    | _, _ => false).map .shortRest ++
  ((weeks ss).filter fun k => !(freeGaps ss k).any (weeklyRestMin r w ≤ ·)).map .weeklyRest

def lawful (r : Regime) (nr : NightReading) (w : Worker) (c : Contract) (ss : List Shift) : Bool :=
  (breaches r nr w c ss).isEmpty

/-! ## Pay -/

structure Pay where
  base : Nat
  overtime : Nat
  night : Nat
  holiday : Nat
  restDay : Nat
  deriving DecidableEq, Repr

def Pay.total (p : Pay) : Nat := p.base + p.overtime + p.night + p.holiday + p.restDay

/-- ст. 106 ч. 1 (#n648) overtime at double the hourly rate; ст. 108 (#n662) night at least 20 percent; ст. 107 п. 2
(#n656) holidays at double (one extra rate); ст. 72 (#n451) days off at double. Under martial law ст. 73 does not
apply (2136-IX ст. 6 ч. 6), so no day is a holiday. -/
def pay (r : Regime) (c : Contract) (ss : List Shift) : Pay :=
  let slots := allSlots ss
  let holiday (h : Nat) : Bool := r == .code && c.holidays.contains (dayOf h)
  let count (p : Nat × Bool → Bool) : Nat := (slots.filter p).length
  { base := c.rate * count (!·.2),
    overtime := 2 * c.rate * count (·.2),
    night := c.rate * max 20 c.nightPct * count (isNight ·.1) / 100,
    holiday := c.rate * count (holiday ·.1),
    restDay := c.rate * count fun (h, _) => !holiday h && c.restDays.contains (dayOf h) }

/-! ## Theorems: ages -/

/-- ст. 51 п. 1 under the two readings of "від A до B". Exclusive: each age gets one limit. Inclusive: a 16-year-old
falls in "від 15 до 16" (24) and "від 16 до 18" (36) at once, and an 18-year-old in "від 16 до 18" (36) and the adult
norm (40); ст. 187 settles 18 (a minor has "не досягли вісімнадцяти років"), nothing settles 16. At 15 the two bands
agree (24). -/
theorem youth_band_readings :
    (List.range 30).all (fun a => (youthBands false .holidays a).length ≤ 1) = true ∧
    youthBands true .no 16 = [36, 24] ∧ youthBands true .no 18 = [36, 40] ∧
    youthBands true .holidays 15 = [24, 24] ∧
    (List.range 30).filter (fun a => 1 < ((youthBands true .holidays a).eraseDups).length) = [16, 18] := by
  decide +kernel

/-- The age boundaries of the Code's weekly limit, and the wartime one at a critical site. -/
theorem age_boundaries :
    codeMax { age := 13, pupil := .holidays } = 0 ∧ codeMax { age := 14 } = 0 ∧
    codeMax { age := 14, pupil := .holidays } = 24 ∧ codeMax { age := 14, pupil := .termTime } = 12 ∧
    codeMax { age := 15 } = 24 ∧ codeMax { age := 16 } = 36 ∧ codeMax { age := 16, pupil := .termTime } = 18 ∧
    codeMax { age := 17 } = 36 ∧ codeMax { age := 18 } = 40 ∧ codeMax { age := 18, harmful := true } = 36 ∧
    martialMax { age := 17, critical := true } = 36 ∧ martialMax { age := 18, critical := true } = 60 := by
  decide +kernel

theorem codeMax_le (w : Worker) : codeMax w ≤ 40 := by
  unfold codeMax
  dsimp only
  split <;> (repeat' split) <;> omega

/-- Martial law never lowers anyone's limit. -/
theorem martial_never_lower (w : Worker) : codeMax w ≤ martialMax w := by
  have := codeMax_le w
  unfold martialMax
  split
  · exact Nat.le_refl _
  · split
    · split <;> omega
    · exact Nat.le_refl _

/-- Minors keep the Code's hours under martial law (ст. 6 ч. 8). -/
theorem martial_minor_same (w : Worker) (h : w.minor = true) : martialMax w = codeMax w := by
  simp [martialMax, h]

/-- 60 hours is the wartime ceiling and reaches exactly the adults at critical sites without reduced hours. -/
theorem sixty_exactly (w : Worker) :
    martialMax w ≤ 60 ∧ (martialMax w = 60 ↔ w.minor = false ∧ w.critical = true ∧ w.reduced = false) := by
  have := codeMax_le w
  unfold martialMax
  cases hm : w.minor <;> cases hk : w.critical <;> cases hr : w.reduced <;> simp <;> omega

/-- ч. 8 spares only minors: a pregnant woman and a person with a disability at a critical site can be given a
60-hour week (ст. 56 lets the pregnant woman ask for part-time; nothing caps the norm). -/
theorem sixty_for_pregnant_and_disabled :
    martialMax { age := 30, female := true, pregnant := true, critical := true } = 60 ∧
    martialMax { age := 30, disabled := true, critical := true } = 60 := by decide +kernel

/-- ч. 2: a harmful-conditions worker at a critical site goes from 36 to at most 40; ч. 7 raises the pay in
proportion (36 to 40 hours, 60 for a 40-hour worker at 60). -/
theorem reduced_to_forty :
    codeMax { age := 30, harmful := true } = 36 ∧
    martialMax { age := 30, harmful := true, critical := true } = 40 ∧
    raisedSalary 36000 36 40 = 40000 ∧ raisedSalary 40000 40 60 = 60000 ∧ raisedSalary 40000 40 40 = 40000 := by
  decide +kernel

/-! ## Theorems: the six-day week and shortened days -/

/-- ст. 52 ч. 2 with ст. 53 ч. 2: a six-day week at 40 holds exactly 40 (five 7-hour days and a 5-hour sixth), at 24
exactly 24, but at 36 only 35, an hour short of its own norm. Without ст. 53 (martial law) a 40-hour six-day week
holds 42, two over the norm. The cap has no value for a 60-hour norm: ст. 52 ч. 2 cannot apply to it. -/
theorem six_day_week :
    sixDayWeekMax .code 40 = some 40 ∧ sixDayWeekMax .code 36 = some 35 ∧ sixDayWeekMax .code 24 = some 24 ∧
    sixDayWeekMax .martial 40 = some 42 ∧ sixDayWeekMax .martial 36 = some 36 ∧
    sixDayWeekMax .martial 60 = none := by decide

/-- ст. 54 ч. 1 and ст. 53 ч. 1 shorten a night shift and a pre-holiday day by an hour; martial law removes both. -/
theorem shortenings :
    nightShiftLength .code true { age := 30 } 8 = 7 ∧ nightShiftLength .code true { age := 30, harmful := true } 7 = 7 ∧
    nightShiftLength .martial true { age := 30 } 8 = 8 ∧
    preHolidayLength .code { age := 30 } 8 = 7 ∧ preHolidayLength .code { age := 17 } 7 = 7 ∧
    preHolidayLength .martial { age := 30 } 8 = 8 := by decide +kernel

/-- The two counts of ст. 51's parts give different people the night-shift hour: a teacher (another law's reduced
hours) gets it under the punctuation count and not under the paragraph count; a worker whose employer reduced the
hours, the other way round. -/
theorem art51_part3_counts :
    nightShiftLength .code true { age := 40, reducedByLaw := some 18 } 6 = 5 ∧
    nightShiftLength .code false { age := 40, reducedByLaw := some 18 } 6 = 6 ∧
    nightShiftLength .code true { age := 40, employerReduced := true } 7 = 7 ∧
    nightShiftLength .code false { age := 40, employerReduced := true } 7 = 6 := by decide +kernel

/-! ## Theorems: overtime -/

def adult : Worker := { age := 30 }
def eight (d : Nat) (extra : Nat := 0) : Shift := { start := 24 * d + 8, work := 8, extra, brk := 1 }
def week5 (ex : Nat → Nat) : List Shift := (List.range 5).map fun d => eight d (ex d)
def c40 : Contract := { norm := 40, restDays := [5, 6] }

/-- A plain Monday-to-Friday week of eight-hour days is lawful under both regimes. -/
theorem plain_week :
    lawful .code .listed adult c40 (week5 fun _ => 0) = true ∧
    lawful .martial .listed adult c40 (week5 fun _ => 0) = true := by decide +kernel

/-- "чотирьох годин протягом двох днів підряд": 2 + 2 hours on Monday and Tuesday is lawful, 2 + 3 is not; 4 on Monday
and 4 on Wednesday is lawful (no two consecutive days hold more than 4). -/
theorem two_day_boundary :
    lawful .code .listed adult c40 (week5 fun d => if d < 2 then 2 else 0) = true ∧
    breaches .code .listed adult c40 (week5 fun d => if d == 0 then 2 else if d == 1 then 3 else 0) =
      [.twoDays 0] ∧
    lawful .code .listed adult c40 (week5 fun d => if d == 0 || d == 2 then 4 else 0) = true := by decide +kernel

/-- "120 годин на рік": 116 earlier plus 4 now is exactly 120 and lawful, 117 plus 4 is not. -/
theorem year_boundary :
    lawful .code .listed adult { c40 with priorOvertime := 116 } (week5 fun d => if d == 0 then 4 else 0) = true ∧
    breaches .code .listed adult { c40 with priorOvertime := 117 } (week5 fun d => if d == 0 then 4 else 0) =
      [.yearCap] := by decide +kernel

/-- Martial law disapplies ст. 65 ч. 1: five hours in two days with 200 hours already worked that year is lawful. -/
theorem martial_no_overtime_cap :
    lawful .martial .listed adult { c40 with priorOvertime := 200 }
      (week5 fun d => if d == 0 then 2 else if d == 1 then 3 else 0) = true := by decide +kernel

/-- The two-day cap alone bounds overtime over any 2k days by 4k. -/
theorem two_day_sum (e : Nat → Nat) (h : ∀ d, e d + e (d + 1) ≤ 4) (k : Nat) :
    ((List.range (2 * k)).map e).sum ≤ 4 * k := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [show 2 * (k + 1) = 2 * k + 1 + 1 by omega, List.range_succ, List.range_succ]
    simp only [List.map_append, List.sum_append, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    have := h (2 * k)
    omega

/-- So a seven-day week holds at most 16 overtime hours under the two-day cap (three pairs and one day), and 16 is
reached by 4 hours on Monday, Wednesday, Friday and Sunday. The 120-hour cap is then used up in 30 such days. -/
theorem week_overtime_max (e : Nat → Nat) (h : ∀ d, e d + e (d + 1) ≤ 4) :
    ((List.range 7).map e).sum ≤ 16 := by
  have h6 : ((List.range 6).map e).sum ≤ 12 := two_day_sum e h 3
  have h7 := h 6
  rw [show 7 = 6 + 1 by rfl, List.range_succ]
  simp only [List.map_append, List.sum_append, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  omega

theorem week_overtime_attained :
    ((List.range 7).map fun d => if d % 2 == 0 then 4 else 0).sum = 16 ∧
    (∀ d < 20, (if d % 2 == 0 then 4 else 0) + (if (d + 1) % 2 == 0 then 4 else 0) ≤ 4) := by decide

/-- Every overtime protection of the Code survives martial law: none of the provisions it rests on is disapplied,
so the protections give the same answer under both regimes for every worker. -/
theorem overtime_protections_survive : ∀ row ∈ overtimeRows, row.applies .martial = true := by decide

theorem overtime_same_need (w : Worker) (case : Bool) (d : Nat) :
    needOf overtimeRows .martial w case d = needOf overtimeRows .code w case d := by
  have hm : overtimeRows.filter (·.applies .martial) = overtimeRows := List.filter_eq_self.mpr (by decide)
  have hc : overtimeRows.filter (·.applies .code) = overtimeRows := List.filter_eq_self.mpr (by decide)
  simp only [needOf, hm, hc]

/-- Who is barred from overtime: pregnant women, mothers and sole carers of a child under 3, minors (17 yes, 18 no),
students on class days; mothers of a child aged 3 to 13 need consent, at 14 not. Same answers under martial law. -/
theorem overtime_categories :
    needOf overtimeRows .martial { age := 30, female := true, pregnant := true } true 0 = .banned ∧
    needOf overtimeRows .martial { age := 30, soleCarer := true, childAges := [2] } true 0 = .banned ∧
    needOf overtimeRows .martial { age := 30, soleCarer := true, childAges := [3] } true 0 = .consent ∧
    needOf overtimeRows .martial { age := 17 } true 0 = .banned ∧
    needOf overtimeRows .martial { age := 18 } true 0 = .free ∧
    needOf overtimeRows .martial { age := 30, female := true, childAges := [13] } true 0 = .consent ∧
    needOf overtimeRows .martial { age := 30, female := true, childAges := [14] } true 0 = .free ∧
    needOf overtimeRows .martial { age := 20, school := some .higher, classDays := [0] } true 0 = .banned ∧
    needOf overtimeRows .martial { age := 20, school := some .higher, classDays := [0] } true 1 = .free := by
  decide +kernel

/-- ст. 63 п. 3 (#n407) bars overtime for students of four kinds of school "(стаття 220)"; ст. 220 (#n1168) names only
"закладах середньої, професійної освіти". Students of higher and pre-higher education rest on ст. 63 alone. -/
def art63Schools : List School := [.general, .vocational, .preHigher, .higher]
def art220Schools : List School := [.general, .vocational]
theorem students_63_wider_than_220 :
    art63Schools.filter (!art220Schools.contains ·) = [.preHigher, .higher] := by decide

/-! ## Theorems: days off and weekly rest -/

/-- Martial law drops ст. 71 (days off need an exceptional case), but ст. 176 and 192 still bar pregnant women,
mothers of a child under 3 and minors from work on days off. -/
theorem rest_day_protections :
    needOf restDayRows .code adult false 5 = .banned ∧ needOf restDayRows .martial adult false 5 = .free ∧
    needOf restDayRows .martial { age := 17 } false 5 = .banned ∧
    needOf restDayRows .martial { age := 25, female := true, childAges := [2] } false 5 = .banned ∧
    needOf restDayRows .martial { age := 25, female := true, childAges := [3] } false 5 = .free ∧
    (restDayRows.filter (!·.applies .martial)).length = 1 := by decide +kernel

/-- Six working days, Monday to Saturday, 08:00 to 17:00: the only free stretch in the week is Saturday 17:00 to
Monday 00:00, 31 hours. Lawful under martial law for an adult at a critical site (24), not under the Code (42 and
the 48-hour norm). A 17-year-old on five-hour days (08:00 to 14:00 with a break) gets 34 hours: short of 42, which
ч. 8 keeps for minors in wartime. -/
def sixDays (work : Nat) : List Shift := (List.range 6).map fun d => { start := 24 * d + 8, work, brk := 1 }
theorem weekly_rest_regimes :
    breaches .code .listed adult { norm := 48, restDays := [6] } (sixDays 8) = [.aboveMax, .weeklyRest 0] ∧
    lawful .martial .listed { adult with critical := true } { norm := 48, restDays := [6] } (sixDays 8) = true ∧
    breaches .martial .listed { age := 17, critical := true } { norm := 30, restDays := [6] } (sixDays 5) =
      [.weeklyRest 0] := by decide +kernel

/-! ## Theorems: rest between shifts (ст. 59, untouched by martial law) -/

/-- The second sentence of ст. 59 ("протягом двох змін підряд забороняється") never decides a case on its own: two
shifts in a row already break the first sentence. -/
theorem two_in_row_redundant (a b : Shift) (h : b.start = a.stop) (hs : 0 < a.span) : restOk a b = false := by
  simp [restOk, h]; omega

/-- Shift work every 24 hours: ст. 59 holds exactly when the span is at most 8 hours, break included. Eight working
hours with a one-hour break (span 9, rest 15) break it; eight hours with meals taken during work (ст. 66 ч. 4, no
separate break) leave exactly the 16 hours it asks. -/
theorem daily_shift_rest (s : Shift) : restOk s { s with start := s.start + 24 } = decide (s.span ≤ 8) := by
  unfold restOk Shift.stop
  by_cases h : s.span ≤ 8 <;> simp [h] <;> omega

theorem daily_shift_examples :
    restOk { start := 8, work := 8, brk := 1 } { start := 32, work := 8, brk := 1 } = false ∧
    restOk { start := 8, work := 8 } { start := 32, work := 8 } = true := by decide

/-- Rest twice as long as each shift leaves work at most a third of the time: for shifts in order, each followed by
the rest ст. 59 asks, three times their spans fit in the stretch from the first start to the last stop plus twice the
last span. -/
def chainOk : List Shift → Bool
  | a :: b :: rest => restOk a b && chainOk (b :: rest)
  | _ => true

def lastSpan : List Shift → Nat
  | [] => 0
  | [a] => a.span
  | _ :: rest => lastSpan rest

def lastStop : List Shift → Nat
  | [] => 0
  | [a] => a.stop
  | _ :: rest => lastStop rest

theorem third_of_time (a : Shift) (rest : List Shift) (h : chainOk (a :: rest) = true) :
    3 * ((a :: rest).map (·.span)).sum + a.start ≤ lastStop (a :: rest) + 2 * lastSpan (a :: rest) := by
  induction rest generalizing a with
  | nil => simp [lastStop, lastSpan, Shift.stop]; omega
  | cons b rest ih =>
    simp only [chainOk, Bool.and_eq_true] at h
    have := ih b h.2
    have h1 : a.stop + 2 * a.span ≤ b.start := of_decide_eq_true h.1
    simp only [Shift.stop] at h1
    simp only [List.map_cons, List.sum_cons, lastStop, lastSpan] at this ⊢
    omega

/-- The 60-hour wartime week against ст. 59. With shifts of at most 24 hours (break included) inside n weeks, the
work fits only if 3 × 60n ≤ 168n + 48, so at most four 60-hour weeks in a row; with 12-hour shifts, two. -/
theorem sixty_weeks_bound (a : Shift) (rest : List Shift) (h : chainOk (a :: rest) = true) (n L : Nat)
    (hend : lastStop (a :: rest) ≤ 168 * n) (hL : lastSpan (a :: rest) ≤ L)
    (hw : 60 * n ≤ ((a :: rest).map (·.span)).sum) : 12 * n ≤ 2 * L := by
  have := third_of_time a rest h
  omega

theorem sixty_weeks_examples : (∀ n, 12 * n ≤ 2 * 24 → n ≤ 4) ∧ (∀ n, 12 * n ≤ 2 * 12 → n ≤ 2) := by
  constructor <;> intro n h <;> omega

/-- The bound is reached: twelve-hour shifts (eleven working hours and a one-hour break) every 36 hours. -/
def every36 (k : Nat) : List Shift := (List.range k).map fun i => { start := 36 * i, work := 11, brk := 1 }
theorem every36_lawful_rest : chainOk (every36 9) = true ∧ (every36 9).length = 9 := by decide +kernel

/-! ## Theorems: night work -/

/-- Under the `listed` reading ст. 8 ч. 1 of 2136-IX never changes an answer: everyone it protects by consent the
Code already bars. -/
theorem art8_dead_when_code_stays (w : Worker) : nightNeed .martial .listed w = nightNeed .code .listed w := by
  have h1 : w.under1 = true → w.under3 = true := by
    simp only [Worker.under1, Worker.under3, List.any_eq_true, decide_eq_true_eq]
    exact fun ⟨a, ha, h⟩ => ⟨a, ha, by omega⟩
  -- Every combination of the nine facts the two rules read, with "under 1" implying "under 3".
  have key : ∀ (p u1 u3 f d m mi s nb : Bool), (u1 = true → u3 = true) →
      Need.max (if (p || (f || s) && u3 || mi || f && !nb || d && m) = true then Need.banned
        else if d = true then Need.consent else Need.free)
        (if (p || f && u1 || d && m) = true then Need.consent else Need.free) =
      (if (p || (f || s) && u3 || mi || f && !nb || d && m) = true then Need.banned
        else if d = true then Need.consent else Need.free) := by decide
  exact key _ _ _ _ _ _ _ _ _ h1

/-- Under the `displaced` reading the Code's bans go: a 17-year-old, the mother of a 2-year-old, and any woman outside
the Cabinet's branches can be put on night work without consent; the mother of a baby under 1 and a pregnant woman
only with consent. Under the Code all of them are barred. -/
theorem night_displaced_losses :
    nightNeed .martial .displaced { age := 17 } = .free ∧ nightNeed .code .listed { age := 17 } = .banned ∧
    nightNeed .martial .displaced { age := 25, female := true, childAges := [2] } = .free ∧
    nightNeed .martial .displaced { age := 25, female := true } = .free ∧
    nightNeed .code .listed { age := 25, female := true } = .banned ∧
    nightNeed .martial .displaced { age := 25, female := true, childAges := [0] } = .consent ∧
    nightNeed .martial .displaced { age := 25, female := true, pregnant := true } = .consent ∧
    nightNeed .code .listed { age := 25, female := true, pregnant := true } = .banned := by decide +kernel

/-! ## Theorems: a two-week schedule and its pay -/

/-- A critical-infrastructure worker on twelve-hour day shifts (07:00 to 19:00, one-hour break), five a week for two
weeks, Monday to Friday, norm 55. -/
def dayShifts : List Shift :=
  ([0, 1, 2, 3, 4, 7, 8, 9, 10, 11] : List Nat).map fun d => { start := 24 * d + 7, work := 11, brk := 1 }
def critWorker : Worker := { age := 40, critical := true }
def c55 : Contract := { norm := 55, restDays := [5, 6, 12, 13], shiftWork := true }

/-- Under the Code the 55-hour norm is above 40, and the 12-hour shifts leave 12 hours of rest where ст. 59 asks 24;
under martial law the norm is lawful but ст. 59 still breaks after each working day followed by another. -/
theorem day_shifts_verdicts :
    breaches .code .listed critWorker c55 dayShifts =
      [.aboveMax, .shortRest 0, .shortRest 1, .shortRest 2, .shortRest 3, .shortRest 5, .shortRest 6, .shortRest 7,
        .shortRest 8] ∧
    breaches .martial .listed critWorker c55 dayShifts =
      [.shortRest 0, .shortRest 1, .shortRest 2, .shortRest 3, .shortRest 5, .shortRest 6, .shortRest 7,
        .shortRest 8] := by decide +kernel

/-- The ст. 59-lawful version: twelve-hour shifts every 36 hours for two weeks (nine shifts, 99 working hours),
alternately from midnight and from noon, 33 of the hours at night. Lawful under martial law with a 55-hour norm and
night consent. Under the Code the norm is too high and the longest weekly rest is 24 hours, not 42; a woman is also
barred from the night hours. Pay at 100 per hour: 9900 base, and 20 percent of 100 on each of the 33 night hours. -/
def c55n : Contract := { norm := 55, nightConsent := true, shiftWork := true }
theorem every36_verdicts :
    lawful .martial .listed critWorker c55n (every36 9) = true ∧
    breaches .code .listed critWorker c55n (every36 9) = [.aboveMax, .weeklyRest 0, .weeklyRest 1] ∧
    breaches .code .listed { critWorker with female := true } c55n (every36 9) =
      [.aboveMax, .night .banned, .weeklyRest 0, .weeklyRest 1] ∧
    pay .martial c55n (every36 9) = { base := 9900, overtime := 0, night := 660, holiday := 0, restDay := 0 } := by
  decide +kernel

/-- A holiday on Wednesday of a plain week, with two overtime hours that day: the Code pays the holiday hours at
double (one extra rate on 10 hours) and the overtime at double; under martial law ст. 73 is off, so the same day
earns no holiday premium. -/
theorem holiday_pay :
    pay .code { c40 with holidays := [2], restDayCase := true } (week5 fun d => if d == 2 then 2 else 0) =
      { base := 4000, overtime := 400, night := 0, holiday := 1000, restDay := 0 } ∧
    pay .martial { c40 with holidays := [2], restDayCase := true } (week5 fun d => if d == 2 then 2 else 0) =
      { base := 4000, overtime := 400, night := 0, holiday := 0, restDay := 0 } := by decide +kernel

/-- Under martial law ст. 107's holiday pay can never apply: no day is a holiday. It lives on only through ст. 72,
which still pays work on a day off at double. -/
theorem martial_no_holiday_pay (c : Contract) (ss : List Shift) : (pay .martial c ss).holiday = 0 := by
  have : (Regime.martial == Regime.code) = false := rfl
  have h0 : ∀ l : List (Nat × Bool), (l.filter fun _ => false) = [] := fun l => by
    induction l <;> simp [List.filter, *]
  simp only [pay, this, Bool.false_and, h0, List.length_nil, Nat.mul_zero]

/-! ## Theorems: references -/

/-- The parts of ст. 67 in the archive edition: 1 to 4 in force, 5 and 6 "виключено" by 3494-IX (#n430, #n431). -/
def art67Parts : List (Nat × Bool) := [(1, true), (2, true), (3, true), (4, true), (5, false), (6, false)]

/-- The Code's provisions that the Rada's editors mark "У період дії воєнного стану не застосовуються" (#n1619,
#n1627, #n1628, #n1620, #n1621, #n1624, #n1626, #n1753). -/
def editorMarked : List Prov := [P "53", P "54" 1, P "54" 2, P "65" 1, P "67" 3, P "71", P "73", P "78^1"]

/-- 2136-IX ст. 6 ч. 6 disapplies ст. 67 parts 3 to 5. Part 5 no longer exists: 3494-IX repealed it, and the same
law amended 2136-IX (both cards date that edition 24.12.2023) without touching this list. Part 4 exists, but the
editors mark only part 3. -/
theorem art67_reference :
    ((wartimeOff.filter (·.art == "67")).filter fun p => !(art67Parts.contains (p.part, true))).map (·.part) =
      [5] ∧
    (wartimeOff.filter (!editorMarked.contains ·)).map (fun p => (p.art, p.part)) = [("67", 4), ("67", 5)] ∧
    editorMarked.all wartimeOff.contains = true := by decide

end UaLaw.Rules.WorkTime
