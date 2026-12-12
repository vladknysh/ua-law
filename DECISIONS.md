# Decisions

## Source: the Rada's official text, not Lexifina's corpus (2026-12-11; TXT superseded by the archive below)
- Chosen: `data.rada.gov.ua/laws/show/<id>.txt`, the current edition.
- Lost: Lexifina's `ukraine-law` repo. It is split per article and versioned, but it drops some editorial notes:
  KPK art. 219 shows parts 1 and 3 with no trace that part 2 was repealed by Law 3509-IX. Without the note we
  can't tell "repealed" from "never existed", and we can't name the law that broke a reference.
- Lost: zakon.rada.gov.ua HTML (keeps superscripts). It sits behind an AWS WAF "Human Verification" page.

## Flattened superscripts are decoded, not guessed per number (2026-12-11)
- The TXT writes 297¹ as "2971". Headings are decoded together: the readings of each number that make the
  sequence strictly increasing with the smallest jumps (Viterbi over at most 3 readings per heading).
- References are resolved by trying the plain number first, then the other readings that exist.
  Risk: a real typo like "статті 31" for a missing art. 31 could resolve to 3¹. Accepted; counted as `decoded`.
- A third level ("Стаття 9610-1", 96¹⁰⁻¹, two articles in all) is stored as s = 10 * 100 + 1.

## Structure in Lean, checking in TS too (2026-12-11)
- `gen.ts` classifies each reference with a TS mirror of `UaLaw.check`; Lean proves the same verdicts with
  `decide +kernel` in chunks of 300. A disagreement fails the build, so the TS can't silently drift.
- Lost: emitting references only and letting Lean sort them (needs `native_decide` or tactic code to split lists).

## Only references that name their act (2026-12-11)
- "статті 40 цього Кодексу", "частиною другою цієї статті", "статті 5 Кримінального кодексу України" are checked.
  A bare "статті 40" (1,074 in the codes) is counted as unscoped and skipped: it may point at a law named earlier.

## TypeScript for tools, run by Node's type stripping (2026-12-11)
- Lexifina uses Python. Vlad's stack is TS; Node 26 runs `.ts` directly, so no build step.

## The Tax Code gets its own model (2026-12-11)
- Податковий кодекс numbers provisions "14.1.54" (пункт, підпункт). UaLaw/Tax models paths; a reference
  also names its parents ("підпункт 14.1.212 пункту 14.1 статті 14"), so the chain itself is checked.

## Scope: the whole register of acts in force (2026-12-11)
- Chosen: every law in force in the Rada's register of primary acts (2,477 with the codes), because that is what
  the other countries' projects count (Germany 6,153 federal statutes, Sweden 11,437 acts, Japan 9,582 laws).
- Lost: "ordinary laws only" (perv=1). It left out ratifications and some budget laws, which still cite other acts.
- A law without "Стаття" headings splits at "1.", "2.", … in sequence: such laws call those paragraphs articles.
- A reference in a text last edited before its target act was adopted is skipped (it meant the predecessor act).
  Adoption date alone was tried and lost a verified finding (TsPK 2004 cites KPK 2012 via later amendments).
- Two more "which act is meant" rules, from audit 4: a bracketed register number after the act's name ("( 2542-14 )")
  wins over the name, and a text last edited before its target was restated as a whole ("{Кодекс в редакції Закону
  … від 08.02.2006}") cites the old numbering and is skipped.
- Secondary legislation (Cabinet resolutions) is out: not in this register. Japan and the Netherlands include theirs.

## Bare references stay unchecked (2026-12-11, measured)
- Tried: treat "статтею 12" with no act named as a self-reference in codes. It added 45 faults, and the
  first ones checked were wrong: in the KPK such lists name Criminal Code articles, with the code's name far
  along the sentence. Reverted. Bare references stay counted as `unscoped` (1,074 in the codes).
- Retried 11 Dec with a narrower rule: in codes only, a bare reference is the code's own when its paragraph names
  no act at all (no "кодекс", "закон", quoted title, …). +878 references, 0 new faults after two parser fixes.
  In laws the same rule gave 834 false faults (amendment lists name the act paragraphs earlier), so laws stay out.
- Later the same day: a bare reference takes the act named at the end of its own list (checking only list material,
  whole brackets allowed, between them), and "names no act" matches whole act words. Codes: 712 → 114 unscoped.

## Source: the bulk HTML archive, not the TXT (2026-12-11)
- Chosen: data.rada.gov.ua/ogd/zak/perv/text/texts.zip (one 47 MB download, 3,068 current texts).
  Its HTML keeps superscripts as CSS-classed spans and every paragraph has an anchor (#n7213).
- Lost: the per-act TXT (flattened "2971" for 297¹ forced a decoding heuristic) and the frozen
  KUpAP edition 80731-10 (2017), which produced three false findings.

## Precision is audited, not assumed (2026-12-11)
- Every parser fix so far came from an independent agent refuting a sample against the official HTML.
  Round 1 on laws: 21/30 references real, 0/10 numbering real; 7 parser patterns fixed.

## The register's link graph is not used as a dead-reference detector (12 Dec 2026)
- Chosen: article-level checks on fetched texts (tools/secrefs.ts) for secondary legislation.
- Rejected: counting links.csv "refers to" edges from acts in force to acts no longer in force (21,271 after filters).
  Audit 11 read a random 40 against the texts: 5 real (13%). Inventories, spent acts, appointments, court decisions
  and stale edges dominate. Filters fitted on that sample might reach about 50%, untested.

## Penalty units are never converted (12 Dec 2026)
- Chosen (tools/penalties2.ts, Customs and Tax Code): compare fines only within one unit and, for percentages, one base
  (value of goods, the tax, the invoice's VAT, …); floors and caps of a percentage count as amounts in their own unit.
- Rejected: converting hryvnias, МЗП, ПМ and НМДГ into one scale. МЗП and ПМ are "встановленого законом на 1 січня"
  each year, and a percentage depends on the case, so any conversion picks a year and a case. Ladders with no unit in
  common are listed as not compared instead.

## Deadlines: the quote lives in the Lean row, and the checker parses it (12 Dec 2026)
- Chosen (UaLaw/Rules/Deadlines.lean, tools/rules-deadlines.ts): each number is one Lean row with its article, anchor
  and quote; the checker reads the rows from the .lean file and requires the quote to state exactly one limit
  (`limitsOf` from tools/terms.ts) equal to the row's. A number can't change in Lean or in the text alone.
- Lost: the WorkTime shape (quotes in a TS list, numbers in Lean, linked only by a reader). With 84 numbers that
  differ by code, a quote list beside the Lean would let a 20 sit next to a quote that says 30.

## Budget shares: remainders are a row kind, gaps are listed (12 Dec 2026)
- Chosen (UaLaw/Rules/BudgetShares.lean, tools/rules-budgetshares.ts): shares in basis points, one row per stated share
  with its quote, as in Deadlines. A share the Code gives only as "the tax, except what ст. 64 takes" is a `.rest` row
  whose quote must state no number; a source that falls short of 100% is listed in `gaps` with the exact amount, and
  one theorem proves every other source is exactly 100%. Temporary rules of розділ VI are functions on the base rows.
- Lost: restating the 2026 numbers as a second table (they could drift from the base), and treating ст. 29 ч. 1
  ("the state gets the rest") as closing every gap (it would make every sum 100% by construction and hide the
  places where the Code names no share or no fund).

## Ages: one table, bands as two-age rows, ages parsed from the quote (12 Dec 2026)
- Chosen (UaLaw/Rules/Ages.lean, tools/rules-ages.ts): the Deadlines shape, with a row either one age (`r`) or a band
  "від N до M" (`r2`). The checker's `agesOf` reads every age in the quote (digits or words, "двадцяти одного року",
  "шістнадцятирічного віку") and requires exactly the row's list, so a band can't be entered as one end.
- Lost: one row per band end, each quoting the same "від N до M" text. Each quote would then state two ages and the
  "exactly one" rule would have to be relaxed for half the rows.
- Ages repeated from ConstNumbers (vote, MP, President) and Deferral (mobilisation) are kept: the interactions compare
  them with ЦК and КЗпП, and one table is easier to read than three modules.

## Text gaps: detectors tuned for precision, every Lean quote checked against the text (12 Dec 2026)
- Chosen (tools/textgaps.ts, UaLaw/Cases/TextGaps.lean): narrow detectors for D2, B3, E4, E5, each measured on a
  random 20 read by hand (docs/textgaps-notes.md); D2 and doubled words, small enough to read whole, carry verdicts in
  tools/textgaps-review.json and the run fails on an unreviewed one. The Lean cases are `⟨rada, anchor, quote⟩`
  values; the tool fails if a quote is not in its paragraph or a dated row's date differs from its quote's.
- Rejected: straight-quote parity for E5 (Ukrainian nested quotes close with one mark, so 1,767 false flags) and
  "ends in a lowercase letter" for truncated text (184 flags, all headings, table cells and list items).
- Rejected: a broad "до <date>" scan for B3. Most such dates pick past events a rule still governs ("накладних,
  складених до 1 липня 2015 року"); a participle or past-tense verb just before the date now drops the hit.

## Reserved matters: a trigger list and a hand-review file, not a corpus-wide delegation search (12 Dec 2026)
- Chosen (tools/reserved.ts): find resolution paragraphs that set a fee or a sanction, read only the provisions the
  paragraph and the preamble cite (whole article when the cited part is silent), and send the rest to a hand verdict in
  tools/reserved-review.json. Kept findings become quote-checked rows in UaLaw/Cases/Reserved.lean.
- Lost: searching every act in the archive for an uncited delegation by shared rare words and amounts. Loose thresholds
  matched nearly everything wrongly; strict ones missed the plainest case (Decree 7-93 delegates visa fees in a table
  whose subject and "Кабінет" clause sit in separate cells). Measured on the 58 open candidates of 12 Dec.

## Repeal before replacement (E1): a negative result, kept as a check (12 Dec 2026)
- Chosen (tools/repealgap.ts, UaLaw/Cases/RepealGap.lean): compare each repeal's effective date only with its own
  repealer's start date and with the replacement's commencement in the same act; every hit read by hand. 0 of 20 real:
  each is bridged by a transitional rule or delays something that replaces nothing. The strongest cases are proved closed.
- Lost: same-title successors in the register (6 of 6 false: the cards miss intermediate laws), and comparing a code
  article "виключено" by one law with one added by another (needs the amending laws' texts, which are not on disk).

## Double sanctions: pairs, not a detector (12 Dec 2026)
- Chosen (UaLaw/Rules/DoubleSanction.lean, tools/rules-double.ts): eight hand-picked pairs of administrative and
  financial fines for one act, each amount quoted; Lean computes who can be fined twice and the combined maximum. A pair
  is a candidate only when no text links the two fines ("незалежно від", "не звільняє").
- Lost: an automatic pairing of every КУпАП article with Tax Code articles by word overlap (the Thresholds experience:
  too many false pairs to read), and treating Constitution art. 61 as barring any double fine (it bars two liabilities
  "одного виду" only, and ПК 111.1 lists administrative and financial as different kinds).
