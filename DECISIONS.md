# Decisions

## Source: the Rada's official TXT, not Lexifina's corpus (2026-12-11)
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
  A bare "статті 40" (485 of them) is counted as unscoped and skipped: it may point at a law named earlier.

## TypeScript for tools, run by Node's type stripping (2026-12-11)
- Lexifina uses Python. Vlad's stack is TS; Node 26 runs `.ts` directly, so no build step.

## Not yet: the Tax Code (2026-12-11)
- Податковий кодекс numbers provisions "14.1.54" (пункт, підпункт) instead of parts and points. It needs its own model.
