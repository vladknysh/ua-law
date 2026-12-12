# Text gaps: D2, B3, E4, E5 over the acts in force

`node tools/textgaps.ts` reads every act in force in the Rada archive (2,477: the 23 codes and the laws in
`build/ogd`, both archive formats) and writes `build/textgaps.json`: counts per category and kind, and every hit with
its act, anchor (`#n1234`, or `#p12` in the old format), quote and, where one applies, a hand verdict. It also checks
`UaLaw/Cases/TextGaps.lean` (below) and exits non-zero if a Lean quote is not in the official paragraph, a dated row
disagrees with its quote, or a D2 or doubled-word hit has no hand verdict. Today is fixed at 2026-12-12
(`--today=YYYY-MM-DD` moves it). Categories as in docs/lexifina-taxonomy.md.

Run of 12 Dec 2026: 15 Lean quotes checked, 0 unreviewed. Build: `PATH=$HOME/.elan/bin:$PATH lake build
UaLaw.Cases.TextGaps` (no `sorry`, no `native_decide`).

## Counts and measured precision

Precision is what I found reading a random 20 of each kind (seeded shuffle of build/textgaps.json), or every hit
where there are fewer than 20. "Real" means the paragraph does what the category says, in the official text.

| Cat | Kind | Hits | Read | Real | What "real" means here |
|---|---|---|---|---|---|
| D2 | amount (live acts) | 7 | 7 | 3 operative, 2 not a defect, 2 descriptive | names karbovanets/roubles in a rule in force |
| D2 | spent-act | 48 | by rule | 0 operative | budget laws for 1992 to 1996 and one programme: spent as a whole |
| B3 | past-end | 131 | 20 | 16 (80%) | a rule scoped "тимчасово, до …" / "протягом 20NN року" whose end passed, still worded as in force |
| B3 | restated-after-end | 2 | 2 | 0 | Lexifina's strict B3: restated by a law adopted after its own end date |
| E4 | task (dated) | 80 | 20 | 20 (100%) | one-off task in transitional provisions, dated deadline passed |
| E4 | relative-deadline | 157 | 20 | 19 (95%) | "у тримісячний строк з дня набрання чинності цим Законом", act adopted 4+ years ago |
| E5 | unclosed-paren | 237 | 20 | 20 (100%) | more "(" than ")" in one paragraph |
| E5 | note-glued | 72 | 20 | 20 (100%) | a "{…}" note and an operative rule in one paragraph |
| E5 | doubled-word | 13 | 13 | 6 (46%) | a word written twice by mistake |
| E5 | note-unclosed | 8 | 8 | 7 | a "{" note never closed before the next article or point |
| E5 | unbalanced-guillemets | 1 | 1 | 1 | « without » (in a Soviet act's title, 2215-20#n1479) |
| E5 | ends-mid-word | 3 | 3 | 0 | none: headings ("Прикордонний контроль яхт") and place names |
| E5 | empty-point | 0 | | | no anchored list point without text exists |

By category (hits, acts): D2 55 in 12 acts (3 operative); B3 133 in 36 acts; E4 237 in 138 acts (29 bind someone
outside the state or carry a consequence, scored by `PRIVATE`/`CONSEQUENCE`); E5 334 in 156 acts.

Notes on the precision numbers:
- B3's four misses are all the same shape: the date picks past events the rule still governs ("консультація, надана …
  до 31 березня 2017 року … не підлягає застосуванню", "ділянки, … прийнятих до 1 січня 2022 року"). A participle or
  past-tense verb in the seven words before the date drops the hit (`RETRO`); these four had it further back.
- E4 dated: I first marked the Land Code X.6 hit false because a Constitutional Court note opens the paragraph. Read to
  the end, the paragraph holds the duty itself, so 20 of 20. The relative-deadline miss was a "протягом 15 років" term;
  numeric terms over two years are now dropped too.
- E5 unclosed-paren: 20 of 20 are factually open brackets, but nearly all are one shape: a nested bracket closed once
  ("земельні частки (паї)" inside "(…"), like the Ukrainian rule of closing nested quotes with one mark. For brackets no
  rule allows it, so it stays a defect, cosmetic. The fix would be mechanical.
- E5 note-glued: real as structure, and it bites tools: `tools/periods.ts` skips every paragraph that starts with "{",
  so it never sees the 72 rules glued to a note (Labour Code art. 79 part 7 among them).
- D2 is tiny because the Rada converted almost every amount: KUpAP and the Criminal Code fines sit in
  неоподатковувані мінімуми, the rest in hryvnias. Every karbovanets amount left is cured by the 1996 reform (Decree
  762/96: 100,000 karbovanets for 1 hryvnia; the karbovanets had replaced the Soviet rouble one for one in 1992), so
  Lexifina's verdict for all of them is not_a_defect. They are still words in force naming a dead currency.

## Method

- **D2.** `карбован…`, `крб.`, `рубл(ів|я|…)` as whole words, outside notes. Russian and Belarusian roubles (a
  foreign currency today, 2121-14 #n2934) and "купон" (bond coupons, air tickets) are left out. Budget laws for past
  years and programmes are `spent-act`; the 7 live hits carry a hand verdict in `tools/textgaps-review.json`.
- **B3.** Three scopes: "тимчасово, до|по <date>"; "до|по <date> (включно), <verb>" with an operative verb within three
  words; "протягом <year> року <verb>". The paragraph counts only if every scope in it ended before today (a ladder
  "до 31 грудня 2024 року …, а з 1 січня 2025 року до …" is not spent). Out: notes (and notes glued to the paragraph),
  amendment instructions, commencement clauses, budget laws, programmes and ratifications, ladder rows "з <date> по
  <date>" (tools/periods.ts covers those), retrospective scopes (`RETRO`). The strict B3 check reads the note after
  the paragraph for "в редакції Закону № … від …" or "доповнено … згідно із Законом …" adopted after the end date.
- **E4.** An infinitive task (`TASK`: забезпечити, розробити, привести, переоформити, …) with dated deadlines all
  past, inside transitional or final provisions (heading tracked per act) or in a law titled "Про внесення змін".
  Relative deadlines ("у шестимісячний строк з дня набрання чинності цим Законом") count only in acts adopted four or
  more years ago, for terms up to two years, and only where no note says a later law added or restated the paragraph
  (then "цим Законом" is unclear). Score: +2 a private addressee (суб'єкти господарювання, власники, банки, …), +2 a
  consequence (анулюється, втрачає, вважається, штраф, …), +1 a code, +1 not addressed to the Cabinet. `binds` is 3+.
- **E5.** Per paragraph, tables and old-format acts left out (their paragraphs are our own joins of hard-wrapped lines):
  a Cyrillic word of 3+ letters twice in a row (not in an amendment instruction, which quotes the text it fixes); more
  "(" than ")"; « and » unequal; a list point with no text; a last word seen only once in the corpus that starts a word
  seen 3+ times (a stub). Notes: braces tracked across paragraphs, flagged when a "{" is still open as the next article
  or numbered point starts, or at the end of the act; a paragraph that starts with notes and goes on with 20+ chars of
  lowercase text is "glued".

## The 10 strongest hits

1. **E4, Land Code, transitional point 6** (2768-14#n1926): "Громадяни та юридичні особи, які мають у постійному
   користуванні земельні ділянки, але за цим Кодексом не можуть мати їх на такому праві, повинні до 1 січня 2008
   року переоформити у встановленому порядку право власності або право оренди на них." A duty on private holders with
   a deadline 18 years gone, still worded as binding. Point 6¹ (#n2703), added later, deals with the same holders
   and leaves the date as it is. The Constitutional Court (5-рп/2005) struck the duty only as far as it was unfunded. Lean:
   `landReregistration`, `all_past`.
2. **E5, Electoral Code art. 239 part 9** (396-20#n3313): "у порядку, встановленому частиною частиною десятою цього
   Кодексу". A doubled word, and the reference names no article, so it points at "part 10 of the Code". Part 10 of
   art. 239 exists and is plainly meant. Lean: `vyk239_doubled`, `vyk239_part10_exists`.
3. **D2, Law on pension provision art. 79** (1788-12#n639): "частина карбованця менше п’ятдесяти копійок не
   враховується, а п’ятдесят копійок і більше округлюється до карбованця". The rounding unit is a thousandth of a
   kopeck today, so read as written it rounds nothing. Lean:
   `pension_rounding_unit_below_kopeck`.
4. **E4, Law on joint-stock companies, section XIX point 7** (2465-20#n2419): "Акціонерні товариства зобов’язані
   привести свою діяльність, у тому числі статути та внутрішні положення, у відповідність із цим Законом до
   31 грудня 2023 року." A private duty, three years past, still printed as a duty. Lean: `jscCharters`.
5. **B3, Law on compulsory state pension insurance art. 27 part 3** (1058-15#n488): "Тимчасово, по 31 грудня 2017
   року, максимальний розмір пенсії …". The main pension law still prints a lower cap that ended nine years ago, next
   to the permanent cap of ten subsistence minimums. Lean: `pensionCap2017`.
6. **E5, Labour Code art. 79 part 7** (322-08#n507): the martial-law note ("{У період дії воєнного стану не
   застосовуються норми частини сьомої статті 79 …}") and the rule on carrying over unused leave are one paragraph.
   Any reader that skips notes drops the rule; ours does (tools/periods.ts). 72 such paragraphs, mostly the Budget
   Code's yearly suspensions. Lean: `kzpp79_glued`.
7. **E5 and B3, Law on the state language art. 33 part 7** (2704-19#n780): "виконуються до 1 квітня 2023 року року
   мовою оригіналу". A doubled word in a provision whose end date has passed too. Lean: `medicines_doubled`.
8. **E5, Law on central executive bodies art. 10 part 4** (3166-17#n137): "{Пункт 13 … виключено на підставі Закону
   № 117-IX від 19.09.2019" with no closing brace. Points 14 to 16 that follow read as part of the note to any parser
   that honours braces. 7 such notes (Customs Code 4495-17#n7624, Housing Code 5464-10#n13, …). Lean: `unclosed_note`.
9. **B3, Law on enforcement, section XIII point 1¹** (1404-19#n1050): "До 1 січня 2018 року приватний виконавець не
   може здійснювати примусове виконання рішень за якими сума стягнення становить шість та більше мільйонів
   гривень". Spent eight years, still worded as a limit. Lean:
   `privateBailiffs2018`.
10. **D2, Law on privatisation of state housing art. 4** (2482-12#n44): "з розрахунку на кожного громадянина України -
    12 тис. карбованців", the nominal value of a housing cheque. 12 kopecks after conversion. Lean:
    `housing_cheque_12_kopecks`.

Also stated in Lean: Code of Administrative Procedure transitional point 2 (2747-15#n12736, "Тимчасово, до 1 вересня
2021 року"), Chornobyl law art. 54 (796-12#n529, a 3,000-karbovanets cap = 3 kopecks, verdict not a defect), the
spirits GI law art. 17 part 3 ("статті статті 61", 2800-20#n312), the oil and gas law art. 27 ("припинення дії дії",
2665-14#n502) and the national minorities law art. 3 part 1 (2827-20#n20, three "(" and two ")": where "далі - …"
ends is a guess).

## Rejected

- **Straight-quote parity** for unclosed quotes: 1,767 paragraphs with an odd count of `"`. Ukrainian drafting closes
  nested quotes with one mark ("Закону України "Про затвердження Указу Президента України "Про введення воєнного
  стану в Україні""), so an odd count is the norm. Only « » is checked.
- **Sentence ending mid-word**: no real case. The hapax-stub test gave 3 flags (two headings, a city name); a looser
  "ends in a lowercase letter" test gave 184, all headings, table cells, titles and list items ending in "та/або".
- **Empty list points**: 191 bare "1." / "-" paragraphs, all table cells without anchors. None anchored.
- **Lexifina's strict B3** (an amendment that sets an end date already past): 2 flags, both false (the dates pick past
  events). No dead-on-arrival end date found.
- **Commencement clauses** with past dates ("набирає чинності з 1 січня 2020 року"): spent by nature, nothing to
  learn; left out of B3 and E4.
- **Relative deadlines in amended paragraphs**: "з дня набрання чинності цим Законом" in a paragraph a later law added
  may mean either law. Left out (a note says "доповнено" or "в редакції").
- **D2 "купон"**: bond coupons ("акції, облігації, купони до них") and air-ticket coupons, not the 1992 to 1996
  coupon-karbovanets. **Foreign roubles**: Russian and Belarusian roubles are live currencies (2121-14 #n2934 on
  exchanging them is itself a B3 hit: "Тимчасово, до 31 грудня 2024 року").
- **Budget laws for past years**: spent as a whole, already counted elsewhere; not B3, E4 or D2 defects.

## Audit 26 (independent, adversarial)

1 refuted, 4 qualified, 3 confirmed. Changes made:
- Land Code X.6 (2768-14#n1926): refuted as binding. The paragraph's own note says the re-registration duty lost force
  (5-рп/2005), so it is spent text, not a live duty. Dropped from the strongest hits.
- Electoral Code art. 239 part 9: the doubled word and missing article are real, but the rule meant is art. 36 part 10
  (art. 167 part 8 cites it that way), not art. 239 part 10. Lean now proves `vyk239_means_art36_part10`.
- 1788-12 art. 79 and 2482-12 art. 4: real dead-currency words, but neither amount is operative (the first act no longer
  computes amounts; the cheque is indexed and privatisation is in square metres). Verdicts changed to descriptive, so D2
  has 1 operative amount in live acts, not 3.
- 3166-17#n137: the archive HTML closes the note with markup, so only a brace-tracking parser (ours) misreads points 14
  to 18. Cosmetic.
- 2704-19 art. 33 part 7 ("року року") and 1058-15 art. 27 part 3 (the 2017 cap still printed): confirmed.
- Precision rechecked: B3 8 of 10 real, 1 borderline; E4 relative deadlines 5 of 5. Two method gaps: "з … по" date
  ranges can slip through the exclusion (2755-17#n8488), and B3 ignores the Rada's "/* … */" marks for text a
  Constitutional Court decision affected.
