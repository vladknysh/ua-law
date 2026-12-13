# Audit 32: the new broken references from Cabinet resolutions

Input: a frozen copy of `build/secrefs.json` (59 flags). Texts read: `build/sec/*.html` via `secLines`, target acts via `tools/art.ts` and `tools/para.ts`. All reads were local. No network calls were made.

## What was skipped

The report's `id="sec"` section covers 18 flags. Audit 21 confirmed 13 of them. Audit 30 judged 5. 17 of those 18 are still in this file: 1141-2011 n5, 121-2011 n462 and n463, 1268-2021 n76, 70-2007 n421, 15-2017 n25, 640-2017 n4, 328-2019 n176 and n189, 450-2012 n361, 560-2024 n265, n362 (twice), 260-2005 (twice), 823-2019 n231 and 943-2020 n229. The 18th, 596-2023 (the heading bug), is gone because it was fixed. **That leaves 42 new flags, all judged below.**

Audit 31 (build/audit31-results.json) already judged 4 of the 42, but the report does not include them yet. I rechecked them myself and reached the same verdict on all 4: 1044-95, 1071-2020 and 85-2020 are REAL, and 31-2023 is PARSER.

## REAL (20 flags, 14 resolutions)

All of these resolutions are in force: status 5 in `build/all/doc.txt`. I tried to refute each verdict in two ways. First, I looked for a frozen copy or an amending act. Second, I looked for a surviving provision at the cited spot.

### A. Substantive text that cites a gone provision

1. **164-2026-п #n85** (experimental PhD programme, 5 Feb 2026, runs two years). Quote: "з підстав, визначених абзацами першим і четвертим частини шостої статті 42 Закону України "Про освіту"". Law 2145-VIII art. 42 was restated by **Law 4742-IX of 18.12.2025** (#n2727). It now has two parts and sends academic integrity to the Law "Про академічну доброчесність" (#n2729). Measured: the register card dates that edition 31.07.2026.
   - The resolution was adopted after 4742-IX was passed and still cited the part about to disappear.
   - 4742-IX final provisions point 4 (#n560 to #n563) gives the Cabinet six months "з дня набрання чинності цим Законом" to bring its acts into line. Inferred: that deadline is about 31.07.2026, so it has passed.
   - Refutation attempt failed. The flag is live, fresh, and the programme is still running.
2. **24-2017-п #n14** (probation programmes procedure). Quote: "відповідно до пункту 4 частини другої статті 76 Кримінального кодексу України". KK art. 76 now has a new part 2 on domestic violence (#n3408), and the duty "виконувати заходи, передбачені пробаційною програмою" is **part 3 point 4** (#n3376). Part 2 has no points.
   - The #n414 note lists 2227-VIII of 06.12.2017 and 3342-IX of 23.08.2023. Inferred: 2227-VIII, the domestic violence law, inserted part 2.
   - The resolution was amended on 16.01.2024 and 03.09.2026 (#n30) without fixing #n14.
3. **436-2013-п #n45 and #n70** (sale of military land; 4 flags).
   - #n45: "у порядку, встановленому статтею 186^1 Земельного кодексу України". Art. 186^1 was repealed by **Law 1423-IX of 28.04.2021** (#n1744).
   - #n70: "відповідно до частин одинадцятої - двадцять сьомої, двадцять дев'ятої - тридцятої статті 137". ZK art. 137 was restated by **Law 1444-IX of 18.05.2021** (#n1377). It now has 24 parts and electronic auctions, so parts 27, 29 and 30 do not exist. The live-auctioneer procedure the resolution describes is gone.
   - The resolution has no amendment note since 2013.
4. **134-2021-п #n4 (legal basis) and #n35** (engaging privatisation advisers). Quotes: "Відповідно до частини другої статті 19 Закону України "Про приватизацію державного і комунального майна"" and "рішенням Кабінету Міністрів України, прийнятим відповідно до частини третьої статті 19". Parts 2 and 3 were repealed by **Law 2468-IX of 28.07.2022** (#n388, #n402; edition 19.08.2022).
   - Measured: no paragraph of 2269-VIII mentions "радник" any more.
   - The resolution was never amended.
   - Refutation attempt: 185-V (#n551) mentions advisers only for PPP projects, so the power did not move there.
5. **1204-2010-п #n97** (treasury loans for local cash gaps). Quote: "субвенцій, передбачених пунктами 6-9 частини першої статті 97 Бюджетного кодексу". The tool flags point 9, repealed by **914-VIII of 24.12.2015** (#n2386). Points 7 (#n2384, same law) and 8 (#n2385, 2709-IX of 03.11.2022) are gone too.
   - The paragraph was last rewritten on 18.03.2015 (#n90), when all four points existed.
   - Weight is low: the exclusion now covers only point 6, the education subvention.
6. **1243-2009-п (no anchors)** (compensation for property lost in resettlement from Chornobyl zones). Quote: "поділяється на зони відповідно до статті 2 Закону України "Про статус і соціальний захист громадян, які постраждали внаслідок Чорнобильської катастрофи" ( 796-12 )". Art. 2 was repealed by **Law 76-VIII of 28.12.2014** (#n33). Zones are now defined in 791а-XII art. 2 (#n18). The definition is stale but its meaning survives.
7. **1044-95-п (no anchors)** (information exchange on foreign trade control). Quote: "застосування спеціальних санкцій ... відповідно до статті 37 Закону України "Про зовнішньоекономічну діяльність"". Art. 37 was repealed by **Law 2473-VIII of 21.06.2018** (#n587; edition 07.02.2019).
   - This agrees with audit 31. It is borderline SPENT: the annex was last touched in 2000 and names abolished bodies.

### B. Legal-basis clauses whose enabling provision moved

These are the same class as 1141-2011, 640-2017, 1071-2020 and 85-2020. Each clause was valid when adopted, and in each case the power still exists elsewhere.

8. **620-2024-п #n4.** Quote: "Відповідно до пункту 1^1 частини другої статті 9 Закону України "Про громадянство України"". Art. 9 was restated by **Law 4502-IX of 18.06.2025** (note #n359; edition 16.01.2026). Part 2 now has points 1 to 5 and no 1^1. The exam power is in part 2 point 2, second paragraph (#n588).
9. **703-2022-п #n4.** Quote: "Відповідно до частини п'ятої статті 13 Закону України "Про наукову і науково-технічну діяльність"". Art. 13 was restated by **Law 4794-IX of 25.02.2026** (#n1303). The model statute power is now **part 4** (#n229).
10. **716-2019-п #n4.** Quote: "Відповідно до пункту 7 частини другої статті 17 Кодексу цивільного захисту". Art. 17 was restated by **Law 2228-IX of 21.04.2022** (#n1819) and has one part. The power is now art. **17^1 part 2 point 7** (#n1846). The #n1819 note also records that 1686-IX could not amend part 2 because it no longer existed.
11. **909-2021-п #n4** (3 flags: art. 13 part 5, art. 14 part 6, art. 17 part 7 of the Law "Про концесію" 155-IX). Arts. 13, 14 and 17 were restated by **Law 4510-IX of 19.06.2025** (#n1613, #n1650, #n1129). Under the restatement, art. 13 has parts 1 to 3, art. 14 parts 1 to 4 and art. 17 parts 1 to 6.
    - The e-auction power is now art. 7 part 6 (#n1461).
    - The resolution was amended on 09.12.2025 and 13.08.2026 (#n369) without fixing the preamble.
    - The preamble also cites five other provisions. I did not check them.
12. **1071-2020-п #n4.** Quote: "частини п'ятої статті 39 Закону України "Про технічні регламенти та оцінку відповідності"". Art. 39 was restated by **Law 4017-IX of 10.10.2024** (#n1164; edition 15.11.2024). It has two parts, and the power is now part 2 (#n1166).
13. **85-2020-п #n4.** Quote: "частини четвертої статті 11 Закону України "Про свободу пересування..."". Art. 11 was repealed by **Law 1871-IX of 05.11.2021** (#n113; edition 01.12.2021). This agrees with audit 31.
14. **943-2007-п (no anchors).** Quote: "Відповідно до частини другої статті 34 Закону України "Про Державний реєстр виборців" ( 698-16 )". The law was restated by **Law 2536-VI of 21.09.2010** and now ends at art. 33.
    - Measured: no paragraph of the current 698-16 gives the Cabinet any power over the staffing of register bodies. The only Cabinet mentions are classifiers (#n133) and statistics (#n343, #n401).
    - So the basis is stale and has no visible successor. This is the strongest of the basis cases.
    - This flag survives only because of a bug. `restated()` misses this law's restatement note (see the note after the parser fixes).

## SPENT (14 flags, 9 resolutions)

These are real dead references, but each act is spent, one-off, or serves a regime that no longer exists.

| Resolution | Cited | Repealed by | Why spent |
|---|---|---|---|
| 11-2015-п #n55, #n71, #n82 | BK art. 103^4 | 2709-IX of 03.11.2022 (#n2457) | The medical subvention procedure. Measured: the Budget Code no longer mentions "медичн... субвенц..." anywhere. The resolution was last amended in 2019. |
| 618-2015-п #n4 (basis) | BK art. 103^4 part 3 | same | The distribution formula for the same abolished subvention. Last amended 27.01.2021. |
| 318-2012-п #n4 (basis) | BK art. 21 part 1 | 2646-VIII of 06.12.2018 | Approved the budget forecast for 2013 and 2014. |
| 320-2013-п #n4 (basis) | BK art. 21 part 1 point 3^1 | same | Debt strategy for 2013 to 2015. |
| 1229-2021-п #n4 (2 flags, basis) | 931-IX art. 6 part 1 point 9; art. 17 part 2 | 1962-IX of 15.12.2021 (#n83; art. 17 restated, #n274) | Point 1, the only substantive point, lost force by No. 598 of 17.05.2022 (#n5). What is left is executed amendments to No. 411. |
| 1256-2005-п (basis) | 1242-XIV art. 1 part 2 | 2856-VI of 23.12.2010 (p16) | Shipbuilding support. The whole law is now a shell: art. 2 is gone (4495-VI) and art. 2-1 ran from 1 Jan 2005 to 1 Jan 2012 (p18). |
| 368-2006-п (3 flags) | 1242-XIV art. 1 | same | The duty-free import list for the same scheme. |
| 225-2001-п (basis) | 1533-XIV art. 19 part 2 | 2464-VI of 08.07.2010 (#n226) | The contribution ceilings for the separate social funds. Inferred: the single social contribution (2464-VI) replaced those funds in 2011. Last amended in 2004. |
| 308-2020-п #n21 | 5067-VI art. 47^1 | 2220-IX of 21.04.2022 (#n965) | A one-off COVID allocation of 2020 to the unemployment fund. |

## PARSER (8 flags, 6 resolutions), grouped by cause

### P1. Frozen copy inside a restating act whose title escapes the filter (2 flags)

- **1009-2022-п #n193.** The heading #n9 reads "ЗАТВЕРДЖЕНО постановою ... від 7 лютого 2018 р. № 65 (в редакції постанови ... від 10 вересня 2022 р. № 1009)". The live statute is in 65-2018-п, restated again by No. 460 of 26.04.2024 (#n15). Its "Виділ та припинення товариства" section (#n2890) does not cite art. 84. The frozen clause means 514-VI art. 84 part 4 (#n1224, the 90 percent merger). 2465-IX was adopted on 27.07.2022 but took effect only on 01.01.2023.
- **31-2023-п #n1787.** The same pattern under the heading "ЗАТВЕРДЖЕНО постановою ... від 5 червня 2019 р. № 594 (в редакції постанови ... від 13 січня 2023 р. № 31)". Measured: the live 594-2019-п has no "восьмої статті 71". This agrees with audit 31.

**Fix (tools/secrefs.ts).** Keep a current-annex flag while walking `lines`. On a line matching `/^ЗАТВЕРДЖЕНО\s+постановою[^(]*№\s*(\d+)\s*\(в редакції постанови[^)]*№\s*(\d+)\s*\)/`, compare the first number with the resolution's own number from the card's nreg. If they differ, blank every line until the next `^ЗАТВЕРДЖЕНО` line. Blank it the same way the narrative rule already does, so line numbers stay aligned.
- This handles mixed acts: 31-2023 keeps its own Положення про винагороду (#n11).
- It also covers 1558-2024 (audit 30) without widening the title regex.

### P2. A superscript point read as a range (1 flag)

- **80-2026-п #n17.** The HTML is `<a href="/go/2456-17">пунктом 1</a><a href="/go/2456-17"> - 2</a> частини першої статті 66`, which means point **1^2**. That point exists (#n2209), so the reference resolves. The tool read it as the range 1 to 2 and flagged point 2, which was repealed in 2018. The same sentence's "статті 64 - 1" was read correctly as 64^1.

**Fix (tools/secrefs.ts, before `scanArticle`, or in refs.ts).** A singular noun cannot head a range. After `пунктом|пункту|підпунктом|підпункту|частиною|статтею`, rewrite `N - M` or `N-M` to `N^M`. Leave `статті` alone, because it can also be a plural. Ranges keep their plural nouns: `пунктами 6-9` (1204-2010 #n97) and `частин одинадцятої - двадцять сьомої`.
- A stronger signal is also available. Two adjacent `<a>` elements to the same act, the second holding only ` - M`, are a superscript. The link-grading pass already collects these.

### P3. An old-format heading "Стаття 109-3." decoded as a flattened number (2 flags)

- **1111-2004-п (no anchors, twice).** Quote: "відповідно до статті 109-3 Закону України "Про Державний бюджет України на 2004 рік" ( 1344-15 )". The act exists: 1344-15 p624 reads "Стаття 109-3. Установити, що надходження від приватизації...".
- `loadAct` reads 1344-15 as html-old with `flat = true`. `HEAD` splits each heading into raw "109" and extra 3, so nine headings in a row have raw "109". `decodeHeadings` then yields 109, 109-2, 109-4, 109-6, 109-8, and 109^3 disappears. Measured: the arts list is "105 106 107 108 109 109-2 109-4 109-6 109-8 110 111".
- The same form appears in 1242-14 ("Стаття 2-1", p18).
- The resolution is spent anyway (the 2004 budget).

**Fix (tools/rada.ts `parseLines`).** When `flat` is set and a heading has `extra`, and its raw equals the previous heading's raw (or the previous decoded `n`), read it literally as `{ n: Number(raw), s: extra }`. Do not decode it, and do not form `s * 100 + extra`. The TXT form "9610-1" never repeats its raw, so it keeps the current path.

### P4. A part after a one-paragraph "Примітка." dropped (1 flag)

- **1145-2022-п #n4.** Quote: "Відповідно до частини четвертої статті 14^2 Кодексу України про адміністративні правопорушення". KUpAP art. 14^2 has three paragraphs, then "Примітка. Режим фотозйомки..." (#n2871), then #n2872: "Порядок внесення відомостей про належного користувача транспортного засобу ... встановлюється Кабінетом Міністрів України."
- #n2872 is the delegation the resolution implements, word for word in its title, so the Cabinet counts it as part 4.
- corpus.ts stops parts at the note (line 75: `if (/^Примітк/.test(l)) { if (!numbered && ...) break; ...`).
- Inferred: 1231-IX of 16.02.2021 inserted the note before the last part.

**Fix (tools/corpus.ts, not secrefs).** In an unnumbered article, a note made of one paragraph that starts "Примітка." and is not followed by "1." items ends after that paragraph. Later paragraphs that do not start with a digit resume the parts.
- Before adopting this, diff `build/findings.json`, because KK and KUpAP notes often run to several paragraphs.
- A narrower fallback: accept part k when the article has k minus 1 parts, then one one-paragraph note, then exactly one more paragraph.

### P5. A deliberate reference to an article repealed before the resolution was written (2 flags)

- **1180-2019-п #n3 (title) and #n5.** "Скасувати дію спеціальних санкцій, застосованих ... відповідно до статті 37 Закону України "Про зовнішньоекономічну діяльність" до 7 лютого 2019 року."
- The resolution was adopted on 04.12.2019 to wind up sanctions imposed under art. 37, which 2473-VIII had repealed (edition 07.02.2019). Its "до 7 лютого 2019 року" is that date.
- The reference is correct by design, and the act is one-off.

**Fix (tools/secrefs.ts).** For faults `articleRepealed`, `partRepealed` and `pointRepealed`, take the date from `repealNote(...)` ("від dd.mm.yyyy"). If `paraDate` is later, count the reference as historical, not broken. Better still, compare against the date the repeal took effect, from the target's card history (`YYYYMMDD:0:<repealing nreg>`).

## Note: a filter gap that is not counted as a parser error

`restated()` in tools/check.ts matches only `^\{(?:Кодекс|Закон|Конституцію)\s+в редакції Закону ...`. Some laws write just `{В редакції Закону № 2536-VI від 21.09.2010, ...}`; measured in 698-16 and in 1952-15 (`{В редакції Закону № 834-VIII ...}`). For those laws the predecessor rule never fires. That is why 943-2007 (above) and the already-confirmed 1141-2011 are flagged at all.
- Widening the regex to `/^\{(?:(?:Кодекс|Закон|Конституцію)\s+)?[Вв] редакції Закону № \S+ від (\d\d)\.(\d\d)\.(\d{4})/` would make the filter consistent. It would also silently drop both of these real stale bases.
- **Recommendation:** list predecessor references to a restated law as their own class ("stale legal basis after restatement"). Do not skip them, because audits 21, 31 and 32 all count these as real.

Also on the predecessor rule: `tDate` uses the adoption date. A law adopted but not yet in force (2465-IX, adopted 27.07.2022, in force 01.01.2023) is treated as already governing. The entry-into-force date from the card would fix this. It mattered only for 1009-2022, which P1 removes anyway.

## Counts

| Verdict | Flags | Resolutions |
|---|---|---|
| REAL, substantive text (134-2021 #n4 is a basis clause, counted here with its #n35) | 11 | 7 (164-2026, 24-2017, 436-2013, 134-2021, 1204-2010, 1243-2009, 1044-95) |
| REAL, stale legal basis | 9 | 7 (620-2024, 703-2022, 716-2019, 909-2021, 1071-2020, 85-2020, 943-2007) |
| SPENT | 14 | 9 |
| PARSER P1, frozen copy | 2 | 2 |
| PARSER P2, superscript as range | 1 | 1 |
| PARSER P3, old-format "Стаття N-M." heading | 2 | 1 |
| PARSER P4, part after a note | 1 | 1 |
| PARSER P5, deliberate post-repeal reference | 2 | 1 |
| **Total new** | **42** | 29 |
| Already judged (skipped) | 17 | |
| **File total** | **59** | |

After the P1 to P5 fixes the checker would report 51 flags: 17 old, 20 REAL and 14 SPENT. Inferred: the P4 fix also needs a corpus regression run.

Best candidates for the report:
- 164-2026, a fresh resolution that missed the 4742-IX alignment deadline.
- 24-2017, a probation procedure pointing at the wrong part of KK art. 76 even after two amendments.
- 436-2013, a land-sale procedure still built on pre-2021 in-person auctions.
- 134-2021, an adviser procedure with no statutory basis left.
- 943-2007, a staffing power the current law no longer grants.
