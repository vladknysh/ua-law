# Mobilisation deferrals

`UaLaw/Rules/Deferral.lean` encodes who is not called up during mobilisation under ст. 23 of the law "Про
мобілізаційну підготовку та мобілізацію" (3543-12, archive edition 31.07.2026), who can be called at all under the
law "Про військовий обов'язок і військову службу" (2232-12, archive edition 06.08.2026), and how Cabinet resolution
560-2024-п (the Order of call-up, "Редакція станом на 15.08.2026") restates the grounds in its додаток 5.

`node tools/rules-deferral.ts` checks that every quote the module relies on is found word for word in the paragraph
it cites, and that the paragraph sits under the unit named (an article or глава of a law; a point of the Order or
an annex of the resolution). It also checks that додаток 5 has rows 1) to 24) under ч. 1 and 1) to 6) under ч. 3
(the `annex5` table in Lean), and that the Rada's register cards of both laws carry an edition dated 12.04.2026
from 4826-IX. Current run: 46 quotes in 3543-12 (edition 20260731), 16 in 2232-12 (edition 20260806), 17 in
560-2024-п (edition 20260815, read from build/sec/560-2024-п.html, since Cabinet resolutions are not in the Rada's
bulk archive). It exits 1 on any miss; a deliberately corrupted quote and a wrong unit were both caught.

Anchors are paragraph anchors in the official HTML: `#n636` is zakon.rada.gov.ua/laws/show/3543-12#n636. Rows of the
resolution's table share one anchor (`#n362` for the whole of додаток 5). Build:
`PATH=$HOME/.elan/bin:$PATH lake build UaLaw.Rules.Deferral` (about 1 s; no `sorry`, no `native_decide`).

**Measured** means proved by Lean from the hand encoding, with the words it rests on found verbatim by the checker,
or read directly from a local file (named). It does not mean a ТЦК, the Ministry or a court reads the text that
way. **Inferred** is a conclusion drawn from measured text that the text does not state. **Assumption** is a
modelling choice the text does not make.

## The model

A `Person` has an age in whole years, a sex, a register status (призовник, військовозобов’язаний, резервіст), a
rank group, and one input per ground: children (age, dependent, disability, severe illness, other parent gone,
orphan), alimony arrears and the monthly payment, temporary unfitness in months, study, an academic post with its
rate, an office, basic service, БЗВП, a one-year contract, and Bool facts about third parties (constant care,
relatives killed, captivity).

* `grounds ch5 incl p` lists the grounds of ст. 23 a person has. `ch5` is the reading of ч. 5: `lawCh5` (the law
  now) or `resCh5` (the resolution). `incl` is the reading of "від 18 до 25 років" in ч. 7.
* `callable p`: a man on the військовозобов’язані or reservist register, under the reserve age limit of ст. 28.
* `compelled ch5 incl p`: callable and with no ground.

Grounds modelled: ч. 1 пп. 1 to 23 and one instance of п. 24 (2232-12 глава XII п. 7^1, which додаток 5 lists under
п. 24); ч. 3 пп. 1 to 6; ч. 5, 6, 7. Not modelled: the rest of п. 24 (open-ended), the details of п. 9, 13, 14
(taken as Bool), ч. 10 (a rule across several people).

## Assumptions

* "віком до 18 років", "до 60 років": the person has not yet reached that age. For 60 the text supports it:
  2232-12 ст. 37 ч. 6 п. 4 (#n2154) removes those who "досягли граничного віку".
* "6-12 місяців" (#n635) includes both ends; the Order's п. 63 (#n259) says "від шести до 12 місяців".
* "протягом 12 місяців з дня звільнення" (#n722) is fewer than 12 whole months since discharge.
* "на утриманні" and "виховують" are one flag. A minor's disability has no group; an adult child's has.
* "на умовах повної зайнятості" (#n661) is a full rate (100 hundredths).
* Reservists get the ст. 28 reserve limits; their own limit is not modelled.
* A person is fit unless the input says otherwise.

## Theorems

### Boundaries: ages, counts, months, rates

| Theorem | In plain words | Anchors | Basis |
|---|---|---|---|
| `three_children_boundary` | Three dependent children under 18 give the ground; two do not. A child who turns 18 drops out of the count. An adult child does not make up the number. A child not on the person's keep does not count. | 3543-12 #n636 | measured, with the "до 18" assumption |
| `alimony_boundary` | Alimony arrears of exactly three months of payments keep the ground. One kopeck more loses it ("перевищує"). Proved for every monthly payment. | #n636 | measured |
| `temp_unfit_window` | Of 0 to 24 months of temporary unfitness, exactly 6 to 12 give the ground; 5 and 13 do not. | #n635, Order п. 63 #n259 | measured, with the both-ends assumption |
| `disabled_child_no_gap` | For a child with a disability of group I or II, the parent is deferred at every age: п. 5 until 18, п. 7 from 18. Proved for every age. | #n638, #n640 | measured |
| `group_III_gap_at_18` | For a child with group III, the parent's deferral under пп. 5 and 7 ends on the child's 18th birthday (п. 7 needs I or II). Other points (п. 9 constant care) may still apply. | #n638, #n640 | measured |
| `sick_child_no_age_cap` | п. 6 writes no age, unlike п. 5. Read literally, a parent of a 20-year-old with a listed severe illness and no disability is deferred. | #n639 | measured (the literal reading); a reading that "дитина" means under 18 is not modelled |
| `academic_boundary` | A teacher at 0,75 of a rate qualifies, at 0,74 not. A member of the higher-education quality agency at 0,75 does not qualify (full-time needed). A researcher without a degree never does. | #n661 | measured, with the full-rate assumption |
| `student_boundary` | Day or dual study at a higher level qualifies; part-time study, or study at a level already reached, does not. | #n660 | measured |
| `basic_service_boundary` | After basic service, deferred at 24, not at 25 ("до досягнення 25-річного віку"). | #n670 | measured |
| `youth_contract_readings` | ч. 7 "віком від 18 до 25 років": a contract signed at 25 counts under the inclusive reading and not the exclusive one; at 24 both agree; at 17 neither. The 12-month window: 11 months yes, 12 no. ч. 5 of the same article leaves no such doubt ("до досягнення 25-річного віку"). | #n722, #n670, 2232-12 #n1870 | measured; which reading is right is not settled by the text |
| `age_at_contract_vs_now` | ч. 7 looks at the age when the contract was signed, ч. 5 at the age now. A 26-year-old who signed at 24 is still deferred (within 12 months); a 26-year-old with basic service is not. | #n722, #n670 | measured |

### Who is called: the 25 and 60 limits

| Theorem | In plain words | Anchors | Basis |
|---|---|---|---|
| `conscript_never_called` | A призовник is never compelled: only військовозобов’язані and reservists "які перебувають у запасі" are called. Призовники are "віком до 25 років"; at 25 they move to the військовозобов’язані register. | 2232-12 #n770, #n2099, #n2114 | measured |
| `women_never_compelled` | A woman is never compelled, whatever her grounds: her call-up is "у добровільному порядку". So the words "жінки та чоловіки" in ч. 1 пп. 3 to 8 and 15 only matter for a woman who volunteers. | 2232-12 #n1697 | measured; the consequence for "жінки та чоловіки" is inferred |
| `reserve_age_limits` | A rank-and-file man of 59 can be called, at 60 he cannot. A higher officer can be called up to 64, not at 65. | 2232-12 #n595, #n606, #n607, #n610, #n2154 | measured, with the "до 60" assumption |
| `higher_officer_outside_check_band` | A higher officer of 61 to 64 can be called, but ст. 22 ч. 6 obliges only men "віком від 18 до 60 років" to carry the registration document. Under the exclusive reading of "до 60" the gap is 60 to 64; under the inclusive one, 61 to 64. | 3543-12 #n630; 2232-12 #n607 | measured |
| `under_25_not_blanket` | Under 25 is not a blanket exemption. A 22-year-old reserve officer (officer ranks put a person on the військовозобов’язані register) with no basic service has no ground and is compelled; a 22-year-old with basic service has ч. 5. | 2232-12 #n2313; 3543-12 #n670 | measured |

### Overlaps

| Theorem | In plain words | Anchors | Basis |
|---|---|---|---|
| `deferred_iff_grounds` | "Deferred" is exactly "has at least one ground". | | measured |
| `grounds_stack` | Grounds stack: a father of three minors whose wife died, who is a full-time student, holds three grounds at once (п. 3, п. 4, ч. 3 п. 1). Nothing in ст. 23 makes grounds exclusive. | #n636, #n637, #n660 | measured |
| `point2_halves_differ` | ч. 2 lets "Особи з інвалідністю" and пп. 3 to 15 sign a contract; ч. 4 does the same for ч. 3 пп. 1 to 5; ч. 3 п. 6, ч. 5, 6, 7 allow call-up "за їх згодою". The second half of п. 2 (temporary unfitness) is in neither list, so the two halves of one point differ. Offices (пп. 16 to 23) and reservation (п. 1) also name no route. | #n658, #n669, #n707, #n670, #n671, #n722 | measured; that "no route named" means "no route" is inferred |

No ground contradicts another: every ground only adds a deferral. The one cross-person limit is ч. 10 (#n674): the
registry gives a deferral under пп. 9 to 14 to at most one person; п. 13 (#n646) says the same in its own words
("може лише одна особа з числа військовозобов’язаних"). A per-person function cannot express it, so it is not
modelled.

### The resolution against the law: the repealed ст. 10^1

| Theorem | In plain words | Anchors | Basis |
|---|---|---|---|
| `resolution_differs_only_on_bzvp` | The law and the resolution give different answers only for a person under 25 who passed БЗВП under ст. 10^1 and not basic service. Proved for every person and both readings of ч. 7. | 3543-12 #n670; 560-2024-п п. 66 #n265, додаток 5 #n362 | measured |
| `resolution_wider` | The resolution never takes away a deferral the law gives. | same | measured |
| `bzvp_case` | Such a person, if on the військовозобов’язані register at 22, is deferred under the resolution and compelled under the law. | same | measured (the register status is hypothetical) |
| `annex5_matches_law` | Every deferring point of ст. 23 has a row in додаток 5 and every row names a point of ст. 23 (no category omitted either way). The only row that cites a provision no longer in force is ч. 5's (ст. 10^1). | #n633 to #n722; додаток 5 #n362 | measured (rows counted by the checker) |

What exactly follows from the repeal:

1. 2232-12 ст. 10^1 reads only "{Статтю 10^1 виключено на підставі Закону № 4826-IX від 25.03.2026}" (#n1713).
   Measured.
2. The Rada's register cards of both 2232-12 and 3543-12 carry an edition "20260412:0:4826-20": the 4826-IX
   changes entered the texts on 12.04.2026. Measured from build/ogd/cards.csv. 25.03.2026 is the date of the law.
3. 3543-12 ст. 23 ч. 5 was amended by the same law (#n728) and now reads "які пройшли базову військову службу"
   with no mention of БЗВП (#n670). Measured.
4. The resolution, in the edition of 15.08.2026, still gives the ч. 5 deferral to those "які пройшли базову
   загальновійськову підготовку відповідно до статті 10^1 ... чи базову військову службу", twice: the Order's
   п. 66 (#n265) and додаток 5 row 3 (#n362), and asks for a "документ, що підтверджує проходження базової
   загальновійськової підготовки відповідно до статті 10^1". Measured.
5. Додаток 5 was amended after the repeal, by resolutions № 467 of 08.04.2026 and № 1019 of 13.08.2026 (#n400),
   without removing the reference. Measured (the note lists them; what each changed is not in the local file).
6. So the resolution grants a deferral the law no longer grants, to exactly the people of
   `resolution_differs_only_on_bzvp`. The law's own catch-all, ч. 1 п. 24, covers "інші ... у передбачених
   законом випадках" (#n657): a case provided by a law, not by a resolution. Inferred: the resolution's extra
   category has no basis in ст. 23 after 12.04.2026, and a document "відповідно до статті 10^1" cannot be issued
   for training after the article was removed.

### Smaller mismatches between додаток 5 and the laws

* Додаток 5 row ч. 1 п. 24 cites "пункті 7^1 глави ХІІ" of 2232-12. The point exists (#n1651, under "Глава XII
  ПРИКІНЦЕВІ ПОЛОЖЕННЯ"), but the resolution writes the numeral with Cyrillic letters (Х U+0425, І U+0406 twice) where
  the law uses Latin XII. Measured. A machine reading of the reference would miss it.
* The same row asks for a mark of discharge of "військовослужбовців строкової військової служби", while п. 7^1
  speaks of "військовослужбовці базової військової служби", and 2232-12 replaced "строкова" with "базова"
  throughout (#n2172). Measured; harmless in practice (inferred).
* Додаток 5 row ч. 7 moves the age: the law says "були прийняті ... за контрактом строком на один рік з числа
  громадян віком від 18 до 25 років" (#n722, the age when signing); the resolution says "військовозобов’язані та
  резервісти з числа громадян віком від 18 до 25 років, які ... були прийняті" (#n362), which can be read as the
  age now. Measured wording; that the second reading would exclude the 26-year-old of `age_at_contract_vs_now` is
  inferred and not modelled.

## What could not be settled

* The text of Law 4826-IX (4826-20) is not in the local archive (only its card in build/all/doc.txt). So the old
  wording of ч. 5 before the amendment, the old text of ст. 10^1, and whether 4826-IX has a transitional provision
  that keeps the deferral for people who had already passed БЗВП are unknown. If such a provision exists, the
  resolution's row would rest on it rather than on ст. 23.
* Whether anyone who passed БЗВП under ст. 10^1 and not basic service is on the військовозобов’язані register before
  25 (rather than the призовники register, where no deferral is needed) depends on the repealed text. `bzvp_case`
  assumes the register status.
* Which reading of "від 18 до 25 років" (ч. 7) and of "до 60 років" (ст. 22 ч. 6) is right. Both are modelled.
* Whether п. 6 has an implied age limit of 18 through the meaning of "дитина".
* ч. 10 and п. 13's "лише одна особа" across several family members, and the substance of пп. 9, 13, 14.
