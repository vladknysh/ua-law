# Old-age pension: age and insurance record

`UaLaw/Rules/Pension.lean` encodes who is entitled to an old-age pension (пенсія за віком) under the law "Про
загальнообов'язкове державне пенсійне страхування" (1058-15, archive edition 22.10.2026): art. 26 (age and
record), art. 24 (record in months), art. 28 (minimum pension), art. 32 (the disability ladder, because it points
back into art. 26) and розділ XV (final provisions, "ПРИКІНЦЕВІ ПОЛОЖЕННЯ").

`node tools/rules-pension.ts` checks that every number the module uses is quoted word for word from the paragraph
it cites, and that the paragraph sits under the article or розділ named. Current run: 92 quotes in 1058-15
(edition 20261022), 2 in the 2026 budget law 4695-20 (edition 20260624), 3 in the Civil Code 435-15 art. 254
(edition 20260805), 1 in 3668-17 (edition 20240320). It exits 1 on any miss.

Anchors are paragraph anchors in the official HTML: `#n2163` is zakon.rada.gov.ua/laws/show/1058-15#n2163.
Build: `PATH=$HOME/.elan/bin:$PATH lake build UaLaw.Rules.Pension` (about 20 s; no `sorry`, no `native_decide`).

**Measured** below means proved by Lean from the hand encoding, with every number in it found word for word in the
text. It does not mean the Pension Fund or a court reads the text that way. **Assumption** marks a modelling choice
the text does not make.

## The model

A `Person` has a sex, a birth date and a record in months on the date of claim. `entitled incl p claim` is true
when one of four routes is open on the claim date:

| Route | Age | Record | Anchors |
|---|---|---|---|
| `at60` | 60, or a woman's reduced age (55 to 59 years 6 months, born by 31.12.1961) | at least the ч. 1 row: 15 years up to 31.12.2017, then 25 (2018) rising by one a year to 34 (2027), 35 from 2028 | #n465, #n2157 to #n2167, #n2169 to #n2179 |
| `at63` | 63 | the ч. 2 band: "від 15 до 25" up to 2018, then 16 to 26 (2019) up to 25 to 35 from 2028 | #n2181 to #n2191 |
| `at65` | 65 | the ч. 3 band: no row before 2019, then 15 to 16 (2019) up to 15 to 25 from 2028 | #n2193 to #n2202 |
| `anyAge` | any | from 1 January 2028, 40 years | #n2205 |

The ladder row is the one in force on the date the person reaches the age (#n2204: the record "визначається на дату
досягнення особою відповідного віку"); the record may be earned after that date (#n2203). Record is counted in
months (#n438). `incl` chooses how to read "до" in "від A до B років": `true` counts B in the band.

## Theorems

### The ladders as tables

| Theorem | In plain words | Anchors | Basis |
|---|---|---|---|
| `one_row_per_year` | Every calendar year, from the first row to the last and beyond in both directions, has exactly one ч. 1 row and exactly one ч. 2 row. ч. 3 has none before 2019 and exactly one from 2019. No gap year, no double year. | #n465, #n2157 to #n2167, #n2181 to #n2191, #n2193 to #n2202 | measured |
| `one_row_per_day` | The same for every valid date: "по 31 грудня" ends one row and "з 1 січня" starts the next, so no day is in two rows and none is in no row. | same | measured |
| `day_boundary` | 31 December 2024 asks 31 years at 60 (63 band up to 31); 1 January 2025 asks 32 (band up to 32). | #n2163, #n2164, #n2187, #n2188 | measured |
| `after_last_row` | From 2028, for every later year: 35 years at 60, 25 to 35 at 63, 15 to 25 at 65. The "починаючи з" rows never end. | #n2167, #n2191, #n2202 | measured |
| `before_2018` | Before 2018 both ч. 1 and the first ч. 2 row ask 15 years. | #n465, #n2181 | measured |
| `part2_reaches_back` | The first ч. 2 row has no start ("по 31 грудня 2018 року - від 15 до 25 років"), so read alone it covers 2005 too; there ч. 1 asks 15 years anyway. | #n2181, #n2180, #n465 | measured |
| `shape` | The bands chain: from 2018 the 63 band ends exactly where the 60 minimum starts; from 2019 the 65 band starts at 15 and ends exactly where the 63 band starts. Every minimum is at least 15. | #n2157 to #n2202 | measured |
| `ladder_step`, `ladder_mono` | The minimum at 60 and at 63 never falls from one year to a later one. | #n2157 to #n2191 | measured |

### Women born in 1961 or earlier

| Theorem | In plain words | Anchors | Basis |
|---|---|---|---|
| `women_rows_exact` | Every valid birth date up to 31 December 1961 falls in exactly one row of the table, every later birth date in none. The half-year steps ("по 30 вересня ... включно", "з 1 жовтня ...") leave no day out. | #n2169 to #n2179 | measured (every date of 1955 to 1962 checked, outside years by a bounds lemma) |
| `women_steps` | The ages are 55, 55.5, ... 60 years, half a year per row. The last row (born April to December 1961, "60 років") equals the general age: it changes nothing. | #n2169 to #n2179 | measured |
| `reduced_age_lowers_record` | A woman and a man born 1 March 1961, each with 27 years 6 months. She reaches 59 years 6 months on 1 September 2020 and needs the 2020 row, 27 years. He reaches 60 on 1 March 2021 and needs 28. On 1 June 2021 she is entitled, he is not; he is entitled at 63, in 2024. The reduced age moves her into an earlier, cheaper ladder year. | #n2178, #n2159, #n2160, #n2187 | measured; that her row is read at her reduced age is an assumption ("відповідного страхового стажу", #n2168) |

### Entitlement

| Theorem | In plain words | Anchors | Basis |
|---|---|---|---|
| `entitled_mono` | More record never takes the pension away: for every person, claim date and reading of "до". A person who outgrows the 63 band already has the 60 minimum of an earlier year. | #n2157 to #n2205 | measured |
| `to_reading_irrelevant` | Reading "до B років" with or without B gives the same entitlement for every person and date. | #n2181 to #n2202 | measured |
| `to_boundary` | The routes do differ: a man born 10 May 1961 with exactly 31 years, claiming in 2024, is in the 63 band "від 21 до 31 року" only if "до" includes 31; either way the 60 route (2021: 28 years) is open. | #n2187, #n2160 | measured |
| `below_15_never` | Less than 15 years of record: never entitled, at any age, on any date, under either reading. | every row; #n2205 | measured |
| `from_65_always` | 15 years and 65 years of age always give the pension, in every year. Before 2019 there is no ч. 3 row, but such a person reached 60 before 2018, when 15 years were enough. | #n465, #n2193 to #n2202 | measured |
| `first_age_65` | A man born 1 June 1965 with 20 years: 32 years needed at 60 (2025), the 63 band starts at 25 (2028); he is first entitled on 1 June 2030. | #n2164, #n2191, #n2202 | measured |
| `forty_years` | 40 years of record at 52: not entitled on 31 December 2027, entitled on 1 January 2028. | #n2205 | measured |
| `freeze_matters` | A man born 10 May 1964 with 31 years, claiming on 1 June 2026: entitled, because on 10 May 2024 31 years were enough. Reading the row in force on the claim date (2026: 33 years) would refuse him. | #n2163, #n2165, #n2204 | measured; #n2204 settles which reading the law takes |

### Disability ladder (art. 32) and "the pension age of art. 26"

| Theorem | In plain words | Anchors | Basis |
|---|---|---|---|
| `art32_rows` | Counting age in completed years, every age up to 59 has exactly one row in both tables (group I; groups II and III), and no age from 60 has any. | #n524 to #n548 | measured |
| `art32_literal_gap` | Read as "until the birthday" ("до досягнення особою 25 років включно"), the next row starts only at 26 ("від 26 років"): at 25 years and 6 months no group I row applies. The same gap follows every row. | #n524, #n525 | measured |
| `disability_61_no_rule` | For persons disabled after "пенсійного віку, передбаченого статтею 26", #n549 asks the record of "абзаці першому частини першої статті 26". Art. 26 sets no single age: the man of `first_age_65` reaches his at 65. Disabled at 61 in 2026, he has no art. 32 row (they end at 59) and has not reached the age at which art. 26 entitles him. Only the reading "pension age = 60" gives him a rule. | #n548, #n549, #n2164 | measured, under the individual-age reading |

### Minimum pension (art. 28) and розділ XV

| Theorem | In plain words | Anchors | Basis |
|---|---|---|---|
| `min_pension_2026` | 2026: with 30 years at 65, a woman gets 3458.80 UAH a month (40 % of 8647, more than 2595), a man 2224.28 (30/35 of 2595). Before 65 the man gets no minimum at all; the woman gets 2595.00. A man with 35 years at 65 gets 3458.80. | #n492, #n499, #n500, #n2207; 4695-20 #n34, #n31 | measured; proportion = record / full record is an assumption |
| `woman_30_years` | From 2028 a woman with exactly 30 years has the full record for the art. 28 minimum but not the 35 years art. 26 asks at 60; she is entitled only at 63. | #n492, #n2167, #n2191 | measured |
| `two_thresholds` | Two numbers for the same threshold: art. 28 asks 35 years (men) and 30 (women) for the full minimum; розділ XV п. 4^1 asks 25 and 20 for pensions granted before 3668-VI came into force on 1 October 2011. | #n492, #n1897, #n1896; 3668-17 #n20 | measured; scoped by date, not a contradiction |

Infrastructure (not findings): `covers_eq_coversYear` (a row of whole years covers a date iff it covers its year),
`covers_below` and `covers_above` (dates beyond every bound behave alike), `coversYear_cl` and `lift` (a year
outside 2017 to 2028 behaves like 2016 or 2029, so checking 14 years covers all years), `any1` to `any3` and
`entitled_eq` (rows to arithmetic), `ageDates` (60 comes at least 3 years before 63, 63 exactly 2 before 65),
`addMonths_valid`, `ageDate_valid`, `age60Months_le`.

## Surprises

1. **A woman can need less record than a man born the same day** (`reduced_age_lowers_record`). The women's table
   moves her age, and with it the ladder year. Measured, under the assumption that her row is read at her reduced
   age.
2. **Art. 26 is sex-neutral, art. 28 is not** (`woman_30_years`, `min_pension_2026`). From 2028 the pension at 60
   needs 35 years for everyone, while the full minimum needs 30 years for a woman and 35 for a man. Same record, same
   age 65: 3458.80 against 2224.28 UAH a month in 2026. Measured.
3. **Two thresholds for the same minimum** (`two_thresholds`): 35/30 in art. 28, 25/20 in розділ XV п. 4^1. The
   transitional one applies only to pensions granted before 1 October 2011, so they do not collide. Measured.
4. **"The pension age of art. 26" is not one number.** Art. 26 gives 60, 63, 65, a woman's reduced age, or any age
   with 40 years. Art. 32's ladder ends at 59, and #n549 covers only disability "після досягнення пенсійного віку,
   передбаченого статтею 26". A person disabled between 60 and their own art. 26 age falls under no rule unless
   "pension age" means 60 (`disability_61_no_rule`). 33 paragraphs of the law refer to an age "передбачений /
   встановлений / визначений статтею 26" (or its ч. 1), counted by regex over the archive (first #n197, last #n2704 in document order).
   Measured under one reading; which reading applies is not settled by the text.
5. **#n549 points at a spent paragraph.** It asks the record "зазначеного в абзаці першому частини першої статті 26":
   that is "не менше 15 років по 31 грудня 2017 року" (#n465). If that paragraph is read as ending on 31.12.2017,
   the pointer is dead for every disability after 2017; if it is read as 15 years, disability after pension age needs
   only 15 years while the old-age pension needs up to 35. Measured (the quote); the effect is a reading.
6. **Art. 32 has a gap read literally** (`art32_literal_gap`). "до досягнення особою 25 років включно" then "від 26
   років": in completed years it is seamless (`art32_rows`), read as "until the 25th birthday" it leaves almost a
   year after each row. Measured, both readings.
7. **The first ч. 2 row has no start** (`part2_reaches_back`). "по 31 грудня 2018 року - від 15 до 25 років" alone
   reaches back to any earlier date; ч. 2's opening ("починаючи з 1 січня 2018 року") cuts it. It never matters,
   because before 2018 ч. 1 asks the same 15 years (`before_2018`). Measured.
8. **ч. 3 has no 2018 row**, yet nobody with 15 years falls through at 65 (`from_65_always`). Measured.
9. **"від A до B" is ambiguous and it does not matter** (`to_reading_irrelevant`, `to_boundary`). At exactly B
   years a person is in two rows (60 and 63, or 63 and 65) under one reading and in one under the other; the outcome
   is the same. Measured.
10. **The last women's row is redundant** (`women_steps`): "60 років" for women born April to December 1961 is the
    general age. Measured.

## Assumptions (not in the text)

* The ladder row for a woman's reduced age is the ч. 1 row on the date she reaches it (#n2168 says only "за
  наявності відповідного страхового стажу").
* Ages are reached by adding months to the birth date; a day the target month lacks becomes the month's last day.
  This follows ЦК ст. 254 ч. 3 (435-15 #n1406) for terms in months; for terms in years ч. 1 (#n1402) says only
  "відповідні місяць та число" and has no rule for 29 February, so the month rule is used there too.
* The record is a single number of months on the claim date. The bonus year per year of list No. 1 work (#n447) is
  assumed already counted in it, and ч. 5's "40 і більше календарних років" is read as the same number.
* The 63 and 65 routes are not made conditional on "у разі відсутності ... стажу, передбаченого частиною першою":
  anyone in the band who also has the ч. 1 record is entitled at 60 anyway (`entitled_mono` covers the crossing).
* #n465 "не менше 15 років по 31 грудня 2017 року" is read as a row in force up to 31.12.2017. The words also allow
  "15 years of record earned by 31.12.2017"; the ladder that follows ("Починаючи з 1 січня 2018 року") favours the
  first reading.
* The minimum for a shorter record (#n500, "пропорційному до наявного страхового стажу") is record / full record
  (35 or 30 years) times the subsistence minimum, in kopecks rounded down.

## Not modelled, or not settled

* Which periods count as record (розділ XV п. 3^1, #n2435: sole traders on the simplified system 1998 to 2017,
  military service to 2017, maternity and childcare leave; art. 24^1 and 26^1: work abroad). The record is an input.
* Partial months (#n439 to #n444, ТП = Св : В) and the voluntary top-up.
* The pension amount (art. 27, П = Зп · Кс), the cap of ten subsistence minimums (#n488), and the +1 % per year over
  35/30 capped at 1 % of the minimum (#n494).
* Early and preferential pensions (art. 114, розділ XV п. 2), and the women's early retirement of п. 7^2 (#n1914),
  which ended on 1 January 2015.
* Pending amendments in the archive card of 1058-15: 4985-20 (from 1 July 2027) changes arts. 80 and 88, 5012-20
  (from 1 January 2028) renames the assistance law named in art. 28 ч. 3 абз. 2. Neither touches art. 26 or the
  numbers above (checked in the archive).
* Whether the Pension Fund picks the ladder row by the date of reaching the age, as #n2204 says, is not checked
  against practice (no network).
