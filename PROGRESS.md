# Progress (12-hour run, 2026-12-11 09:18 UTC to 21:18 UTC)

Vlad asked: "check X for how people do government rules rewritten in Lean, then start doing the same for the
Ukrainian government, run for 12 hours". An hourly scheduled task continues this file's plan until 21:18 UTC.
Each run: pick the first open item, do it, commit, tick it here with one line of result.

## Done
- [x] Lean core + structure of 23 codes and the Constitution from the official TXT (8,095 articles).
- [x] 9,173 references checked, Lean proves each verdict (80 theorems, `lake build` about 1 min).
- [x] First fault list: 27 broken references, 3 numbering faults (build/findings.json).

## Open, in order
1. [ ] Verify each finding by hand against the official text; drop parser artefacts; write `findings/verified.md`.
   Get an independent agent to try to refute each verified one.
2. [ ] Provenance for structural repeals with no per-article note (TsK art. 1100: "§ 4 глави 74 виключено").
3. [ ] Report page (insights deck format, see ~/.claude/CLAUDE.md "Insights reports"), published as an artifact.
4. [ ] Laws in force (about 6,600): bulk list from the portal (a background agent is looking), then a tmux
   fetcher at 6 s/request in session `ua-law`, window `fetch`. Add "цього Закону" self-references.
5. [ ] Tax Code model (пункт 14.1.54 numbering).
6. [ ] Rules layer slice, hand-encoded (no paid API): numeric terms in KZpP vs the Law "Про відпустки",
   prove agreement or a contradiction in Lean.
7. [ ] Bill lint demo: a draft from the Rada's bill register applied to a code, references re-checked.
