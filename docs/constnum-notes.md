# Numbers in the Constitution and in the laws that implement them

`UaLaw/Rules/ConstNumbers.lean` lists 88 pairs: a number the Constitution of Ukraine sets (254к/96-вр, archive edition
01.01.2020, the text after the 2019 amendments) and what an implementing law says about the same thing. Each side is a
verbatim quote tied to a paragraph anchor. Anchors are paragraph anchors in the official HTML: `#n4610` is
zakon.rada.gov.ua/laws/show/254к/96-вр#n4610.

`node tools/constnum.ts` holds the pairs (`PAIRS`), checks them and writes the Lean file and `build/constnum.json`.
`node tools/constnum.ts --check` checks only, and fails if the Lean file on disk is stale. The checks:

1. Every quote (173) is found word for word in the paragraph it cites, under the article it names.
2. The numerals in each quote are parsed ("двадцяти одного року" is 21, "шістдесятиденного" 60, "не менш як двома
   третинами" 2/3, "більшістю" a majority, "по 100 тисяч" 100 000) and the value the pair declares must be among them.
   Four values the words carry without a numeral are marked as readings: "протягом року" (one year, twice),
   "наступній черговій сесії" (one session) and "наступній за нею черговій сесії" (two).
3. A law that cites the Constitution instead of stating the number must name the article, and the part where given,
   that holds the number (part counted from the heading paragraph, editorial notes skipped).
4. A law marked silent must have no paragraph (editorial notes aside) matching a pattern: "коаліц" in the Rules of
   Procedure, "двадцят" or "20 дн" in the Law on the status of an MP, "не можуть розпочатися" in the Rules.
5. Each pair is classified from its two values and the direction (a higher age is stricter, a shorter deadline is
   stricter) and the script fails if that differs from the hand label.

Six deliberate breaks were each caught (exit 1): the MP age changed to 22, one digit of a quote, a "different" pair
relabelled "same", a silence pattern that occurs in the law, a citation pointed at the wrong part, a quote placed
under the wrong article.

Lean (`PATH=$HOME/.elan/bin:$PATH lake build UaLaw.Rules.ConstNumbers`, under a second, no `sorry`, no
`native_decide`) re-proves by `decide`: every label equals `classify`; every "same" pair agrees; each stricter,
different and stale pair does not agree and differs the way its label says. `#print axioms` shows `propext` (and
`Classical.choice`, `Quot.sound` for `countersign_extra`). The module is not imported from `UaLaw.lean`, which
`tools/gen.ts` writes; adding it means adding `UaLaw.Rules.ConstNumbers` to the roots in `gen.ts`.

**Measured** below means a quote checked by the script and a verdict proved by Lean. **Inferred** is drawn from the
text but not stated by it.

## Counts

- The extractor finds 101 numerals in 78 paragraphs of розділи I to XIV (cross-references, point labels, dates of
  acts and "перш*" ordinals stripped). 62 of those paragraphs are covered by a pair. The transitional provisions
  (розділ XV) are left out: their numbers are past dates and one-off periods.
- 88 pairs: 67 same, 2 stricter in the law, 4 different, 12 silent, 3 citing a repealed point.
- Laws read (archive edition): Electoral Code 396-20 (22.10.2026), Rules of Procedure 1861-17 (11.12.2026), Cabinet
  794-18 (13.12.2025), Constitutional Court 2136-19 (20.08.2023), Judiciary 1402-19 (25.06.2026), High Council of
  Justice 1798-19 (25.06.2026), Prosecution 1697-18 (05.08.2026), Budget Code 2456-17 (01.01.2026), KPK 4651-17
  (28.11.2026), Referendum 1135-20 (31.03.2023), Impeachment 39-20 (31.03.2023), Investigative commissions 400-20
  (07.09.2023), Status of an MP 2790-12 (15.04.2026), Martial law 389-19 (11.12.2026), NBU 679-14 (04.10.2026), Media
  2849-20 (16.09.2026), Local state administrations 586-14 (08.09.2026), Local self-government 280/97-вр (27.10.2026).
  All are in force per the register (cards.csv status 5).

## Differences (each read by hand)

1. **NBU Council** (`nbuCouncilRada`, `nbuCouncilPresident`). Constitution ст. 85 п. 19 (#n5067): the Rada appoints
   "половини складу Ради Національного банку України"; ст. 106 п. 12 (#n4639): the President "призначає ... половину
   складу Ради Національного банку України". Law 679-XIV ст. 10 (#n828): "Верховна Рада України призначає чотирьох
   членів ... Президент України призначає чотирьох членів ... Голова Національного банку ... входить до складу Ради
   Національного банку за посадою". So each side appoints 4 of 9 (measured: the four; inferred: the nine is 4 + 4 +
   the Governor). Counting the Governor as the Rada's appointee (he is appointed by the Rada on the President's
   submission) gives the Rada 5 of 9. Neither count is half.
2. **Early presidential elections** (`presEarly`). Constitution ст. 103 ч. 5 (#n4610): "вибори Президента України
   проводяться в період дев’яноста днів з дня припинення повноважень". Electoral Code ст. 78 ч. 4 (#n799): "в
   останню неділю дев’яностоденного строку з дня їх призначення Верховною Радою України". Same 90 days, later start.
   The Code sets no deadline for the Rada's resolution (ст. 76 ч. 3, #n786, only says one is adopted), so the election
   can fall more than 90 days after the powers end. Inferred: any delay in calling the election moves the election
   day past the Constitution's limit by the same number of days.
3. **Final vote on a constitutional amendment** (`amendNextSession`). Constitution ст. 155 (#n4933): adopted "якщо на
   наступній черговій сесії Верховної Ради України за нього проголосувало не менш як дві третини". Rules ст. 149 ч. 8
   (#n1181): a bill preliminarily approved and "не був розглянутий на наступній черговій сесії після попереднього
   схвалення, то такий законопроект розглядається Верховною Радою на наступній за нею черговій сесії". One session in
   the Constitution, two in the Rules. The same article says the opposite two paragraphs earlier, ч. 6 (#n1179): it
   may be adopted if approved "на попередній черговій сесії".

## Stricter in the law

1. **Detention** (`detention60`). Constitution ст. 29 ч. 3 (#n4255): the detention's grounds "протягом сімдесяти двох
   годин має бути перевірена судом". KPK ст. 211 ч. 2 (#n2016): the detainee "не пізніше шістдесяти годин з моменту
   затримання повинна бути звільнена або доставлена до суду". ч. 1 (#n2015) restates the 72 hours (`detention72`,
   same). The martial-law regime (ст. 615, #n7172) keeps the ст. 211 limit; the earlier 216-hour regime is not in this
   edition.
2. **Supreme Court judges** (`supremeJudgeExperience`). Constitution ст. 127 ч. 3 (#n5192): "стаж професійної
   діяльності у сфері права щонайменше п’ять років". Law 1402-VIII ст. 38 ч. 1 (#n283 to #n286): every alternative
   asks for ten years ("стаж роботи на посаді судді не менше десяти років", #n283). The same paragraph of the
   Constitution allows it: "Законом можуть бути передбачені додаткові вимоги".

Whether a stricter number is allowed is a legal question; the module only marks it.

## Citing a point the 2016 amendments repealed (stale)

Constitution ст. 106 ч. 4 (#n5137), in the edition of Laws 742-VII (2014) and 1401-VIII (2016): acts issued under
"пунктами 5, 18, 21 цієї статті" are countersigned. Point 23 was repealed by 1401-VIII (#n4651: "{Пункт 23 частини
першої статті 106 виключено на підставі Закону № 1401-VIII від 02.06.2016}"). The Law on the Cabinet still lists four
points, in three places:

- ст. 25 ч. 3 (#n260): "пунктами 5, 18, 21, 23 частини першої статті 106 Конституції України" (`countersignCab`)
- ст. 42 (#n344): "пунктами 5, 18, 21 і 23 частини першої статті 106" (`countersignPm`)
- ст. 44 (#n369): "пунктами 5, 18, 21 і 23 частини першої статті 106" (`countersignMinister`)

The references broken by the repeal were already in `build/findings.json` (fault `pointRepealed`); this module adds
that the point list no longer matches the Constitution's own list. No other numeric pair cites a moved or repealed
place: the ten citations checked (ст. 76, 83 ч. 2, 94 ч. 2, 106 ч. 1, 111 ч. 5, 141, 154, 156 ч. 1, 158 ч. 1) all
point at the paragraph holding the number.

## Silent: the law has no number

- **Coalition** (`coalitionMonth`): ст. 83 (#n5043) "формується протягом одного місяця". The Rules of Procedure never
  use the word "коаліція". The majority itself is restated by the Law on the Cabinet ст. 8 ч. 3 (#n48,
  `coalitionMajority`, same).
- **Incompatibility of an MP** (`mpIncompatibility`, `mpIncompatibilityEnd`): ст. 78 (#n5019) "у двадцятиденний строк";
  ст. 81 п. 5 (#n5026) "протягом двадцяти днів". The Law on the status of an MP has no 20-day period; its ground for
  ending the mandate, ст. 4 п. 6 (#n51), is "порушення вимог частини першої статті 3 цього Закону", with no window.
- **Dissolution** (`dissolutionThirtyDays`): ст. 90 ч. 2 п. 3 (#n5098) "протягом тридцяти днів однієї чергової сесії
  пленарні засідання не можуть розпочатися". Nothing in the Rules.
- **Cites instead of stating** (each citation checked): the size of the Rada, Electoral Code ст. 186 ч. 2 (#n2446,
  "визначеного Конституцією України"); extraordinary sessions, Rules ст. 11 (#n100, "частини другої статті 83");
  15 days to sign a law, Rules ст. 132 (#n1021, "частиною другою статті 94"); local council and head terms, Law
  280/97-вр ст. 45 (#n730) and ст. 12 (#n107), "визначається Конституцією України"; amendments, Rules ст. 142 (#n1082,
  "статті 154 та частині першій статті 156") and ст. 149 ч. 3 (#n1176, "частини першої статті 158").

## Same (67)

Elections: voting age 18 (ст. 70 #n4394; VK ст. 7 #n46); referendum 3 million, two thirds of regions, 100 thousand per
region (ст. 72 #n4399; 1135-IX ст. 28 #n176); MP 21 years and 5 years' residence (ст. 76 #n5012; VK ст. 134 #n1560);
Rada elections the last Sunday of October of the fifth year (ст. 77 #n4412; VK ст. 136 #n1575) and early ones within 60
days of publication (#n4414; #n1577); President 35 years, 10 years' residence, two terms (ст. 103 #n4606, #n4607; VK
ст. 75 #n772, #n781) and the last Sunday of March of the fifth year (#n4610; VK ст. 78 #n796); local elections the last
Sunday of October of the fifth year (ст. 141 #n5151; VK ст. 194 #n2515).

The Rada: competent at two thirds and first session by the 30th day (ст. 82 #n5034, #n5035; Rules ст. 15 #n137);
sessions open the first Tuesday of February and September (ст. 83 #n4454; Rules ст. 10 #n95); meets within two days of
a martial-law decree (ст. 83 #n5039; 389-VIII ст. 5 #n33; Rules ст. 11 #n103) and approves it within two days (ст. 85
п. 31 #n5079; Rules ст. 189 #n1497); closed sittings, laws, incapacity of the President by majority (ст. 84 #n4459,
ст. 91 #n4535, ст. 110 #n4679; Rules ст. 4 #n54, ст. 47 #n390, ст. 170 #n1347); the media regulator half and half
(ст. 85 п. 20 #n5068, ст. 106 п. 13 #n4640; 2849-IX ст. 73 #n1197); inquiries to the President by a third (ст. 85 п. 34
#n5082; 2790-XII ст. 15 #n151; Rules ст. 225 #n1728); no-confidence by a third, by majority, once a session, not within
a year (ст. 87 #n4509, #n5088; 794-VII ст. 14 #n105, #n107, #n109; Rules ст. 231 #n1794); investigative commissions by
a third (ст. 89 #n5091; 400-IX ст. 4 #n25); veto override by two thirds (ст. 94 #n4581; Rules ст. 135 #n1042); budget
by 15 September and for 1 January to 31 December (ст. 96 #n4592, #n4591; Budget Code ст. 37 #n729, ст. 3 #n154; Rules
ст. 153 #n1214).

The President: oath within 30 days, within 5 after early elections (ст. 104 #n4614, #n4618; Rules ст. 165 #n1317); the
PM's submission by the 15th day (ст. 106 п. 9 #n4635; 794-VII ст. 8 #n47); impeachment by majority, two thirds, three
quarters (ст. 111 #n4682, #n4685, #n4686; 39-IX ст. 3 #n37, ст. 19 #n167, ст. 21 #n193); no-confidence in a head of a
state administration by two thirds (ст. 118 #n4735; 586-XIV ст. 34 #n403).

Courts: judges serve to 65 and are appointed from 30 to 65 with 5 years in law (ст. 126 #n5184, ст. 127 #n5192;
1402-VIII ст. 53 #n465, ст. 69 #n2339); the High Council of Justice 21 members, 10 from the judges, four-year terms,
not two in a row, competent at 15 (ст. 131 #n5222, #n5225, #n5229; 1798-VIII ст. 5 #n44, #n46, ст. 18 #n161); the
Prosecutor General six years, not two in a row (ст. 131^1 #n5265; 1697-VII ст. 40 #n382); the Constitutional Court 18
judges, six each, 40 years old, 15 years in law, nine years, a three-year Chair, out at 70, dismissed by two thirds,
45 MPs to petition, to ask about a referendum question, and about a treaty (ст. 148 to 151; 2136-VIII ст. 9, 11, 16,
33, 20, 21, 52, 7).

Rights: 72 hours (ст. 29 #n4255; KPK ст. 211 #n2015).

## What could not be settled

- **First session of a new Rada** (`firstSession`, kept as same). The Constitution counts 30 days from "офіційного
  оголошення результатів виборів"; the Rules (#n137) from "офіційного оголошення про обрання не менш як двох третин".
  Under the all-proportional Electoral Code every seat is filled by one announcement, so read as the same day. Under a
  system with district re-runs the two could differ.
- **Early presidential elections, start of the process.** Electoral Code ст. 78 ч. 5 (#n800) starts the process "з дня,
  наступного за днем, зазначеним у частині четвертій", and ч. 4 names the election day, not the day the election is
  called. Read literally, the process would start after the vote. Not modelled.
- **Numbers no law restates** (checked by search, no pair): ст. 20 (state symbols by two thirds: the anthem and
  symbols laws do not restate it); ст. 76 ч. 5 and ст. 103 ч. 1 (five-year terms: the Electoral Code uses only "п’ятого
  року повноважень"); ст. 90 ч. 2 п. 1, п. 2, ч. 4, ч. 5 (one month, 60 days, one year, six months for dissolution);
  ст. 94 ч. 5 (a law in force after ten days); the ten days to sign an overridden law (ст. 94 ч. 4, #n4581: the Rules' veto
  chapter, ст. 132 to 135, has no such term; not encoded as a silence check because "10-денний" appears there for
  committees); ст. 114 and ст. 83 ч. 10 (a faction with a majority); ст. 135, 136 (Crimea). The third of the
  Constitutional Court each body appoints (ст. 85 п. 26, ст. 106 п. 22) is covered through ст. 148 "по шість"
  (`ccSix`) rather than as a share.
- **Ombudsman.** The Constitution sets no number for the Ombudsman (ст. 101, ст. 85 п. 17). The age 40 and the
  five-year term are in Law 776/97-вр only (ст. 5 #n34, #n38), so there is nothing to compare.
- **Other stray references noticed, not in scope.** Rules ст. 163 (#n1312) cites the Law "Про вибори Президента
  України", repealed by the Electoral Code.
