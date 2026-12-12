# ua-law

Ukrainian law in Lean 4, after Lexifina's "US federal law in Lean" (x.com/lexifinadotcom/status/2129733723381706938).
The official text of each act becomes Lean values; Lean's kernel proves which cross-references resolve and which are broken.

## Layout

- `tools/` TypeScript run directly by Node (type stripping, no build step).
  - `acts.ts` the acts we check (Rada register number, how each act names itself and is named by others).
  - `html.ts` reads the Rada's bulk archive (build/ogd: cards.csv, texts.csv, texts/ from texts.zip): HTML with exact superscripts ("297^1") and paragraph anchors.
  - `rada.ts` splits an act into articles; falls back to `data.rada.gov.ua/laws/show/<id>.txt` (cached in `build/rada/`, 6 s between requests, User-Agent `OpenData`).
  - `flat.ts` decodes numbers whose superscript the TXT lost ("Стаття 2971" is 297¹).
  - `corpus.ts` parses one article into parts (частини) and points (пункти).
  - `refs.ts` finds references ("пунктом 1 частини першої статті 40 цього Кодексу").
  - `gen.ts` writes `UaLaw/Acts/*.lean`, `UaLaw/Refs/*.lean`, `UaLaw.lean` and `build/findings.json`.
- `UaLaw/Core.lean` the model and the `check` function. `gen.ts` mirrors `check` in TS; Lean re-checks every verdict.
- `vendor/ukraine-law` Lexifina's corpus (gitignored), used only for comparison.

## Commands

```sh
node tools/refresh.ts --download     # re-pull the Rada archive, regenerate everything, diff the findings
node tools/gen.ts                    # regenerate Lean + findings for codes and laws (from build/ogd)
node tools/tax.ts                    # Tax Code model (decimal paths, розділ XX)
node tools/rules.ts                  # leave rules: verbatim quotes + UaLaw/Rules/Leave.lean
node tools/cites.ts 4651-17 219 2    # who cites a provision (before repealing it)
node tools/blame.ts                  # which repealing acts left references dangling
node tools/art.ts 4651-17 428        # one article as parsed, next to its paragraphs
node tools/taxrefs.ts                 # references from all acts into the Tax Code (after tax.ts)
node tools/deadlaws.ts                # references by title to laws no longer in force
node tools/links.ts                   # the Rada's own deep links whose anchor is gone
node tools/rules-benefits.ts          # quote check for SickPay, Maternity, Probation (UaLaw/Rules)
node tools/terms.ts                   # procedural deadlines that differ across TsPK/HPK/KAS (notes: docs/terms-notes.md)
node tools/rules-tax.ts               # quote check for UaLaw/Rules/SingleTax, IncomeTax (Tax Code; notes: docs/tax-rules-notes.md)
node tools/rules-pension.ts           # quote check for UaLaw/Rules/Pension (Law 1058-IV art. 26; notes: docs/pension-rules-notes.md)
node tools/rules-criminal.ts          # quote check for UaLaw/Rules/Criminal (KK arts. 12, 49)
node tools/lexdiff.ts                  # Lexifina corpus vs the Rada archive: missing notes and text lines
node tools/secfetch.ts [limit]         # overnight: Cabinet resolutions in force, most cited first, to build/sec (6 s apart)
node tools/secrefs.ts                 # their references into codes and laws: UaLaw/Sec/*.lean, build/secrefs.json
node tools/alignment.ts               # for resolutions citing repealed provisions: the repealing law's deadline for the Cabinet to align its acts
node tools/para.ts 1264-12 n555 2     # print paragraphs of an archived act by anchor
node tools/borrowed.ts                # definitions borrowed from another act ("у значенні, наведеному в Законі …"): does that act have the term?
node tools/chapters.ts                # references to chapters and sections ("главою 39 цього Кодексу"): UaLaw/Chapters.lean
node tools/penalties.ts [--check]     # KUpAP and KK: graver forms never punished more lightly (UaLaw/Rules/Penalties.lean; notes: docs/penalties-notes.md)
node tools/rules-deferral.ts          # quote check for UaLaw/Rules/Deferral (mobilisation deferrals; notes: docs/deferral-rules-notes.md)
node tools/rules-worktime.ts          # quote check for UaLaw/Rules/WorkTime (Labour Code vs the martial-law regime; notes: docs/worktime-rules-notes.md)
node tools/rules-election.ts          # quote check for UaLaw/Rules/Election (Electoral Code seat allocation; notes: docs/election-rules-notes.md)
node tools/constnum.ts [--check]      # numbers the Constitution sets vs the laws that implement them (UaLaw/Rules/ConstNumbers.lean; notes: docs/constnum-notes.md)
node tools/rules-thresholds.ts        # administrative vs criminal liability by value: gaps and overlaps (UaLaw/Rules/Thresholds.lean; notes: docs/thresholds-notes.md)
node tools/penalties2.ts [--check]    # same ladder check for the Customs and Tax Codes (UaLaw/Rules/Penalties2.lean; notes: docs/penalties2-notes.md)
node tools/rules-deadlines.ts         # quote check for UaLaw/Rules/Deadlines (appeal, cassation, review terms in TsPK/HPK/KAS/KPK/KUpAP; notes: docs/deadlines-notes.md)
node tools/rules-budgetshares.ts      # quote check for UaLaw/Rules/BudgetShares (Budget Code: each tax's split between state and local budgets; notes: docs/budgetshares-notes.md)
node tools/rules-ages.ts              # quote check for UaLaw/Rules/Ages (capacity and duty ages across ЦК, СК, КК, КУпАП, КЗпП, military, elections, road; notes: docs/ages-notes.md)
node tools/rules-double.ts             # quote check for UaLaw/Rules/DoubleSanction (one act fined by КУпАП or МК and by ПК, 265/95-вр or 3817-IX; notes: docs/double-notes.md)
node tools/failed.ts                  # amendments the Rada passed that the editors could not apply ("внести неможливо")
node tools/sameday.ts                 # provisions changed by two laws passed the same day (flags, unreviewed)
node tools/periods.ts                 # date ladders ("з … по …") with gaps or overlaps
node tools/textgaps.ts                # replaced currency (D2), past end dates (B3), spent tasks (E4), garbled text (E5); checks UaLaw/Cases/TextGaps.lean quotes (notes: docs/textgaps-notes.md)
node tools/reserved.ts [--open]       # Cabinet resolutions that set fees or sanctions art. 92 reserves to laws: build/reserved.json, quote check for UaLaw/Cases/Reserved (hand verdicts: tools/reserved-review.json; notes: docs/reserved-notes.md)
node tools/repealgap.ts               # repeal before replacement (E1): repeals timed before the repealing act starts, register cards; checks UaLaw/Cases/RepealGap.lean quotes (notes: docs/repealgap-notes.md)
PATH=$HOME/.elan/bin:$PATH lake build # prove everything (about 1 min)
pnpm typecheck
```

## Rules

- The official Rada text is the source of truth. Lexifina's corpus drops some editorial notes (e.g. the repeal of part 2 of KPK art. 219).
- Every finding is checked by hand against the official text before it goes in a report.
- Generated Lean is committed so the proofs can be checked without Node.
- No paid AI API calls without asking Vlad first.
- Commit before trying an experiment. Restoring a file from git (`git checkout <file>`) drops uncommitted fixes
  too: that silently undid the audit round-2 fixes once, and round 3 found the same bugs again.
- The repo is public (github.com/vladknysh/ua-law). `drafts/` (unsent letters, the X thread, the report's "your call"
  box) and `vendor/` (third-party corpora, Lexifina's taxonomy) are gitignored and must stay out of every commit.
  `report/index.html` holds `<!-- yourcall -->` where the private box is inserted only for the private copy.
