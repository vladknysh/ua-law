# Working time: the Labour Code and the martial-law regime

`UaLaw/Rules/WorkTime.lean` encodes working time under the Labour Code (КЗпП, 322-08, archive edition 04.11.2026)
and under the Law "Про організацію трудових відносин в умовах воєнного стану" (2136-IX, register 2136-20, archive
edition 19.05.2026): weekly limits by age and job, the six-day week, night work, overtime, rest between shifts,
weekly rest, days off, and pay for overtime, night, holidays and days off. Given a worker, a contract and one or two
weeks of shifts, `breaches` lists every rule the schedule breaks under either regime, and `pay` computes what is
due.

`node tools/rules-worktime.ts` checks that every quote the module relies on is found word for word in the paragraph
it cites, and that the paragraph sits under the article named ("ст. 65"), "глава XIX", or the wartime law's
"прикінцеві" provisions. It also checks the list `editorMarked` in Lean against the Code's own editorial notes in
ст. 50 to 78^1 ("У період дії воєнного стану не застосовуються норми ... статті N"), and that the Rada's cards date
the 2352-IX edition of 2136-IX and the 3494-IX edition of both acts. Current run: 65 quotes in 322-08 (edition
20261104), 15 in 2136-20 (edition 20260519), the editorial list, three card entries. It exits 1 on any miss; a
corrupted number ("121 годин"), a wrong article for a quote, and a wrong editorial list were each caught.

Anchors are paragraph anchors in the official HTML: `#n417` is zakon.rada.gov.ua/laws/show/322-08#n417; `2136 #n26`
is zakon.rada.gov.ua/laws/show/2136-20#n26. Build: `PATH=$HOME/.elan/bin:$PATH lake build UaLaw.Rules.WorkTime`
(a few seconds; no `sorry`, no `native_decide`). The module is not yet imported from `UaLaw.lean`.

**Measured** means proved by Lean from the hand encoding, with the words it rests on found verbatim by the checker,
or read directly from a local file (named). It does not mean an inspector or a court reads the text that way.
**Inferred** is a conclusion drawn from measured text that the text does not state. **Assumption** is a modelling
choice the text does not make.

## The model

* `Worker`: age, sex, pregnancy, children's ages, a child with a disability, sole carer (ст. 186^1), disability and
  medical contraindication, pupil status (ст. 51 п. 1), school and class days (ст. 63 п. 3), critical
  infrastructure (2136-IX ст. 6 ч. 1), harmful work, reduced hours by another law or by the employer, a Cabinet-listed
  night branch (ст. 175).
* `Contract`: the weekly norm the employer sets, days off, holidays (the calendar is an input), consent to night and
  to overtime, the exceptional-case flags of ст. 62 and ст. 71, overtime already worked this year, shift work, the
  hourly rate and the agreed night premium.
* `Shift`: start hour (hour 0 is Monday 00:00 of week 0), planned hours, overtime hours, break.
* `maxNorm r w`: the weekly limit under the Code (`codeMax`) or martial law (`martialMax`).
* `nightNeed`, and `needOf overtimeRows`, `needOf restDayRows`: whether night work, overtime, or work on a day off is
  free, needs consent, or is barred. The overtime and day-off rules are rows, each with the provisions it rests on;
  under martial law a row applies while at least one of them is not disapplied by 2136-IX.
* `breaches r nr w c ss`: the norm above the limit, planned hours above the norm in a week, night work, overtime
  (per day), the two-day and yearly overtime caps (Code only), work on days off, rest between shifts (ст. 59, shift
  work only), and weekly rest. `lawful` is "no breaches".
* `pay r c ss`: base, overtime at double (ст. 106), night premium of at least 20 percent (ст. 108), one extra rate on
  holidays (ст. 107, Code only) and on days off (ст. 72).

## Assumptions

* Ages are whole years; "до N" means "has not reached N". ст. 187 (#n1033) settles this for 18: minors are those who
  "не досягли вісімнадцяти років". The two readings of "від A до B" in ст. 51 are compared in `youth_band_readings`;
  the rest of the module uses the exclusive one. "від трьох до чотирнадцяти років" is 3 to 13.
* ст. 188: under 16 cannot be hired, 15 with a parent's consent (taken as given), 14 only as a pupil. So `codeMax`
  is 0 under 14, and 0 at 14 for a non-pupil.
* A shift's break follows its first four working hours (ст. 66 "як правило, через чотири години"). Overtime hours are
  the last hours of a shift. An hour belongs to the day and week it falls in.
* ст. 59 applies to shift work only: its title is "Перерви між змінами" and ст. 58 (#n381) speaks of "змінних
  роботах". Applied to every job, it would forbid the ordinary eight-hour day with a one-hour lunch (see
  `daily_shift_rest`).
* Weekly rest is looked for inside each calendar week, Monday 00:00 to Sunday 24:00.
* Consent is one flag per kind of work. The exceptional case of ст. 62 ч. 3 with the union's permission (ст. 64), and
  the exceptional case of ст. 71 ч. 2, are one flag each: the module checks hours, not the employer's reasons.
* Pay is hourly. Holiday and day-off premiums add one single rate on every hour worked that day; a day that is both
  gets the holiday premium only; overtime, night and day premiums stack.
* Martial law, 2136-IX ст. 1 ч. 3 (#n7): Code norms do not apply "у частині відносин, врегульованих цим Законом". For
  hours, rest and overtime the module disapplies only what the law names (ст. 6 ч. 6 #n26, ст. 8 ч. 2 #n31). For night
  work two readings are modelled: `listed` keeps every Code rule the law does not name; `displaced` lets ст. 8 ч. 1
  replace the Code's rules on who may work at night.
* 2136-IX ст. 6 ч. 2 "яким відповідно до законодавства встановлюється скорочена тривалість" covers harmful work and
  other laws (`Worker.reduced`), not hours the employer reduced at its own cost.

## Theorems

### Weekly hours and ages

| Theorem | In plain words | Anchors | Basis |
|---|---|---|---|
| `youth_band_readings` | ст. 51 п. 1 says "від 16 до 18 років - 36 годин" and "від 15 до 16 років ... - 24 години". Read exclusively, every age gets one limit. Read inclusively, a 16-year-old is in both bands (24 and 36), and an 18-year-old in "від 16 до 18" and the adult norm (36 and 40). ст. 187 settles 18; nothing settles 16. At 15 the two bands that meet agree (24). Checked for ages 0 to 29. | 322-08 #n346, #n1033 | measured |
| `age_boundaries` | Weekly limits by age under the Code: 13 nothing; 14 nothing unless a pupil, 24 in the holidays and 12 in term time; 15 is 24; 16 and 17 are 36 (18 for a pupil in term time); 18 is 40, or 36 for harmful work. At a critical site in wartime: 36 at 17, 60 at 18. | #n341, #n346, #n347, #n348, #n1036 to #n1038; 2136 #n21, #n72 | measured, with the exclusive reading |
| `codeMax_le`, `martial_never_lower` | No Code limit exceeds 40, and martial law never lowers anyone's limit. Proved for every worker. | #n341; 2136 #n21, #n22 | measured |
| `martial_minor_same` | Minors keep the Code's limit in wartime. | 2136 #n72 | measured |
| `sixty_exactly` | 60 is the wartime ceiling, and a worker's limit is 60 exactly when the worker is an adult at a critical site without reduced hours. Proved for every worker. | 2136 #n21, #n22, #n72 | measured |
| `sixty_for_pregnant_and_disabled` | ч. 8 spares only minors. A pregnant woman, or a person with a disability, at a critical site can be given a 60-hour normal week. (ст. 56 #n374 lets the pregnant woman ask for part-time work.) | 2136 #n21, #n72 | measured |
| `reduced_to_forty` | A harmful-conditions worker at a critical site goes from 36 hours to at most 40. ч. 7 raises pay in proportion: 36 000 for 36 hours becomes 40 000 for 40; 40 000 for 40 becomes 60 000 for 60. | #n348; 2136 #n22, #n71 | measured |

### The six-day week and shortened days

| Theorem | In plain words | Anchors | Basis |
|---|---|---|---|
| `six_day_week` | ст. 52 caps the day in a six-day week at 7, 6 or 4 hours for weekly norms of 40, 36 or 24, and ст. 53 caps the day before the day off at 5. At 40 the week then holds exactly 40 (5 × 7 + 5) and at 24 exactly 24, but at 36 only 35 (5 × 6 + 5): a 36-hour six-day week cannot reach its own norm. Martial law drops ст. 53: a 40-hour six-day week then fits 42 daily hours, two over the norm (the weekly norm still binds). ст. 52 has no cap for a 60-hour norm, so it can never apply to the wartime week. | #n355, #n360; 2136 #n26 | measured |
| `shortenings` | Under the Code a night shift (ст. 54) and the day before a holiday (ст. 53) are one hour shorter, except for workers with reduced hours. Martial law removes both. | #n359, #n363; 2136 #n26, #n31 | measured |
| `art51_part3_counts` | ст. 54 exempts "пункт 2 частини першої і частина третя статті 51" from the night-shift hour. If #n349 (the list of harmful jobs) belongs to п. 2, as the punctuation of ч. 1 suggests (п. 1 ends with ";", the list with "."), ч. 3 is #n351 (hours the employer reduced). If every paragraph after the points is its own part, as tools/corpus.ts counts, ч. 3 is #n350 (teachers, doctors). The two counts give the extra hour to opposite people: a teacher gets it under one and not the other, and so does a worker with employer-reduced hours. | #n347, #n349, #n350, #n351, #n363 | measured wording; which count is right is not settled |

### Overtime

| Theorem | In plain words | Anchors | Basis |
|---|---|---|---|
| `plain_week` | Five eight-hour days with a one-hour break are lawful under both regimes. | | measured |
| `two_day_boundary` | "чотирьох годин протягом двох днів підряд": 2 hours on Monday and 2 on Tuesday is lawful; 2 and 3 is not (the only breach); 4 on Monday and 4 on Wednesday is lawful, since no two consecutive days hold more than 4. | #n417 | measured |
| `year_boundary` | "120 годин на рік": 116 hours earlier in the year plus 4 now is exactly 120 and lawful; 117 plus 4 is not. | #n417 | measured |
| `martial_no_overtime_cap` | Martial law disapplies ст. 65 ч. 1. Five hours in two days, with 200 hours already worked that year, is lawful. The only limits on overtime left are who may be asked (ст. 63 and the articles it cites), the exceptional cases (ст. 62), and rest. | 2136 #n26 | measured |
| `two_day_sum`, `week_overtime_max`, `week_overtime_attained` | The two-day cap alone limits overtime to 4k hours in any 2k days (proved for every k and every pattern), so to 16 hours in a seven-day week. 16 is reached by 4 hours on Monday, Wednesday, Friday and Sunday. At that pace the 120-hour yearly cap runs out after 30 such days. | #n417 | measured (the last sentence is arithmetic) |
| `overtime_protections_survive`, `overtime_same_need` | Every overtime protection in the Code rests on provisions 2136-IX does not disapply (ст. 62, 63, 172, 176, 177, 186^1, 192, 220). So, for every worker and every day, the requirement (free, consent, barred) is the same under both regimes. | #n404 to #n410, #n953, #n971, #n974, #n1029, #n1051, #n1168; 2136 #n26, #n31 | measured; that ст. 1 ч. 3 does not reach overtime is inferred (the wartime law says nothing else about overtime) |
| `overtime_categories` | Barred: pregnant women; mothers and sole carers of a child under 3; minors (17 barred, 18 not); students on class days (and free on other days). Consent needed: mothers or sole carers of a child aged 3 to 13 (at 14 not). The same in wartime. | #n405 to #n410, #n974, #n1029 | measured, with the age assumptions |
| `students_63_wider_than_220` | ст. 63 п. 3 bars overtime for students of four kinds of school and points to "(стаття 220)", but ст. 220 names only "закладах середньої, професійної освіти". Students of higher and pre-higher education rest on ст. 63 alone. ст. 63 was last amended by 4574-IX of 21.08.2025 (#n411), ст. 220 by 2215-IX of 21.04.2022 (#n1169); that the 2025 change widened ст. 63 without touching ст. 220 is a guess (the amending text is not in the archive). | #n407, #n1168, #n411, #n1169 | measured, except the guess |

### Days off, weekly rest, rest between shifts

| Theorem | In plain words | Anchors | Basis |
|---|---|---|---|
| `rest_day_protections` | Martial law drops ст. 71, so an adult can be put to work on a day off without an exceptional case. ст. 176 and 192 are not dropped: pregnant women, mothers of a child under 3 and minors stay barred. Of the day-off rules only ст. 71 goes. | #n442, #n971, #n1051; 2136 #n26 | measured |
| `weekly_rest_regimes` | Six days from 08:00 to 17:00 leave 31 hours from Saturday evening to Monday. Lawful in wartime for an adult at a critical site (24 hours needed), unlawful under the Code (42 needed, and the 48-hour norm). A 17-year-old on five-hour days gets 34 hours, short of the 42 that ч. 8 keeps for minors. | #n440; 2136 #n25, #n72 | measured, with the calendar-week assumption |
| `two_in_row_redundant` | ст. 59's second sentence ("протягом двох змін підряд забороняється") never decides a case: two shifts in a row already break the first sentence (rest of twice the shift). | #n385, #n386 | measured |
| `daily_shift_rest`, `daily_shift_examples` | For shift work every 24 hours, ст. 59 holds exactly when the shift spans at most 8 hours, break included. Eight hours plus a one-hour lunch (9 hours, 15 of rest) breaks it; eight hours with meals during work (ст. 66 ч. 4) leaves exactly the 16 hours it asks. | #n385, #n421, #n424 | measured |
| `third_of_time`, `sixty_weeks_bound`, `sixty_weeks_examples`, `every36_lawful_rest` | Rest twice as long as each shift caps work at about a third of the time (proved for every chain of shifts). Martial law raises the week to 60 hours but leaves ст. 59. With shifts of at most 24 hours, no shift schedule holds 60 hours a week for more than four weeks in a row; with 12-hour shifts, no more than two. Twelve-hour shifts every 36 hours meet ст. 59 exactly. | #n385; 2136 #n21 | measured, under the shift-work assumption |

### Night work

| Theorem | In plain words | Anchors | Basis |
|---|---|---|---|
| `art8_dead_when_code_stays` | If the Code's night rules stay in force in wartime (reading `listed`), 2136-IX ст. 8 ч. 1 never changes an answer: every person it protects by consent (pregnant women, mothers of a baby under 1, persons with a disability for whom night work is contraindicated) the Code already bars outright. Proved for every worker. | #n369, #n1437, #n971; 2136 #n30 | measured |
| `night_displaced_losses` | If ст. 8 replaces the Code's night rules (reading `displaced`), a 17-year-old, the mother of a 2-year-old, and any woman outside the Cabinet's branches can be put on night work without consent; a pregnant woman and the mother of a baby under 1 only with consent. Under the Code all of them are barred. | #n369, #n370, #n1437, #n966, #n971, #n1051; 2136 #n30 | measured |

Taken together: under one reading ст. 8 ч. 1 is a rule that can never apply; under the other, minors lose a night-work
ban that ст. 6 ч. 8 keeps for their hours and weekly rest. Which reading a court takes is not settled by the text.

### A two-week schedule and pay

| Theorem | In plain words | Anchors | Basis |
|---|---|---|---|
| `day_shifts_verdicts` | A critical-infrastructure worker on 12-hour day shifts (07:00 to 19:00), Monday to Friday, two weeks, norm 55. Under the Code: the norm is above 40, and each working day followed by another leaves 12 hours of rest where ст. 59 asks 24 (eight breaches). Under martial law the norm is lawful, the eight ст. 59 breaches remain. | #n341, #n385; 2136 #n21 | measured |
| `every36_verdicts` | The same worker on 12-hour shifts every 36 hours, alternately from midnight and from noon, nine shifts and 99 working hours over two weeks. Lawful in wartime with night consent. Under the Code: the norm is too high and the longest weekly rest is 24 hours, not 42; a woman would also be barred from the night hours. Pay at 100 per hour: 9 900 base and 660 night premium (33 night hours at 20 percent). | #n440, #n662, #n1437; 2136 #n21, #n25 | measured |
| `holiday_pay` | A plain week with a holiday on Wednesday and two overtime hours that day, at 100 per hour: base 4 000, overtime 400, holiday premium 1 000 under the Code (10 hours at one extra rate), none in wartime. | #n648, #n656; 2136 #n26 | measured, with the premium-stacking assumption |
| `martial_no_holiday_pay` | Under martial law ст. 73 does not apply, so no day is a holiday and ст. 107's holiday pay is always 0. ст. 107 survives only through ст. 72, which pays work on a day off by its rules. Proved for every schedule. | #n452, #n654; 2136 #n26 | measured |

### References between the two laws

| Theorem | In plain words | Anchors | Basis |
|---|---|---|---|
| `art67_reference` | 2136-IX ст. 6 ч. 6 disapplies "частин третьої - п’ятої статті 67". Part 5 no longer exists: it reads "Частину п'яту статті 67 виключено на підставі Закону № 3494-IX від 22.11.2023". The same 3494-IX amended 2136-IX (both cards carry an edition dated 24.12.2023, and 2136-IX's header lists it), without touching this list, which keeps its 2352-IX wording. Part 4 exists, yet the Rada's editors mark only part 3 as disapplied; every other provision in the list carries a note. | #n429, #n1886, #n430, #n1621; 2136 #n26, #n70, #n62, #n104; build/ogd/cards.csv | measured |

## Other findings, not in Lean

* ст. 62 and ст. 65 still carry the note that their operation was suspended by a 1991 resolution "на період
  реалізації Програми ... (1991 рік - перше півріччя 1993 року" (#n393, #n416). The period ended in 1993. Measured
  (the note); that it has no effect now is inferred.
* The note under ст. 63 dates Law № 871-12 "від 20.33.91" (#n411), a month 33. The same law is dated 20.03.91 in the
  notes under ст. 50 to 58. Measured.
* ст. 62 ч. 1 defines overtime as work beyond the day of "статті 52, 53 і 61" (#n394). In wartime ст. 53 does not
  apply, so one of the three references points to a provision with no force for the duration. Measured.
* ст. 107 pays holiday work by reference to "(частина четверта статті 73)" (#n654), and ст. 67 ч. 3 moves a day off
  that falls on a holiday "(стаття 73)" (#n429). In wartime ст. 73 does not apply, so both have nothing to act on
  (the second is itself disapplied). Measured.
* The register card of 2136-IX lists an amendment by 4840-IX ("Про основні засади державного нагляду (контролю)")
  with the date 30000101, that is, not yet in force. It is not in the archive text read here. Measured from
  build/ogd/cards.csv; what it changes is unknown (by its title, inspections, not working time: inferred).

## What could not be settled

* Whether ст. 1 ч. 3 of 2136-IX displaces the Code's night-work bans (ст. 55, 175, 176, 192 as to nights). Both
  readings are modelled; neither leaves ст. 8 ч. 1 doing sensible work.
* How to count the parts of ст. 51, and so who is exempt from the shorter night shift under ст. 54 ч. 1 (moot in
  wartime, where ст. 54 ч. 1 does not apply).
* Which reading of "від 15 до 16" and "від 16 до 18" is right for a 16-year-old.
* Whether 2136-IX still disapplies the present ст. 67 ч. 4 (#n1886). The local archive has only the current text of
  ст. 67, so what ч. 4 said in 2022, when 2352-IX wrote "третьої - п’ятої", is not known here.
* Whether ст. 59 binds only shift work. The module assumes so; read for every job, it forbids an eight-hour day with
  a lunch hour.
* The Cabinet's list of branches where women may work at night (ст. 175) and the critical-infrastructure list are
  inputs, not read.
* The Constitutional Court decision № 3-р/2026 of 19.05.2026 noted on 2136-IX (#n155, #n157) concerns leave (ст. 12)
  as far as the text shows; its full text is not in the archive.
