# Procedural deadlines that diverge across ЦПК, ГПК and КАС

The Civil (ЦПК, 1618-15), Commercial (ГПК, 1798-12) and Administrative (КАС, 2747-15) procedure codes were
restated together by Law 2147-VIII of 03.10.2017 (in force 15.12.2017). They share much of their text, so the same
step usually has the same deadline in all three. `tools/terms.ts` finds where it doesn't. These notes are the hand
check of every pair it reported, done against the Rada archive edition in `build/ogd` (texts.csv dates: ЦПК and
ГПК 25.11.2026, КАС 23.10.2026).

Anchors are paragraph anchors in the official HTML: `ЦПК 387 #n8790` is
zakon.rada.gov.ua/laws/show/1618-15#n8790 (ГПК: 1798-12, КАС: 2747-15).

## Method

- Extraction (`limitsOf`): a number (digits, or number words in any case: "сорока п'яти") followed by an optional
  "робочих|календарних" and a unit (день, доба, година, тиждень, місяць, рік); compound adjectives before "строк"
  ("у п'ятиденний строк", "тримісячного строку"); "протягом дня|місяця|року"; "наступного [робочого] дня"; and
  "у день надходження" (same day, 0 days). Ages ("віком до чотирнадцяти років"), calendar years ("1950 року") and
  times of day ("до 24 години") are dropped.
- Recall check: every unit word in the three codes that produced no limit was listed. All of the roughly 160 leftovers
  were not durations ("з дня", "у день", "останній день", "двадцять четвертої години").
- Pairing: every paragraph is reduced to the first 5 letters of its words, minus words that name the court or
  the party and differ by design (господарський, адміністративний, позивач, суб'єкт владних повноважень, …).
  Each paragraph is matched with its most similar paragraph (Jaccard) in each other code. A pair is kept when the
  match holds both ways and the similarity is at least 0.4. A read of the band from 0.4 to 0.5 found only true
  parallels (one code adds a sentence). Below 0.4 the matches were neighbouring paragraphs.
- A pair is reported when the multisets of limits differ. The tool labels it `value` (each side has a limit the
  other lacks), `extra` (one side adds a limit) or `moved` (the missing limit sits in another paragraph of the same
  article). The label is only a hint, and every pair below was read.

## Counts (build/terms.json, this edition)

| | ЦПК | ГПК | КАС | КПК | КУпАП |
|---|---|---|---|---|---|
| time limits extracted | 295 | 222 | 345 | 308 | 520 |

- Parallel paragraph pairs with a limit on either side, compared: 441 (over the three pairs of codes).
- Pairs whose limits differ: 53 (value 21, extra 16, moved 16).
- After the hand check: 8 pairs (5 findings) are suspicious, 31 pairs are deliberate or one code is silent,
  and 14 pairs are the same rule split across paragraphs.
- КПК and КУпАП are extracted for context only. Their limits are not paired: their procedures have no
  counterpart text in the other codes. The КУпАП count includes sanctions ("арешт на строк до п'ятнадцяти діб").

## Suspicious

Same procedure, same or near-identical wording, different number.

| # | Step | ЦПК | ГПК | КАС | Where the difference comes from |
|---|---|---|---|---|---|
| S1 | Case file returned to the first-instance court after the appeal | 387.1 #n8790: **5 days** ("у п'ятиденний строк направляється") | 285¹.1 #n4512: **15 days** ("у п'ятнадцятиденний строк повертається") | 326.1 #n12123: **15 days**, same words as ГПК | **Law 142-IX of 02.10.2019.** It added ГПК 285¹ and restated КАС 326.1. In the same law it restated the matching cassation-stage rule in all three codes: ЦПК 422.1, ГПК 319.1 and КАС 360.1, all 15 days ("{Частина перша статті 422 в редакції Закону № 142-IX}" #n9817). ЦПК 387 carries no note, so 142-IX changed the cassation rule in ЦПК but not the appeal rule. Most likely a missed article. |
| S2 | Hearing on costs after the judgment, when evidence of costs comes late | 246.2 #n7828: **20 days** | 221.2 #n3153: **15 days** | 143.4 #n10559: **15 days** | **Law 4508-IX of 18.06.2025** restated all three paragraphs on the same day ("{Частина друга статті 246 в редакції Закону № 4508-IX}" #n10496, ГПК #n5133, КАС #n13932). The wording is identical. The same law set the additional-judgment term to 10 days in all three (ЦПК 270.3 #n8093, ГПК 244.3 #n3416, КАС 252.3 #n11476). So this is not an amendment missing from one code: one law wrote 20 in ЦПК and 15 in the others. Unverified whether that was intended. Reading the law settles it. Its register number in cards.csv is 4508-20, so it should be at zakon.rada.gov.ua/laws/show/4508-20 (link built from that number, not opened: no network here, and the law is not in the offline archive). |
| S3 | Registration body answers the court's request for the defendant's address | 187.7 #n7472: **5 days** "з моменту отримання" | 176.7 #n2874: **5 days**, same words | 171.4 #n10810: **3 days** "з дня отримання" | **No amendment.** None of the three articles has a note on this part, so the numbers stand as enacted by 2147-VIII in 2017. The duty falls on the same body, and nothing about administrative cases explains 3 days. |
| S4 | Court opens proceedings once the address information arrives (defendant is a natural person, not an entrepreneur) | 187.1, 2nd paragraph #n7455: **next day** ("не пізніше наступного дня") | 176.1, 2nd paragraph #n2857: **5 days** ("протягом п'яти днів"), otherwise the same sentence | 171.8 #n10814: **5 days** (reworded, found by hand) | **No amendment** on ЦПК 187 or this part of ГПК 176 (ГПК 176.3 was restated by 3200-IX, a different part). It stands as of 2017. ЦПК itself uses 5 days for the same situation in court-order cases (ЦПК 167.1 #n7270), so ЦПК 187's "next day" is the odd one. |
| S5 | Witness-statement answers to written questions, simplified procedure | 93.3 #n6695: "- **до** першого судового засідання" (no lead time) | 90.3 #n2156: "- **за п'ять днів до** першого судового засідання" | (no matching paragraph) | **No amendment** on either article. Both stand as of 2017. The sentences match word for word up to this point. ЦПК looks like it lost "за п'ять днів". |

## Deliberate, or one code is silent

| Pairs | Step | ЦПК | ГПК | КАС | Verdict |
|---|---|---|---|---|---|
| 6 | Appeal term, and renewal when the full text came late | 354.1 #n8570: 30 days (decision), 15 days (ruling). Renewal points #n8573, #n8574 | 256.1 #n3544: 20 / 10. Renewal points #n3547, #n3548 | 295.1 #n11904: 30 / 15. Renewal points #n11907, #n11908 | Deliberate. ГПК has shorter terms throughout since 2017. Later changes left the numbers alone: 4173-IX restated paragraph 2 of part 1 in all three, and 2541-IX added a ЦПК-only paragraph for adoption cases (10 days, #n10526). |
| 4 | Cassation term, and renewal | 390.1 #n8810, 390.2 #n8812: 30 days | 288.1 #n3782, 288.2 #n3784: 20 days | 329.1 #n12142, 329.2 #n12144: 30 days | Deliberate. Same ГПК design as the appeal term. |
| 2 | Summons by notice on the judiciary website | 128.11 #n6911: 10 days, or 24 hours in restraining-order cases | 122.4 #n2366: 10 days | 130.1 #n10473: 10 days | Deliberate. Restraining orders are civil-only. Part 11 was restated by 2229-VIII of 07.12.2017. That this is the law that introduced restraining orders is inferred from the paragraph, not read in the law. |
| 2 | Claim must follow security for a claim filed before it | 152.4 #n7141: 10 days, or 30 days for a ship arrest | 138.3 #n2530: 10 / 30 | 153.2 #n10649: 10 days | Deliberate. No ship arrests in administrative cases. |
| 4 | Simplified procedure with no hearing: start of consideration on the merits, and acts limited by the first hearing | 279.2 #n8171, 279.3 #n8172: 30 days | 252.2 #n3483, 252.3 #n3484: 30 days | 262.2 #n11537, 262.3 #n11538: 30 days, or 15 for art. 263 cases | Deliberate. Art. 263 is a КАС-only class of short cases. All six parts were amended by 2234-VIII. |
| 2 | Transfer of a case to another court | 31.3 #n6247: no later than 5 days after the appeal term, or 5 days after the appeal is dismissed | 31.3 #n1723: same as ЦПК | 29.8 #n9771: next day after the appeal term | Deliberate drafting, low confidence. КАС words the rule differently and has no amendment notes. Same procedure, so worth a second look. |
| 2 | Costs after closing the case, leaving the claim unheard, or admission of the claim | 142.6 #n7042: court "може вирішити" within 15 days | 130.6 #n2456: same as ЦПК | 143.6 #n10561: "не пізніше десяти днів", on the party's application with evidence | Deliberate. A differently shaped rule, as of 2017. ЦПК 142 and ГПК 130 were amended by 1875-IX in parts 1 and 2 only. |
| 2 | Order for a court assignment (судове доручення) sent to the executing court | 87.2 #n6671: no term | 84.2 #n2128: no term | 83.2 #n10174: next day | КАС-only addition (2017). Nothing conflicts. |
| 2 | Ruling on the defendant's objection to simplified procedure | 277.4 #n8159: no term | 250.4 #n3471: no term | 260.4 #n11525: 2 days | КАС-only addition (2017). |
| 2 | Restoring a lost court file | 493.3 #n9596: 30 days | 362.3 #n4350: 30 days | 389.3 #n12616: no term ("за правилами цього Кодексу") | КАС is silent and its general rules apply. Not a conflict. |
| 1 | Cassation decisions served | 421.1 #n9036: no term (found by hand, the tool missed this pair) | 318.1 #n3999: 10 days ("у десятиденний строк") | 355.4 #n12330: no term | ГПК-only term (2017). Not a conflict. |
| 2 | Copies of the ruling that replaces one security measure with another | 156.3 #n7181: next day | 143.3 #n2583: next day | 155.3 #n10663: no term | КАС is silent (2017). The tool labels this pair `moved`, wrongly: the next-day term in КАС 155.2 #n10662 is the hearing, not the copies. A gap rather than a conflict. ЦПК 156 and ГПК 143 were amended by 2974-IX in part 4, not part 3. |

## Same rule, split across paragraphs (14 pairs, labelled `moved`, each read)

ЦПК 371 / ГПК 273 (30 days for an appeal against a ruling: ГПК 273.2 #n3681). ЦПК 39 / ГПК 38 / КАС 39 (late
challenge to a judge, 2 days: ЦПК #n6325, ГПК #n1802, КАС #n9857). ЦПК 186 / ГПК 175 / КАС 170 (refusal ruling sent
next day: КАС 170.3 #n10796). ЦПК 187 / ГПК 176 / КАС 171 (opening within 5 days: КАС 171.8 #n10814). ЦПК 444 /
ГПК 333 / КАС 380 (restitution heard within 20 days: КАС 380.9 #n12549). ГПК 224 / КАС 231 (remarks on the record,
5 days: КАС 231.2 #n11206). ГПК 329 / КАС 376 (renewal of the term to present a writ, 10 days: КАС 376.3 #n12503).

## Known gaps

- Mutual-best pairing misses a pair when one code splits a paragraph the others keep whole. Two misses were
  found by hand (ЦПК 421 ↔ ГПК 318, ЦПК 187 #n7455 ↔ КАС 171.8 #n10814). There may be more.
- A limit that one code states in a different article from the others is not compared.
- The amending laws are not in the offline archive, so where a note names the law, the earlier wording was not
  read. S1 rests on 142-IX's notes in all three codes, S2 on 4508-IX's.
- `node tools/terms.ts --min 0.3` lowers the pairing threshold to look for more pairs.
