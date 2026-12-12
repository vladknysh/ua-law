# Appeal, cassation and review terms across the procedure codes

`UaLaw/Rules/Deadlines.lean` encodes the time limits for appeal, cassation and review in the Civil Procedure Code
(ЦПК, 1618-15, archive edition 25.11.2026), the Commercial Procedure Code (ГПК, 1798-12, 25.11.2026), the Code of
Administrative Procedure (КАС, 2747-15, 23.10.2026), the Criminal Procedure Code (КПК, 4651-17, 28.11.2026) and the
appeal of an offence ruling in the Code of Administrative Offences (КУпАП, 8073-10, 15.11.2026, ст. 287 to 297^2),
then proves each code's numbers and the divergences between them. It complements `tools/terms.ts`
(docs/terms-notes.md), which sweeps every limit in ЦПК, ГПК and КАС by text similarity; this module reads the
appeal chain by hand, adds КПК and КУпАП, and models what the numbers do to a real filing.

`node tools/rules-deadlines.ts` reads the 84 rows of `table` straight from the Lean file. Each row carries the
code, the step, the number, the unit, the article, the paragraph anchor and a quote. The check fails unless the quote
is found word for word in that paragraph, the paragraph sits under that article, and the quote states exactly one time
limit (as `limitsOf` in tools/terms.ts reads it) equal to the row's number and unit. 32 more quotes back the
non-numeric facts (who the one-year cap binds, what starts the clock), each with the Lean snippet that encodes it.
Current run: 117 checks pass. A changed number (ГПК 20 to 21 days), a wrong article (КАС 296 for 295) and a quote that
holds two limits were each caught.

Anchors are paragraph anchors in the official HTML: `ЦПК 354 #n8570` is zakon.rada.gov.ua/laws/show/1618-15#n8570
(ГПК: 1798-12, КАС: 2747-15, КПК: 4651-17, КУпАП: 8073-10). Build: `PATH=$HOME/.elan/bin:$PATH lake build
UaLaw.Rules.Deadlines` (seconds; no `sorry`, no `native_decide`). 24 theorems.

**Measured** means proved by Lean from the hand encoding, with the words it rests on found verbatim by the checker.
**Inferred** is a conclusion the text does not state. **Assumption** is a modelling choice the text does not make.

## The terms (measured)

| Step | ЦПК | ГПК | КАС | КПК | КУпАП |
|---|---|---|---|---|---|
| Appeal, judgment | 30 d, 354 #n8570 | 20 d, 256 #n3544 | 30 d, 295 #n11904 | 30 d (verdict), 395 #n3284 | 10 d (judge's ruling), 294 #n4524 |
| Appeal, ruling | 15 d, 354 #n8570 | 10 d, 256 #n3544 | 15 d, 295 #n11904 | 7 d, 395 #n3285; investigating judge 5 d #n3286; detention at trial 5 d #n6917 | none |
| Special appeal | adoption 10 d, 354 #n10526 | | offence-ruling claim 10 d, 286 #n11780 | | |
| Full text served late: window from service | 30 / 15 d, 354 #n8573, #n8574 | 20 / 10 d, 256 #n3547, #n3548 | 30 / 15 d, 295 #n11907, #n11908 | term runs from the copy for a person in custody or one ruled against without summons, 395 #n3287, #n3288 | none |
| Outer cap on appeal | 1 year from the full text, 358 #n8617 | 1 year, 261 #n3592 | 1 year, prosecutor or authority only, 299 #n11950 | none | none |
| Time to ask for renewal after "без руху" | 10 d, 357 #n8601 | 10 d, 260 #n3576 | 10 d, 298 #n11936 | | |
| Court's time, appeal on judgment / ruling | 60 / 30 d, 371 #n8700 | 60 / 30 d, 273 #n3680, #n3681 | 60 / 30 d, 309 #n12013 | none (detention rulings 3 d, 422^1 #n6928) | 20 d from receipt, 294 #n4527 |
| Extension of the appeal hearing | 15 d, 371 #n8701 | none | 15 d, 309 #n12014 | | |
| Cassation | 30 d, 390 #n8810 | 20 d, 288 #n3782 | 30 d, 329 #n12142 | 3 months, 426 #n3508 | none (294 #n4537: final) |
| Cassation, late service | 30 d, 390 #n8812 | 20 d, 288 #n3784 | 30 d, 329 #n12144 | convict in custody: from service, 426 #n3508 | |
| Outer cap on cassation | 1 year, 394 #n8856 | 1 year, 293 #n3832 | 1 year, prosecutor or authority only, 333 #n12187 | none | |
| Court's time, cassation on judgment / ruling | 60 / 30 d, 407 #n8952 | 60 / 30 d, 306 #n3918 | 60 / 30 d, 342 #n12242 | none | |
| Review, newly discovered | 30 d, 424 #n10474 | 30 d, 321 #n5111 | 30 d, 363 #n13919 | 3 months, 461 #n3732 | |
| Review, Constitutional Court decision | 30 d, #n10477 | 30 d, #n5114 | 30 d, #n13922 | 30 d, #n5831 | |
| Review, international court | 30 d, #n10478 | 30 d, #n5115 | 30 d, #n13924 | 30 d, #n5832 | 1 month, 297^2 #n4554 |
| Review caps | 3 years (newly discovered), 10 years (other), #n10481, #n10482 | same, #n5118, #n5119 | same, #n13926, #n13927 | none (acquittal: limitation period, 461 #n3733) | none |
| After the 10 years, international court | 30 d, #n10483 | 30 d, #n5120 | 30 d, #n13928 | | |
| Renewal of a missed term | 127 #n6883, no limit beyond the caps above | 119 #n2328 | 121 #n10395 | 117 #n1314; 60 d after martial law ends, #n7148 | 289 #n4503, 294 #n4524, 297^2 #n4555 |
| Offence ruling of a body | | | claim 10 d from the ruling, road safety 10 d from service, 286 #n11774; decided in 10 d #n11773; appeal heard in 10 d after the appeal term #n11781 | | complaint 10 d from the ruling, photo-recorded kinds 10 d from entry into force, 289 #n4503; heard in 10 d, 292 #n4512 |

Proved: `tspk_terms`, `hpk_terms`, `kas_terms`, `kpk_terms`, `kupap_terms` (each code's numbers);
`table_keys_unique` (no code states two terms for one step in the table).

## Findings (no visible reason in the text)

1. **КУпАП 289 and КАС 286 ч. 2 start the same 10 days from different events.** A ruling by a body can be
   challenged in court under both (КУпАП 288 sends the complaint to court "у порядку, визначеному Кодексом
   адміністративного судочинства"). For photo-recorded automobile-transport rulings and for КУпАП 132^2 (a
   consignor's waybill), КУпАП 289 #n4503 counts from entry into force, which КУпАП 291 #n4990 ties to service; КАС
   286 ч. 2 #n11774 names only road safety and so counts from the ruling itself. Issued on day 0 and served on day 15:
   КУпАП gives until day 25, КАС until day 10 (`photo_ruling_two_clocks`). For road-safety rulings it runs the other
   way: КУпАП 291 #n4508 puts a ruling in force when the letter comes back undelivered, and КАС counts only from
   service (`undelivered_road_ruling`); for a road-safety ruling issued on the spot, КУпАП counts from the ruling and
   КАС from service (`road_on_spot`). КУпАП 289 was amended five times (#n4504, last 1582-IX of 29.06.2021); the КАС
   paragraph has no amendment note in this edition. Inferred: the lists were extended in КУпАП without the matching
   change in КАС. Assumption: parking is not "безпека дорожнього руху" for КАС, following КУпАП's own separate list;
   read the other way, parking joins the road-safety case.
2. **The late-service right meets the one-year cap (ЦПК and ГПК).** ЦПК 354 ч. 2 #n8572 says a party served late
   "має право на поновлення" if it files within 30 days of service. ЦПК 358 ч. 2 #n8617 refuses to open any appeal
   filed a year after the full text, "незалежно від поважності причин", and its exceptions are a non-party not
   notified (#n8618) and force majeure (#n8619), not late service. Full text made on day 0 and served on day 350:
   an appeal on day 370 is inside the right and barred by the cap, in ЦПК and in ГПК (`late_service_vs_cap`). The
   same holds for cassation (390 / 394). The cap was restated by 4173-IX of 19.12.2024 in all three codes; the right
   was left as it was. Inferred: two articles of one code give two answers for the same filing.
3. **КАС 363 uses two knowledge standards for the same event.** ч. 1 п. 6 #n13924: 30 days from when the person
   "дізналася або повинна була дізнатися" that the international decision became final; ч. 2, last paragraph
   #n13928, the exception after ten years: "дізналася або могла дізнатися" of the same fact. ЦПК 424, ГПК 321 and КПК
   461 say "могла" in both places, and КАС 363 ч. 1 п. 1 also says "повинна була" for newly discovered circumstances
   where ЦПК and ГПК say "могла" (`kas_knowledge_inconsistent`). The whole article was restated by 4283-IX of
   11.03.2025 together with ЦПК 424 and ГПК 321 (#n13917, #n10472, #n5109). Inferred: a drafting slip in one code.
4. **КУпАП 297^2 gives one month where the four other codes give 30 days** for review on an international court's
   decision (#n4554 vs ЦПК #n10478, ГПК #n5115, КАС #n13924, КПК #n5832). A month is 28 days through February and 31
   through January (`intl_review_units`, `month_vs_thirty`). The only amendment is 192-VIII of 12.02.2015; the others
   were restated in 2017 and 2025. Inferred: КУпАП was left at the older form. Low stakes, but it is the one review
   term in КУпАП.
5. **ГПК 273 has no extension of the appeal hearing.** ЦПК 371 ч. 2 #n8701 and КАС 309 ч. 2 #n12014 let the appeal
   court extend by up to 15 days; ГПК 273 ends at part 3 (bankruptcy, amended by 3985-IX) and never had such a part in
   this edition's notes (`hpk_no_hearing_extension`; the checker fails if one appears). ГПК's shorter terms elsewhere
   would explain a stricter rule, but the text does not say so. Low confidence that it is a slip.
6. **КАС 295 and КАС 329 start the term from the full text on different triggers.** Appeal (295 #n11905): "розгляд
   справи здійснювався в порядку письмового провадження"; cassation (329 #n12143), and ЦПК and ГПК everywhere: "розгляд
   справи (вирішення питання) здійснювався без повідомлення (виклику) учасників справи". КАС 4 п. 10 #n9540 defines
   written proceedings to cover a separate procedural question too, so the effect is probably the same; the words
   differ, and both paragraphs were restated on the same day by 4173-IX (#n13830, #n13835) (`kas_trigger_differs`).
   Wording only; low weight.

## Differences by design

* **ГПК is shorter to file** (20 / 10 days for appeal, 20 for cassation, and the same windows from late service)
  while everything after filing matches ЦПК and КАС: caps, renewal asks, hearing times, review terms and caps
  (`hpk_shorter_to_file`, `trio_agree_after_filing`). It holds across every filing step, so it reads as one choice.
  The review terms were restated identically in all three codes by 4283-IX.
* **КАС's cap binds only a prosecutor or an authority** (299 ч. 2 #n11950, 333 ч. 5 #n12187, both restated by 4173-IX
  on the same day as the ЦПК and ГПК caps). A person is never barred, however late (`kas_person_never_barred`, proved
  for every decision and filing).
* **Each code's own late-service window equals its own term** (`late_window_equals_term`): no internal mismatch.
* **ЦПК adoption judgments: 10 days** (354 #n10526, added by 2541-IX), a special class.
* **КАС 286: a 10-day chain for offence rulings** (claim, first instance, appeal, hearing), and the many short КАС
  terms for elections and other urgent cases (ст. 273 to 289^10), which are not encoded.
* **КПК is a different system.** Verdict 30 days but rulings 7 and 5; cassation and newly discovered circumstances 3
  months; no hearing times for appeal or cassation (detention rulings 3 days); no outer cap; and instead of a
  late-service window, the term itself runs from the copy for a person in custody (`kpk_custody_from_service`). Its
  review rules for acquittals tie to limitation periods (461 #n3733 to #n3735).
* **КУпАП has no cassation** (294 #n4537: the appeal ruling is final) and no outer cap; its appeal of a judge's ruling
  (10 days, heard in 20 from receipt) is a different route from the КАС 286 claim against a body's ruling (heard in
  10 days after the appeal term).

## The model

* `table`: the 84 rows. `term? c s` the term, `num c s` its number.
* `Decision` (announced, short decision or no notice, full text made, served) and `Filing` (day, person or
  authority, the cap's exceptions). `verdict c stage d f` returns `inTime`, `renewalRight` (late but inside the
  window from service), `goodReason` (only the court's discretion is left) or `barred` (after the cap). Worked
  examples: `day_25`, `short_decision`, `late_service_vs_cap`.
* `KpkCase` and `kpkStart`: the КПК start from service.
* `Kind`, `OffenceRuling`, `kupapLast`, `kasLast`: the two clocks for offence rulings; `two_clocks_agree` proves they
  agree for a general ruling and a served auto-recorded road-safety ruling, for every timeline.

## Assumptions

* Whole days. A term of n days from an event on day e ends on day e + n: the event's day is not counted (ЦПК 123 ч. 1
  #n6868, ГПК 116 ч. 1 #n2314, КАС 120 ч. 1 #n10384). The move of a last day off a weekend or holiday is not modelled.
* One year is 365 days. A month is a calendar month, used only to compare with 30 days.
* "Не вручені у день його проголошення або складення" is read as: served on a later day than the day the term ran from.
* Parking rulings are not road safety for КАС 286 (see finding 1).

## Known gaps

* Only the general appeal chain and КАС 286 are encoded; the special КАС procedures and the КПК special proceedings
  (483^16, 422^1 beyond the hearing time) are not.
* The amending laws (4173-IX, 4283-IX, 1582-IX) are not in the offline archive, so their explanatory notes were not
  read. Findings 1 to 4 rest on the editorial notes in the codes.
