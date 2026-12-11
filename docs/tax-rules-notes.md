# Tax Code rules: single tax, income tax, military levy

`UaLaw/Rules/SingleTax.lean` and `UaLaw/Rules/IncomeTax.lean` encode computable rules of the Tax Code
(Податковий кодекс, 2755-17, archive edition 28.11.2026). `node tools/rules-tax.ts` checks that every number they use
is quoted word for word from the paragraph it cites (70 quotes in 2755-17, 2 in the 2026 budget law 4695-20, edition
24.06.2026), and that the paragraph sits under the article or розділ XX subsection named.

Anchors are paragraph anchors in the official HTML: `#n6951` is zakon.rada.gov.ua/laws/show/2755-17#n6951.
Build: `PATH=$HOME/.elan/bin:$PATH lake build UaLaw.Rules.SingleTax UaLaw.Rules.IncomeTax`.

**Measured** below means proved by Lean from the hand encoding, with every number in it found word for word in the
text. It does not mean a court or the tax service reads the text that way. **Assumption** marks a modelling choice
the text does not make.

## Inputs from outside the Code

The Code states group ceilings and fixed rates in minimum wages and subsistence minimums "встановленої законом на
1 січня". The 2026 values come from the budget law 4695-20: minimum wage 8647 UAH (ст. 8, #n34), subsistence minimum
for able-bodied persons 3328 UAH (ст. 7, #n29). Theorems marked "2026" use them; the rest hold for any values.

## Single tax (SingleTax.lean)

| Theorem | In plain words | Anchors |
|---|---|---|
| `boundaries_2026` | A sole trader with no staff doing household services fits groups 1, 2, 3 at exactly 167 minimum wages (1 444 049 UAH in 2026); one kopeck more and group 1 is gone. The same at 834 (7 211 598 UAH, group 2 goes) and 1167 (10 091 049 UAH, group 3 goes, nothing left). | #n6951, #n6954, #n20923 |
| `ceilings_2026` | The three ceilings in kopecks for 2026. | same, 4695-20 #n34 |
| `qualifies_ignores_income` | Income affects only the ceiling test, nothing else. | (model) |
| `eligible_antitone` | Monotone: for any business, year and group, earning less never takes a group away. | #n6951, #n6954, #n20923 |
| `ceilings_nested` | In every year 167 ≤ 834 ≤ 1167 minimum wages. | same |
| `no_gap` | No gap: every income up to 1167 minimum wages fits group 3 (for the household-services trader, any year). | #n20923 |
| `above_1167_only_group4` | Above 1167 minimum wages only group 4 can remain, for every business and year. | #n20923, #n15148 |
| `group4_no_ceiling` | Group 4 has no income ceiling: a farming company with a 75 % agricultural share and a billion hryvnias of income is group 4. | #n15148 |
| `staff_boundary` | Group 2 allows 10 employees, not 11; group 1 allows none; group 3 has no limit for sole traders. | #n6953, #n6951, #n20923 |
| `land_boundary` | A group 4 family farm may have 0.5 ha to 20 ha, both ends included; 0.49 ha and 20.01 ha are out. | #n15154 |
| `farmer_no_staff` | One employee takes a family farm out of group 4. | #n15152 |
| `agri_share_boundary` | A company with a 75 % agricultural share is group 4; 74 % is not. | #n15148 |
| `decorative_boundary` | Exactly 50 % of farm income from decorative plants or furs keeps group 4; 51 % bars it ("понад 50"). | #n11988 |
| `owners_boundary` | 24 % of capital held by general-system companies is fine; 25 % bars groups 1-3 ("дорівнює або перевищує"). | #n6992 |
| `lease_boundary` | Leasing out 0.2 ha of land, 400 m² of housing and 900 m² of other premises is allowed; one more unit of any bars groups 1-3. | #n6989 |
| `realtor_group3_only` | A real estate agent, Internet provider or jeweller is group 3 only. | #n6955 |
| `general_system_client` | A service provider loses group 2 (keeps group 3) as soon as it serves a client that is neither a single-tax payer nor the population. | #n6952 |
| `shop_not_group1` | Selling goods anywhere but a market stall rules out group 1. | #n6951 |
| `eResident_group3` | An e-resident can be group 3, and only group 3. | #n20924, #n20929 |
| `eResident_needs_291_8` | Without 291.8, no e-resident could ever be group 3: an e-resident is a non-resident by definition, and 291.5.7 bars non-residents. | #n20866, #n6994, #n20929 |
| `excess_sole_trader_pays_more` | Above the group 3 ceiling a sole trader pays 15 % on the excess; a legal entity pays double its rate, 6 % or 10 %. For any excess, the sole trader pays more. | #n7094, #n7096, #n7101, #n7103, #n7118, #n12014 |
| `max_fixed_2026` | 2026 caps on council-set monthly rates: group 1 at most 332.80 UAH, group 2 at most 1729.40 UAH. | #n7080, #n7081 |
| `g3_combined` | Group 3 single tax plus levy: 6 % without VAT, 4 % with VAT, 5 % for an e-resident (no levy). | #n12009, #n12010, #n12011, #n22752, #n22760 |
| `group1_levy_exceeds_tax_2026` | 2026: a group 1 trader pays 864.70 UAH of military levy a month, more than 2.5 times the largest single tax a council may charge (332.80). | #n22759, #n7080 |
| `group2_levy_half` | In any year the group 2 levy is exactly half the largest group 2 single tax. | #n22759, #n7081 |
| `group4_levy_without_holiday` | Groups 1 and 2 get one month a year off both the single tax and the levy; group 4 sole traders pay the same fixed levy with no month off. | #n7153, #n22857, #n22751 |
| `joining_literal_reading` | Read literally, the rule for reorganisation by joining requires an agricultural share that "дорівнює 75 відсотків": 80 % fails it, though it passes every other 75 % rule. | #n11971, #n17112 |
| `joining_agrees_only_at_75` | The two wordings part ways at every share above 75 %. | same |

## Income tax and military levy (IncomeTax.lean)

| Theorem | In plain words | Anchors |
|---|---|---|
| `combined_rates` | Salary: 18 % income tax plus 5 % levy is 23 %; military pay 18 % plus 1.5 % is 19.5 %. | #n3851, #n22758, #n22761 |
| `dividend_half` | Dividends from non-payers of profit tax: half of 18 %, so 9 %. | #n14567 |
| `benefit_2026` | 2026 tax social benefit: 1664.00 UAH a month, only for pay up to 4660.00 (3328 × 1.4 = 4659.20, rounded to 4660). | #n3917, #n3953, 4695-20 #n29 |
| `cap_below_min_wage_2026` | 2026: the benefit cap (4660) is below the minimum wage (8647), so nobody paid at least the minimum wage for a month gets the benefit. | #n3953, 4695-20 #n34 |
| `net_is_77_percent` | Without the benefit, net pay is 77 % of gross, in any year, under either levy reading. | #n3851, #n22758 |
| `raise_never_lowers_net` | Without the benefit, a raise never lowers net pay. | same |
| `net_above_cap` | Above the cap net pay is 77 % of gross even for a benefit claimant. | #n3953 |
| `cliff_2026_gross` | **A raise can lower net pay.** 2026, levy on gross: 4660.00 gross takes home 3887.72; every gross from 4660.01 up to 5048.98 takes home less, from 5048.99 more. A 10 UAH raise to 4670 costs about 292 UAH a month. | #n3696, #n3917, #n3953 |
| `cliff_2026_after_benefit` | The same cliff if the levy is charged after the benefit: 4660.00 takes home 3970.92; every pay up to 5157.03 takes home less. | same, #n22754, #n3916 |
| `levy_two_readings_2026` | The text supports two levy bases for a benefit claimant: on 4000 UAH, 200.00 or 116.80. | #n22754, #n3621, #n3916 |
| `levy_clocks_agree` | The single-tax levy ends on 31 December of the third year after martial law ends, and the salary levy drops to 1.5 % on 1 January after that same year: the two clocks agree for every possible end year. | #n22753, #n22762 |

## Surprises

1. **The benefit cliff** (`cliff_2026_gross`, `cliff_2026_after_benefit`). 164.6 takes the benefit off the base, and
   169.4.1 drops it entirely one kopeck above the cap. Measured.
2. **The benefit is out of reach for a full-time minimum-wage job in 2026** (`cap_below_min_wage_2026`). The cap
   follows the subsistence minimum (3328 × 1.4 = 4660), the wage floor is 8647. Measured from two acts. Who still
   gets the benefit (part-time pay, larger benefits for parents under 169.1.2-169.1.3, whose cap multiplies by the
   number of children) is not modelled.
3. **The levy base under the benefit** (`levy_two_readings_2026`). The levy is charged on "доходи, визначені статтею
   163" (#n22754); art. 163 calls the object "загальний місячний (річний) оподатковуваний дохід" (#n3621); 169.1
   (#n3916) says the benefit reduces "суми загального місячного оподатковуваного доходу". The text allows both
   readings. Measured that both exist; which one the tax service applies is not in the text and not checked here.
4. **Joining needs exactly 75 %** (`joining_literal_reading`). Every 75 % rule of 291.4.3-291.4.7 says "дорівнює або
   перевищує"; the paragraph on приєднання (#n17112, added by 466-IX) says "дорівнює". Measured that the wordings
   differ; that it is a drafting slip is a guess.
5. **Excess income costs a sole trader more than a company** (`excess_sole_trader_pays_more`). 293.4 sets 15 % for
   sole traders; 293.5 sets "подвійному розмірі" (6 % or 10 %) for legal entities. Measured.
6. **Group 1 levy above group 1 tax** (`group1_levy_exceeds_tax_2026`). Measured for 2026.
7. **No holiday month for group 4** (`group4_levy_without_holiday`). Both holiday rules (#n7153, #n22857) name groups 1
   and 2; the fixed levy also binds group 4 sole traders (#n22751). Measured.
8. **291.8 is load-bearing** (`eResident_needs_291_8`). Measured.
9. **A levy rule cites a deleted point.** 16^1 1.7^1 (#n23718, added by 4903-IX of 09.06.2026) exempts income taxed
   "за ставками, визначеними пунктом 167.6 статті 167", but in this edition 167.6 is marked deleted since 2015
   (#n11212). Measured (both quotes are in the checker). The Rada card of 2755-17 lists another 4903-20 edition from
   01.01.2027, so 4903-IX probably inserts a new 167.6 then: a guess, since the archive does not hold the text of
   4903-IX. Not encoded in Lean (a reference fact, not a computation).
10. **Editorial note out of place.** The note after 16^1 1.15 (#n22865) says "доповнено підпунктом 1.16"; a second
    note after 1.16 (#n22843) says the same. Seen by reading; not in the checker.

Checked and found clean (no surprise): the group ceilings are all "не перевищує", so unlike the "до N" / "від N"
ladders of `Brackets.lean`, no income falls into two brackets with different outcomes, and none falls between groups
(`eligible_antitone`, `no_gap`). The holiday month reads the same for the single tax (#n7153) and the levy (#n22857).

## Assumptions

- Income and pay in kopecks; areas in ares; taxes exact, no rounding to the kopeck (the Code's rounding rules are not
  modelled).
- Group 1 and 2 rates are caps set by councils (293.2); the model uses the cap.
- Activities are coarse: every barred activity of 291.5.1-291.5.2, financial institutions, branches and tax debt are
  one flag. An e-resident's counted staff are taken to be Ukrainian citizens or residents.
- Only the basic tax social benefit (169.1.1); "округленого до найближчих 10 гривень" rounds ties up (the text does
  not say; 2026 has no tie). Contributions to the Накопичувальний фонд (also deducted in 164.6) are left out.
- The wartime 2 % regime of розділ XX підрозділ 8 п. 9 is not modelled: it ran "не пізніше ніж до 1 серпня 2023
  року" (#n20119).
- Transitions between groups during the year (293.8: switching quarters, filing deadlines) are not modelled; the
  model takes a year's income at once.
