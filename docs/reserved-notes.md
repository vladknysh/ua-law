# Reserved matters in Cabinet resolutions (Lexifina C2 and C4)

Question: does a Cabinet of Ministers resolution itself set a rule that the Constitution reserves to laws, or one that
a law handed to the Cabinet but the resolution handed on to someone else?

Constitution art. 92 reserves to laws, among others, what an offence is and the liability for it (part 1 point 22) and
"податки і збори" (part 2 point 1). A resolution may still state a fee or a fine when a law sets it, or when a law hands
it to the Cabinet ("розмір … визначається Кабінетом Міністрів України"). Lexifina's taxonomy
(docs/lexifina-taxonomy.md) files the first kind of defect under C2 (reserved-law breach) and the second under C4
(delegated legislation outside its delegation).

Sources: resolutions in build/sec (tools/secfetch.ts, most cited first, growing nightly); laws and codes in the Rada
archive build/ogd. Anchors are paragraph anchors: `490-2009-п#n80` is zakon.rada.gov.ua/laws/show/490-2009-п#n80.

```sh
node tools/reserved.ts          # build/reserved.json, unreviewed candidates, quote check of UaLaw/Cases/Reserved.lean
node tools/reserved.ts --open   # also print every open candidate with its preamble and basis
PATH=$HOME/.elan/bin:$PATH lake build UaLaw.Cases.Reserved
```

## Method

1. **Triggers.** Every paragraph of every Cabinet resolution after its "постановляє" line, except editorial notes, quoted
   amendment text and amendment instructions ("… замінити словами …"). Quoted text runs from a paragraph that opens with
   a quote mark until the quote marks balance again, so every paragraph of a multi-paragraph quoted amendment is skipped
   (823-2019-п #n228 to #n235). Acts titled "Про внесення змін" are skipped, as in tools/secrefs.ts. A trigger must set
   a rule, not mention it:
   - payment: "справляється / сплачується / вноситься / стягується плата (збір, внесок, мито)" in either word order
     ("плата стягується", 490-2009-п #n57), or a fee, charge or contribution that "становить / встановлюється /
     визначається" with a number within 60 characters, or "затвердити / установити розмір плати (збору, внеску)", or
     "Розмір плати … затверджується / встановлюється / визначається" followed by a body below the Cabinet (a ministry,
     agency, "центральний орган", administrator, operator, organiser), with no number (1026-2017-п #n34). An exemption
     ("плата не стягується") is not a trigger;
   - sanction: a fine or penalty with an amount within 120 characters, "накладається / стягується штраф",
     "тягне за собою застосування (накладення, позбавлення, анулювання …)", "За … притягаються до … відповідальності";
   - offence: "вважається (є) адміністративним правопорушенням";
   - right: a ban on leaving, entering, moving or assembling, or "обмежується право на пересування (зібрання …)".
   Wages, worked examples and benefits are dropped: the state paying is not the state charging.
2. **Basis.** References in the paragraph, in the next paragraph when it is not a new point, and in the preamble
   ("Відповідно до частини другої статті 15 Закону України …") are resolved with tools/refs.ts against the act
   models. The cited article, part or point is read from the archive. If the part says nothing, the whole article is
   read (the cinematography law sets the film register fee in part 11 of art. 15 (#n404); the resolution cites part 2). An act
   named without an article is read as a whole. When several law paragraphs qualify, the evidence is the one sharing
   most words with the resolution paragraph (a rent rate goes to the rent methodology clause 157-IX #n348, not to the
   definition of an auction deposit #n19).
3. **Verdict per candidate.**
   - `delegated`: a sentence of a cited paragraph names the Cabinet and the subject. For payments that is a payment
     word (плата, збір, внесок, мито, тариф, вартість, ціна) and a size word (розмір, ставка, тариф, методика, вартість,
     ціна), both at a word boundary: a bare "цін" matched "оцінки" and filed an environmental-assessment fee as
     delegated. "Порядок фінансування" is struck out before matching: it gives the Cabinet the budget side, not a power
     to charge anyone (2059-VIII #n286). For sanctions: fine, sanction, liability. A list head counts: "Кабінет
     Міністрів України: … 28) …".
   - `law-sets`: a cited paragraph sets the amount itself ("справляється адміністративний збір у розмірі 0,1 …",
     "тягнуть за собою накладення штрафу …").
   - `tax-code`: the Tax Code is cited (not modelled here).
   - `defers`: the paragraph itself sends the rule to a law ("у розмірах, установлених законодавством"). For a payment
     the deferral must follow the fee or its size: a law named elsewhere in the paragraph defers something else
     (1026-2017-п #n33, "експертних комісій …, які залучатимуться відповідно до статті 10 Закону"), and "мінімальної
     заробітної плати, встановленої законом" is a unit, not a deferral.
   - `open-subdelegated`: a payment paragraph hands the size to a body below the Cabinet ("у розмірі, встановленому
     МВС", "Розмір плати … затверджується уповноваженим центральним органом"). A law that lets the Cabinet size the fee
     does not cover that, so such a row is read by hand even when the law delegates or the paragraph also defers.
   - `contract`: a sanction between parties (a model contract, an auction).
   - `open-basis-silent`, `open-no-basis`: everything else. These are read by hand; the verdict and the reason go to
     tools/reserved-review.json, keyed `nreg#anchor` (`nreg#i<paragraph index>` for the few archived resolutions with no
     anchors, such as 608-2009-п). A new resolution's open candidate is printed as "unreviewed" until someone reads it.
   - A review entry may carry `evidence` ("157-20#n348"): the law paragraphs that decide the row when the tool's own pick
     is wrong. The tool fails if such an anchor is missing from the archive and lists those paragraphs first in the
     row's basis.
4. **Lean.** Kept findings and contrast cases are rows of UaLaw/Cases/Reserved.lean with two verbatim quotes each (the
   resolution paragraph and the deciding law text). tools/reserved.ts exits 1 unless every quote is found word for
   word at its anchor and the Lean `kept` list equals the review's kept set. Lean proves the kept rows are outside
   their delegation, the contrast rows inside it, and that the cited provisions exist in the act models.

## Counts (measured, run of 12 Dec 2026, after the audit 27 fixes)

| | |
|---|---|
| Resolution files in build/sec | 1,544 |
| Cabinet resolutions scanned | 1,297 |
| Amending acts skipped | 217 |
| Candidates | 182 in 89 resolutions (145 payments, 37 sanctions; offences and rights: 0) |
| `delegated` | 35 |
| `law-sets` | 15 |
| `defers` | 19 |
| `tax-code` | 4 |
| `contract` | 3 |
| open, read by hand | 106 (14 of them `open-subdelegated`) |
| kept | 3 rows, 2 findings (490-2009-п #n80; 1026-2017-п #n33 and #n34) |

The overnight fetch was still running during this pass (build/sec grew from 1,471 to 1,544 files while I worked);
every candidate it produced up to the final run is reviewed. The set grows nightly; these counts move with it.

## Precision (measured on what I read myself)

- **Open candidates: 2 findings in 106 rows** (all read against the law texts on disk), plus the weaker list
  below. Most rejections are legitimate patterns: a law the resolution never cites sets or delegates the fee (Decree
  7-93 for visas, Law 2398-VI art. 20 for civil-status extracts, Law 1871-IX art. 6 for residence, Law 1212-XIV art. 2
  for the single border fee, Law 771/97-ВР art. 23 for food operating permits), the law itself hands the size to a
  ministry (Law 2042-VIII art. 63 part 3, #n886, inspection fees), prices of state property, voluntary auctions and
  programmes, or detector errors.
- **`open-subdelegated` is the useful bucket:** 14 rows, 2 of them the kept findings and 5 the weaker
  candidates; the rest are auction terms, voluntary services and one detector error.
- **`delegated` and `law-sets` (50 rows): the lawful verdict held in every row I read.** The old run had 38
  `delegated` rows on this corpus; 18 of them were not a delegation of the fee at all and now sit elsewhere: 3 were
  quoted amendment text (823-2019-п), 14 went to open review (one of them the kept 1026-2017-п #n33, one the weaker
  1102-2008-п #n44; most were state property rent and auctions matched through "оцінки" or a Cabinet power on
  something else), 1 to `defers`. Evidence column: the tool's first pick is the deciding paragraph in 27 of 50 rows,
  35 counting the second paragraph it also lists (the aquatic bioresources rows, 3677-VI #n958). Those 15, and the 8
  where the right paragraph came second, carry a hand `evidence` anchor, so every row in these two buckets now cites the paragraph that delegates or sets the fee
  (by my reading). Before: 21 of 41.
- **Recall is not measured.** Annex tables that state fees only as numbers in cells ("Розмір плати, гривень") are not
  read; the trigger catches the paragraph that approves them ("Затвердити розмір плати …"). The audit 27 fixes added 49
  candidates on the same corpus (reversed word order, numberless sizing by a ministry, capitalised law text), 28 of
  them open; one is a kept finding (1026-2017-п #n34) and one a weaker candidate (52-2026-п #n580, found because the
  paragraph also defers the consular fee and was filed `defers`).
- **Tried and dropped:** a corpus-wide search of every act in the archive for an uncited delegation, by shared rare
  words and amounts. With loose thresholds nearly every match was spurious (a social-assistance article matched a
  passport fee); with strict ones it matched nothing, not even the Decree 7-93 visa row, because tables put the subject
  and the "Кабінет" clause in separate cells. Uncited laws are found by hand, with grep over build/ogd/texts.

## Kept findings

**490-2009-п #n80, C4.** Порядок державної акредитації закладів, що проводять підготовку, перепідготовку і підвищення
кваліфікації водіїв транспортних засобів, point 19:

> 19. За проведення державної акредитації закладу справляється плата в розмірі, встановленому МВС за погодженням з
> Мінфіном.

- The preamble cites only art. 15 of Law 3353-XII "Про дорожній рух". Art. 15 (#n214) gives the Cabinet the procedure
  of accreditation ("у порядку, визначеному Кабінетом Міністрів України") and calls accreditation "основною формою
  державного контролю"; it says nothing about a fee.
- Art. 4, the Cabinet's competence in road traffic, gives the Cabinet (#n42) "визначення розміру плати за оформлення і
  видачу таких погоджень та дозволів, надання відповідних послуг". No article of the law gives any fee power to the
  MVS (every line of the law with "плат" or "акредитац" read).
- So the size of a mandatory payment (a school cannot train drivers without accreditation, art. 15 #n212) is set by a
  body the law did not name. If accreditation is a "service" under art. 4, the Cabinet passed its own power down (C4).
  If it is state control, as art. 15 says, no law provides for the fee at all (C2). Both readings make point 19 a
  defect; the row files it as C4, the narrower claim.
- Not checked: whether an MVS order under point 19 exists and what it charges; court practice on this point.
- The same resolution charges for a duplicate certificate (#n57) and attestation certificate (#n111) "лише в розмірі
  вартості бланка". No law provides for those either; they are the cost of a blank and no body sizes them, so they
  are listed, not kept.

**1026-2017-п #n33 and #n34, C4, one reading.** Порядок передачі документації для надання висновку з оцінки впливу на
довкілля та фінансування оцінки впливу на довкілля, points 14 and 15:

> 14. За проведення громадського обговорення в процесі оцінки впливу на довкілля справляється плата, за рахунок якої
> оплачуються: експертні послуги членів експертних комісій …
>
> 15. Розмір плати за проведення громадського обговорення в процесі здійснення оцінки впливу на довкілля затверджується
> уповноваженим центральним органом за погодженням з Мінекономіки.

- The preamble cites art. 4 part 10 and art. 9 part 10 of Law 2059-VIII "Про оцінку впливу на довкілля". The financing
  clause it means is now art. 9 part 11 (#n286): "Порядок передачі документації для надання висновку з оцінки впливу
  на довкілля та порядок фінансування оцінки впливу на довкілля затверджуються Кабінетом Міністрів України." Part 10
  (#n285) is about using a conclusion for five years. A stale citation, noted, not a finding by itself.
- Art. 9 part 6 (#n282): "Висновок з оцінки впливу на довкілля надається суб’єкту господарювання безоплатно". No
  article of the law mentions a fee (grep плат|розмір|кошт over 2059-VIII).
- So a developer must pay a fee for a mandatory step whose size a ministry sets. One reading: "порядок фінансування"
  covers charging the developer, so the Cabinet holds the power and passed it down (C4). The other: no law provides
  for the fee (C2). The row files the C4 reading with `granted := .cabinet`, the one most favourable to the resolution;
  even then the size is set below the Cabinet. The weak point is that first reading: someone could argue that
  "фінансування" includes setting what the developer pays. Found by audit 27, missed by the first run because "оцінки"
  matched "цін" and filed the row as delegated.

## Weaker candidates (same pattern, not kept)

- **1290-2021-п #n31 and 52-2026-п #n580, register fees sized by the Ministry of Justice.** The Unified register of
  special notarial blanks ("розмір плати за користування ним затверджуються Мін’юстом", paid into the state budget,
  #n33) and the Inheritance Register (entries and extracts "у розмірах, встановлених Мін’юстом", redaction of
  14.11.2026). The cited law gives the Cabinet only the blanks' use and reporting (3425-XII art. 34 part 3, #n381) or
  the registration procedure (art. 56, #n599), and no act on disk mentions a fee for either register. Not kept because
  Law 1907-IX "Про публічні електронні реєстри" art. 49 part 2 (#n564) lets register services outside administrative
  services be charged under contracts with users "у випадках, формах та розмірі, визначених відповідно до вимог
  законодавства", and a ministry act is legislation in that sense. Worth a closer look: whether these registers fall
  under 1907-IX, and whether registering a will is an administrative service (then part 1, #n558 to #n563, would
  require the size in a law).
- **1102-2008-п #n44.** Towing and storage of a detained vehicle, priced by a joint MVS and Mineconomy order. The
  Code of Administrative Offences itself makes the owner pay "вартості послуги із транспортування та/або зберігання"
  (#n4311, #n4876) and gives the Cabinet the procedure (#n4312). A service price the law provides for; who may price it
  is arguable.
- **1081-2008-п #n255.** Fee for a bus-route competition, set by the organiser from its cost estimate under a 300 НМДГ
  cap. Law 2344-III provides for the fee (art. 46, #n638) and gives the Cabinet the procedure (art. 44, #n617).
- **725-2021-п #n259.** A fee for registering professional-development providers in health care, its method left to
  the Ministry of Health, no law cited. Open: whether registration is mandatory, so whether this is a fee.
- **1348-2011-п #n16.** A ministry is to set the amounts of paid services in plant protection, veterinary medicine and
  plant varieties. Law 3116-XII art. 6 (#n835) gives plant-variety fee sizes to the Cabinet; but these are budget
  institutions' paid services, partly voluntary.
- **963-2004-п (point 5, key #i21).** A ministry is to approve fees for fishing-vessel registration and monitoring
  services, no law cited (2004). Registration fees now sit in the Merchant Shipping Code itself.
- **55-2018-п #n1836.** Compatibility checks for the state document exchange system, "у розмірах, визначених
  адміністратором". A service price, but sized by a state enterprise.
- **345-2008-п #n49.** A penalty of 120 percent of the NBU rate on budget support a farm must return, written into the
  farm's own undertaking; a condition of state support, no law cited.

## Rejected patterns

| Pattern | Example | Why not a defect |
|---|---|---|
| A law the resolution never cites delegates the fee | 118-2017-п #n126 (visa fee 65 USD) | Decree 7-93 art. 3 point 6 "д": "у розмірах, що встановлюються Кабінетом Міністрів України" |
| The law sets the same amount | 265-2022-п #n200, 1069-2023-п #n82 | Law 1871-IX art. 6; Law 9/98-ВР art. 15 |
| Price of state property | 1032-2023-п #n243 (rent 1 UAH), 634-2022-п, 483-2020-п, 555-2025-п #n44 | rent, deposits and auction fees are prices a lessor or seller sets; Law 157-IX hands the rent methodology to the Cabinet (art. 17, #n348) and lets it set other leasing rules under martial law (#n529); Law 185-XVI art. 5 part 2 point 28 (#n619) for state companies' property |
| The law itself hands the size to a ministry | 523-2026-п #n452, #n704 (inspection fees) | Law 2042-VIII art. 63 part 3 (#n886): "Розмір плати … затверджується центральним органом … у порядку, встановленому Кабінетом Міністрів України" |
| Auction deposits and forfeits | 993-2020-п, 846-2026-п | terms of a voluntary auction |
| Voluntary programme | 1541-2025-п #n42 ("є добровільною та здійснюється на платній основі") | a premium, not a mandatory payment |
| Eligibility, not liability | 28-2020-п #n904 (loses state support), 495-2022-п, 856-2022-п | losing a benefit for breaking its conditions is not a sanction in art. 92 terms |
| Procedure for a fine the law sets | 1567-2006-п #n320 | how to pay or hear a fine is procedure; the fine is in the law (823-2019-п #n220 and #n231 to #n233 were quoted amendment text and are no longer candidates) |
| Treaty rule | 413-2022-п #n190 (prisoner-of-war fine) | appears to follow Geneva Convention III on disciplinary punishment (from memory: the treaty is not in the archive, not checked here) |
| Transitional rate | 70-2007-п #n94 (penalty at 120 percent of the NBU rate on disability-fund sanctions) | Law 875-XII art. 20 now charges 0.1 percent a day on a contribution that replaced those sanctions (#n661); the old text is not in the archive, so whether 120 percent was the old law's own rate is a guess, not checked |
| Detector errors | "навчальний збір" (a training camp), wage examples, a road sign, strategy narrative | not rules |

## Side observation

Law 1089-IX "Про електронні комунікації", section XIX, has two points numbered 8^3 (#n2793 by Law 4150-IX, #n2810 by
Law 4116-IX). That is Lexifina E3 (duplicate numbering), found while reading 555-2025-п; not checked against
tools/dupes.ts.

## Audit 27 (independent, adversarial)

- 490-2009-п point 19: confirmed. No act on disk gives the MVS a fee power; the C2 reading rests on Constitution art. 92
  and the law's silence (the administrative services law 5203-VI does not cover state control). The tool missed a second
  fee in the same resolution (#n57, "плата стягується", reversed word order).
- 1026-2017-п points 14 and 15 (#n33, #n34): a fee for public discussion whose size a ministry sets; the law (2059-VIII)
  makes the conclusion free (#n282) and gives the Cabinet only "порядок фінансування" (#n286). Wrongly filed as
  delegated; now a second candidate (one reading: "порядок фінансування" could be argued to cover charging the developer).
- Rejections of open candidates: 8 of 8 hold. Delegated bucket: right verdicts, but 3 of 6 cite the wrong paragraph
  (rent rows: the delegation is 157-IX #n348, #n529), and 823-2019-п #n232 sits in quoted amendment text.
- To fix in the tool: catch "плата стягується" and "Розмір плати … затверджується <ministry>"; stop treating "порядок
  фінансування" as a power to size a fee; extend the quoted-amendment filter to multi-paragraph quotes.
- Side finding: Law 1089-IX section XIX has two points 8^3 (#n2793 by 4150-IX, #n2810 by 4116-IX), a real duplicate.

Fixed in tools/reserved.ts (12 Dec 2026): both fee triggers; "порядок фінансування" and word boundaries in the
delegation test; the quoted-amendment filter across paragraphs; evidence ranking plus hand `evidence` anchors (the rent
rows now cite 157-IX #n348 and #n529); 1026-2017-п #n33 and #n34 kept in UaLaw/Cases/Reserved.lean as one reading.
Also added: the `open-subdelegated` verdict, the payment-specific `defers` test, a case-insensitive "law sets the
amount" test (the lottery law's "Плата за ліцензію … становить 28 000" was missed), and paragraph-index keys for
resolutions without anchors.
