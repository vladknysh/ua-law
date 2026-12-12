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
   amendment text and amendment instructions ("… замінити словами …"). Acts titled "Про внесення змін" are skipped, as
   in tools/secrefs.ts. A trigger must set a rule, not mention it:
   - payment: "справляється / сплачується / вноситься / стягується плата (збір, внесок, мито)", or a fee, charge or
     contribution that "становить / встановлюється / визначається" with a number within 60 characters, or
     "затвердити / установити розмір плати (збору, внеску)";
   - sanction: a fine or penalty with an amount within 120 characters, "накладається / стягується штраф",
     "тягне за собою застосування (накладення, позбавлення, анулювання …)", "За … притягаються до … відповідальності";
   - offence: "вважається (є) адміністративним правопорушенням";
   - right: a ban on leaving, entering, moving or assembling, or "обмежується право на пересування (зібрання …)".
   Wages, worked examples and benefits are dropped: the state paying is not the state charging.
2. **Basis.** References in the paragraph, in the next paragraph when it is not a new point, and in the preamble
   ("Відповідно до частини другої статті 15 Закону України …") are resolved with tools/refs.ts against the act
   models. The cited article, part or point is read from the archive. If the part says nothing, the whole article is
   read (the cinematography law sets the film register fee in part 11 of art. 15 (#n404); the resolution cites part 2). An act
   named without an article is read as a whole.
3. **Verdict per candidate.**
   - `delegated`: a cited paragraph names the Cabinet and the subject (for payments: size, fee, tariff, price; for
     sanctions: fine, sanction, liability). A list head counts: "Кабінет Міністрів України: … 28) …".
   - `law-sets`: a cited paragraph sets the amount itself ("справляється адміністративний збір у розмірі 0,1 …",
     "тягнуть за собою накладення штрафу …").
   - `tax-code`: the Tax Code is cited (not modelled here).
   - `defers`: the paragraph itself sends the rule to a law ("у розмірах, установлених законодавством").
   - `contract`: a sanction between parties (a model contract, an auction).
   - `open-basis-silent`, `open-no-basis`: everything else. These are read by hand; the verdict and the reason go to
     tools/reserved-review.json, keyed `nreg#anchor`. A new resolution's open candidate is printed as "unreviewed"
     until someone reads it.
4. **Lean.** Kept findings and contrast cases are rows of UaLaw/Cases/Reserved.lean with two verbatim quotes each (the
   resolution paragraph and the deciding law text). tools/reserved.ts exits 1 unless every quote is found word for
   word at its anchor and the Lean `kept` list equals the review's kept set. Lean proves the kept rows are outside
   their delegation, the contrast rows inside it, and that the cited provisions exist in the act models.

## Counts (measured, run of 12 Dec 2026)

| | |
|---|---|
| Resolution files in build/sec | 1,366 |
| Cabinet resolutions scanned | 1,146 |
| Amending acts skipped | 188 |
| Candidates | 129 in 71 resolutions (92 payments, 37 sanctions; offences and rights: 0) |
| `delegated` | 35 |
| `law-sets` | 9 |
| `defers` | 20 |
| `tax-code` | 4 |
| `contract` | 3 |
| open, read by hand | 58 |
| kept | 1 |

The set grows nightly; these counts move with it.

## Precision (measured on what I read myself)

- **Open candidates: 1 of 58 is a defect** (all 58 read against the law texts on disk). Most are legitimate: a law the
  resolution never cites sets or delegates the fee (the visa fee is delegated by Decree 7-93 art. 3, the
  civil-status extract fee by Law 2398-VI art. 20 part 2, the residence fee is set by Law 1871-IX art. 6, passport
  fees abroad by Law 5492-VI art. 20). Others are prices of state property, voluntary programmes, or detector errors.
- **`delegated` and `law-sets`: the lawful verdict held in all 41 I read** (the run then had 41 in these two buckets;
  three were not fees at all: budget allocation, grants, guarantees). The quoted evidence was apt in 21, weak in 8
  (a definition of a deposit standing in for the rent method), and the wrong paragraph in 12, mostly where a point
  lookup fell back to a long list of Cabinet powers. So these buckets are safe to skip but their evidence column is
  not a citation.
- **Recall is not measured.** Annex tables that state fees only as numbers in cells ("Розмір плати, гривень") are not
  read; the trigger catches the paragraph that approves them ("Затвердити розмір плати …").
- **Tried and dropped:** a corpus-wide search of every act in the archive for an uncited delegation, by shared rare
  words and amounts. With loose thresholds nearly every match was spurious (a social-assistance article matched a
  passport fee); with strict ones it matched nothing, not even the Decree 7-93 visa row, because tables put the subject
  and the "Кабінет" clause in separate cells. Uncited laws are found by hand, with grep over build/ogd/texts.

## Kept finding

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

## Weaker candidates (same pattern, not kept)

- **725-2021-п #n259.** A fee for registering professional-development providers in health care, its method left to
  the Ministry of Health, no law cited. Open: whether registration is mandatory, so whether this is a fee.
- **1348-2011-п #n16.** A ministry is to set the amounts of paid services in plant protection, veterinary medicine and
  plant varieties. Law 3116-XII art. 6 (#n835) gives plant-variety fee sizes to the Cabinet; but these are budget
  institutions' paid services, partly voluntary.
- **963-2004-п (point 5, no anchor).** A ministry is to approve fees for fishing-vessel registration and monitoring
  services, no law cited (2004). Registration fees now sit in the Merchant Shipping Code itself.
- **55-2018-п #n1836.** Compatibility checks for the state document exchange system, "у розмірах, визначених
  адміністратором". A service price, but sized by a state enterprise.

## Rejected patterns

| Pattern | Example | Why not a defect |
|---|---|---|
| A law the resolution never cites delegates the fee | 118-2017-п #n126 (visa fee 65 USD) | Decree 7-93 art. 3 point 6 "д": "у розмірах, що встановлюються Кабінетом Міністрів України" |
| The law sets the same amount | 265-2022-п #n200, 1069-2023-п #n82 | Law 1871-IX art. 6; Law 9/98-ВР art. 15 |
| Price of state property | 1032-2023-п #n243 (rent 1 UAH), 634-2022-п, 483-2020-п, 555-2025-п #n44 | rent, deposits and auction fees are prices a lessor or seller sets; Law 157-IX art. 17 hands the rent method to the Cabinet |
| Auction deposits and forfeits | 993-2020-п, 846-2026-п | terms of a voluntary auction |
| Voluntary programme | 1541-2025-п #n42 ("є добровільною та здійснюється на платній основі") | a premium, not a mandatory payment |
| Eligibility, not liability | 28-2020-п #n904 (loses state support), 495-2022-п, 856-2022-п | losing a benefit for breaking its conditions is not a sanction in art. 92 terms |
| Procedure for a fine the law sets | 1567-2006-п #n320, 823-2019-п #n220 | how to pay or hear a fine is procedure; the fine is in the law |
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
