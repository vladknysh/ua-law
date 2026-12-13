# ua-law: Ukrainian law in Lean 4

Every law in force in Ukraine (2,477 acts from the Rada's register: the Constitution, all 23 codes, every law and ratification) parsed into Lean 4 values. Lean's kernel checks every cross-reference the parser can attribute to an act (38,045 of them) and proves which ones point at an article, part or point that was repealed or never existed.

Inspired by Lexifina's "US federal law in Lean" and the projects for other countries that followed it.

## What it finds

- **Broken references**: 28 in the codes, 155 in other laws, 59 flagged in 4,169 Cabinet resolutions fetched so far (each judged by an independent audit), each stated as a Lean theorem (`UaLaw/Refs`, resolutions in `UaLaw/Sec`); the code findings checked one by one by hand and by an independent adversarial audit, the rest by sampled audits (29 so far, results summarised in each `docs/*-notes.md`).
- **Drafting errors as named theorems**: `UaLaw/Cases/Night.lean`, `TextGaps.lean`, `Reserved.lean`, `RepealGap.lean` (a fine for breaking a rule that no longer exists, a criminal offence resting on a repealed definition, a cited article that was never enacted).
- **Executable rules** with proofs about them (`UaLaw/Rules`): annual leave, sick pay, maternity, pensions, single tax and income tax, mobilisation deferrals, working time, election seat allocation, penalty ladders in four codes, the line between administrative and criminal liability, the Constitution's numbers, procedural deadlines, the Budget Code's split of each tax between state and local budgets, legal ages across twelve acts, one act fined under two laws.
- **Lexifina's error taxonomy, measured for Ukraine**: dead sanctions, references to provisions never enacted, Cabinet resolutions with a wrong or missing enabling power, spent provisions and past end dates still in the text, amounts left in karbovanets, garbled text, duplicate numbering, and two measured zeros (laws in force before adoption; repeal before replacement). Each category has its tool in `tools/` and its notes in `docs/`.
- **Secondary legislation**: Cabinet resolutions, fetched politely from the open data portal (`tools/secfetch.ts`), checked for references to repealed articles and for fees or sanctions they set without a law (`tools/secrefs.ts`, `tools/reserved.ts`). Every number is tied to a verbatim quote that a checker in `tools/rules-*.ts` finds in the current official text.

The full write-up is in `report/index.html`.

## Run it

Needs Node 26 (runs `.ts` directly), pnpm and Lean 4 via elan.

```sh
pnpm install
node tools/refresh.ts --download        # pull the Rada's open-data archive into build/, regenerate everything
lake build                              # the kernel checks every verdict (about 10,000 jobs)
node tools/art.ts 4651-17 428           # print one article as parsed
```

`CLAUDE.md` lists every tool and what it writes. `DECISIONS.md` records the design choices and the approaches that were rejected.

## Source and terms

Texts come from the Verkhovna Rada's open data portal (`data.rada.gov.ua`), fetched with the User-Agent `OpenData` and at least 6 s between requests, as its terms ask. Official texts of laws are not objects of copyright in Ukraine (Law 2811-IX "Про авторське право і суміжні права", art. 8 part 1 point 3). The downloaded archive is not committed; `build/` is regenerated locally.

Code: MIT (see `LICENSE`). Nothing here is legal advice: a broken reference is a finding about the text, not about how a court applies it.
