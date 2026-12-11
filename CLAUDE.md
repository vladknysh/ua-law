# ua-law

Ukrainian law in Lean 4, after Lexifina's "US federal law in Lean" (x.com/lexifinadotcom/status/2129733723381706938).
The official text of each act becomes Lean values; Lean's kernel proves which cross-references resolve and which are broken.

## Layout

- `tools/` TypeScript run directly by Node (type stripping, no build step).
  - `acts.ts` the acts we check (Rada register number, how each act names itself and is named by others).
  - `rada.ts` fetches `data.rada.gov.ua/laws/show/<id>.txt` (cached in `build/rada/`, 6 s between requests, User-Agent `OpenData`) and splits it into articles.
  - `flat.ts` decodes numbers whose superscript the TXT lost ("Стаття 2971" is 297¹).
  - `corpus.ts` parses one article into parts (частини) and points (пункти).
  - `refs.ts` finds references ("пунктом 1 частини першої статті 40 цього Кодексу").
  - `gen.ts` writes `UaLaw/Acts/*.lean`, `UaLaw/Refs/*.lean`, `UaLaw.lean` and `build/findings.json`.
- `UaLaw/Core.lean` the model and the `check` function. `gen.ts` mirrors `check` in TS; Lean re-checks every verdict.
- `vendor/ukraine-law` Lexifina's corpus (gitignored), used only for comparison.

## Commands

```sh
node tools/gen.ts                    # regenerate Lean + findings (fetches missing acts)
PATH=$HOME/.elan/bin:$PATH lake build # prove everything (about 1 min)
pnpm typecheck
```

## Rules

- The official Rada text is the source of truth. Lexifina's corpus drops some editorial notes (e.g. the repeal of part 2 of KPK art. 219).
- Every finding is checked by hand against the official text before it goes in a report.
- Generated Lean is committed so the proofs can be checked without Node.
- No paid AI API calls without asking Vlad first.
