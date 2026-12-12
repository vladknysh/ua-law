# Progress (12-hour run, 2026-12-11 09:18 UTC to 21:18 UTC)

Vlad asked: "check X for how people do government rules rewritten in Lean, then start doing the same for the
Ukrainian government, run for 12 hours". An hourly scheduled task continues this file's plan until 21:18 UTC.
Each run: pick the first open item, do it, commit, tick it here with one line of result.

## Done
- [x] Lean core + structure of 23 codes and the Constitution from the official TXT (8,095 articles).
- [x] 9,173 references checked, Lean proves each verdict (80 theorems, `lake build` about 1 min).
- [x] First fault list: 27 broken references, 3 numbering faults (build/findings.json).

- [x] Codes' findings verified by hand and by an independent refutation agent: 24 of 28 held; the 4 that fell
  were a stale KUpAP source (80731-10 is frozen in 2017; now 8073-10) and a range end overstated.
- [x] Switched to the Rada's bulk HTML archive (build/ogd): exact superscripts, paragraph anchors, one download.
- [x] Laws in force: 604 acts, 27,893 articles, 29,162 references, 838 reference theorems; 168 broken refs, 34 numbering.
- [x] Bracket ladders (tools/brackets.ts, UaLaw/Rules/Brackets.lean): Air Code 104, Electoral Code 28, Water Code 79.

## Open, in order
1. [x] Law audits: round 1 21/30 refs, 0/10 numbering; round 2 26/30 refs, 5/8 numbering; patterns fixed.
   Now 100 law refs + 5 law numbering faults, ~87% precision (measured on 30). Max 3 rounds: one left, only if
   a parser change moves the law counts a lot.
- [x] Tax Code: 315 articles, 4,033 provisions, 1,508 refs; 9 faults verified by hand (art. 209 cited 6x after
   it lost force in 2017; two wrong-parent chains).
3. [x] Report page: report/index.html.
2. [x] Structural repeals: a chapter/paragraph/section repeal note between two surviving articles makes the
   missing numbers repealed stubs with that note (TsK 1100 → § 4 гл. 74, Law 1591-IX). 10 such notes in the codes.
5. [x] Tax Code розділ XX: 14 підрозділи, 454 items, 122 refs proved; 3 cite item 15 of підрозділ 10 (IT regime,
   repealed 2014; moot). Bracket scan found no ambiguous rate ladders in the Tax Code.
6. [x] Rules slice: UaLaw/Rules/Leave.lean, 20 rules / 10 topics with verbatim-checked quotes; Lean proves
   KZpP and the Law "Про відпустки" agree. 9 of 75 shared paragraphs keep the old term "власник".
7. [x] Bill lint, backwards: draft texts aren't in open data (only adopted-bill lists; itd.rada is WAF'd).
   tools/cites.ts (who cites X) + tools/blame.ts (40 acts left 67 refs dangling; Law 76-VIII: 11).

## Next (added 10:43 UTC, after items 1 to 7 closed)
8. [x] Round 3: 22/30 real; found that the round-2 fixes had been lost by a `git checkout` (re-applied), plus a
   brace-led paragraph bug. 6 of 8 misses gone; laws now 93 refs + 5 numbering. Audits closed (3 rounds). Was: Audit round 3 (the last allowed): fresh 30-sample of law refs after the round-2 fixes, same agent brief
   (build/audit2-claims.md shows the format). Fix only clear parser patterns; update the report's precision.
9. [x] Done: UaLaw/Rules/AnnualLeave.lean (min 24, minors 31, step capped and monotone, 150 m depth gives two
   answers). Was: Rules that compute: an executable Lean function for annual leave length from the Law "Про відпустки"
   art. 6 (age, disability group, job category), with theorems (e.g. never below 24 days, under-18 gets 31).
   Quotes checked verbatim like tools/rules.ts.
10. [x] Done: benefitDays/benefitPercent in Brackets.lean; 3, 6, 12, 18, 24 years each get two answers. Was: Bracket ladders from Law 1533-14 arts. 22-23 (unemployment benefit by insurance record) into
    UaLaw/Rules/Brackets.lean; recheck the report's "same pattern" line.
11. [x] Done: readArchivedOld (cp1251 <pre>, flattened numbers): +43 acts, 339 articles, 47 refs, 0 faults.
    Totals now: 23 acts in the main model (8,425 articles, 9,735 refs) + Tax Code (315 / 1,508) + 624 laws
    (19,951 articles, 19,577 refs). Earlier "laws" totals had wrongly included the codes. Was: The 54 old-format laws (cp1251 <pre> HTML in the archive): read them via the flattened-TXT path or
    parse the <pre>; then rerun gen and say how the counts moved.
12. [x] a private draft (6 posts, nothing posted). Was: Draft (do not post) a short X thread for Vlad with made-up-free, public facts only: what was built,
    3 verified findings with links, the precision numbers, the critique and how it's answered.

## Next (added 10:46 UTC)
13. [x] tax.ts takes [nreg] [module]; 1877-15 → UaLaw/Tax/AgroPolicy.lean: 187 provisions, 18 refs, 0 faults. Was: The second decimal act (1877-15): generalise tools/tax.ts to any decimal-numbered act; add its findings.
14. [x] tools/refresh.ts (--download optional); verified it reports 0 new / 0 gone on today's data. Was: Refresh: a script that re-downloads cards.csv + texts.zip (2 requests, 6 s apart), regenerates, rebuilds,
    and prints which findings appeared or disappeared since the last committed build/findings.json.
15. [x] oilDepotZone (20,000 m³: 100 or 150 m) and reRegisterMonths (5%: 6 or 12 months) in Brackets.lean. Was: Remaining bracket ladders into Lean (Law 3041-17 art. 11 oil depots; Law 555-15 art. 9^7), after reading
    each article to confirm it really is one ladder.

## Next (added 11:39 UTC)
16. [x] tools/defs.ts: 778 acts, 5,086 definitions, 0 terms defined twice in one act (scoped "для цілей" kept apart). Negative result in the report. Was: Conflicting definitions: collect "термін - визначення" entries from the definition articles of all acts,
    group by term, and list terms defined differently in force at once. Mechanical, no LLM; check samples by hand.
17. [x] tools/dupes.ts: 12 cross-act pairs differing in a number/qualifier; 2 substantive, hand-checked (social housing
    "under 16" vs Nazi-victims law "under 18"; Land Code "20 m" vs Water Code "not less than 20 m"). Was: Duplicated rules across acts: find near-identical paragraphs in different acts (inverted index on rare
    stems, as in tools/parallel.ts but corpus-wide) and diff their numbers. Hand-check every reported conflict.
19. [x] Parity with other countries' posts (Vlad, 11 Dec): measure = share of the official register of acts in force
    that is checked. Now 2,477 of 2,477 (was 646): 2,452 laws + 23 codes in gen, 2 decimal acts in tax.ts. 627 cp1251
    files labelled UTF-8 had silently dropped out; ratifications were filtered. 32 new broken refs hand-checked: 30 real.
    Parity table in the report's X section.
18. [x] tools/lexdiff.ts: their text is faithful (33 of 133,639 lines missing); notes missing only in KPK, KK, KZpP
    (all), TsK (395/723) and the Constitution (77/159), 0 of 11,801 in laws. Draft in a private draft, not sent.
    Side find: 32 archive files labelled cp1251 are UTF-8; fixed, +157 articles. Was: Lexifina's ukraine-law corpus vs the Rada archive: which editorial notes their corpus drops (we saw
    KPK 219 part 2). Count by kind; a short note they could use. Nothing is sent without Vlad.

## Next (added 12:43 UTC)
20. [x] html.ts reads "( … виключено … )" notes in format-1 texts as braces, also when glued to a heading: 325 notes
    in 76 acts, +23 repeal stubs, 1 false finding gone (2000 budget art. 32), nothing real lost. Was: Old-layout notes: format-1 texts write editorial notes in parentheses ("( Положення статті 32 … визнано
    неконституційними … )", 2000 budget p143), so the parser misses Constitutional Court rulings and repeals there.
    Treat a whole-paragraph parenthesised note that cites a law or ruling like a brace note; rerun gen, diff, hand-check.
21. [x] Full corpus: defs 2,477 acts, 5,185 definitions, still 0 doubles; dupes 19,230 paragraphs, 11 pairs (both
    reported conflicts kept); 65 new pairs were all one-year laws (budgets), now skipped by design. Was: Rerun tools/defs.ts and tools/dupes.ts over the full corpus (they ran on 778 acts before coverage reached
    2,477) and hand-check every new double definition or cross-act number conflict.

## Next (added 15:37 UTC)
22. [x] Real: the Tax Code 165.1.20 coal exemption copies the Mining Law's per-type thresholds but lacks its
    combined-record category (1127-14 #n293). In the report's dupes list. Was: Coal-miner pensions: judge the Tax Code art. 165 (#n3744) vs Mining Law 1127-14 art. 43 (#n293) pair by
    reading both articles in full. If the Tax Code really lacks the combined-service variant, add it to the report.
23. [x] All 8 numbering faults real (3 in codes, 5 in laws), each checked in the HTML; KPK 284 part 1 had stopped being
    detected (an абзац under 3¹ split the run) and is back: only "1)" starts a new list now. Roman-numeral section
    headings now end an article (800-17). Laws listed in the report. Was: Recheck the 7 numbering faults (2 in codes, 5 in laws) against the official HTML after today's parser changes;
    drop any that a parser change explains, and note each real one with its anchor in the report.

## Next (added 15:39 UTC)
24. [x] tools/taxrefs.ts + UaLaw/Tax/FromActs.lean: 1,375 acts, 279 refs into the Tax Code, 7 fail, all in 3817-IX:
    "177.5.11" is 177.5.1¹ with the superscript lost in the official HTML; 6 cite art. 234, added by Law 3173-IX with
    a future date (fetched 5 amending laws, 6 s apart). Was: References from laws into the Tax Code's decimal paths ("підпункту 14.1.54 пункту 14.1 статті 14 Податкового
    кодексу України") are not checked: the main model skips the Tax Code. Collect them from all laws, check them
    against the tax model's paths (dcheck), prove in Lean, hand-check every fault.
25. [x] (added and done 15:58 UTC) Bare references in codes, narrow rule (paragraph names no act): +878 refs, 0 new
    faults; fixes: "включено частину N" revives a repealed part (KUpAP 122²), singular "статті A, B" applies the part to
    A only. Laws excluded (834 false faults). Also: no broken ref resolves as a lost superscript (only Tax 177.5.11).
26. [x] (added and done 16:05 UTC) tools/deadlaws.ts + UaLaw/DeadLaws.lean: references by quoted title to laws no longer
    in force. 8,785 refs, 330 dead: 210 budgets, 8 codes (all verified), 112 in 74 laws. Audit 5 (independent agent,
    40 law hits): 27 held; filters from its refutations; 25/32 on the same sample after. Report section "Dead laws".
27. [x] (16:15 UTC) Audit 4 (independent agent, 44 claims): 41 confirmed. The 3 refuted are now filtered: bracketed
    register numbers name the act (53 refs skipped, all checked), whole-act restatement dates; point notes without a
    part are read (719-18 now pointRepealed). Child-prisoner conflict has no practical effect (pt 7 covers all).
28. [x] (16:12 UTC) tools/links.ts: the Rada's own deep links (#nNNN) in operative text: 1,565 of 20,178 (7.8%) point
    at an anchor the target no longer has; spot checks: restated paragraphs, amendment instructions. Report note.
29. [x] (16:14 UTC) tools/rlinks.ts + gen: the Rada's own hyperlinks grade act resolution: 655 of 656 numbered links
    agree (1 miss: a 1991 law's "Земельного кодексу" means the 1990 code 561-12). In the report's critique answer.
30. [x] Audit 6 (independent agent, random 40 of 121 law findings): 38 confirmed (95%). Fixed both misreads ("кодексу
    УРСР/УСРР" is the Soviet code; a numbered part re-added after its repeal note replaces the stub). tools/art.ts now
    refuses ids outside the archive (an unknown id used to fall through to a live fetch). Laws: 118 broken refs.

## In flight (subagents, started 16:20 UTC; the parent integrates)
31. [x] Audit 7: 20 of 30 dead-law hits held. Filters: acts whose own term ran out (51, only when the title is
    time-bound), instructions about the old law. 45/49 on both audited samples (optimistic). 308 dead refs, 94 in laws.
32. [x] Two rules from the research agent (20/20 each): a bare ref takes the act at the end of its list; whole act
    words for "names no act". Codes: unscoped 712 → 114, +1,469 refs, 4 new real faults verified (KUpAP 221, 255 ×2; ZhK 123).
33. [x] Merged: UaLaw/Rules/SickPay, Maternity, Probation + tools/rules-benefits.ts (28 quotes ok). Sick pay ladder
    (1105-XIV art. 17) gives 3 and 5 years two answers; veteran in quarantine gets 50% or 100%. Wired into gen roots.
34. [x] Merged tools/terms.ts + docs/terms-notes.md: 53 diverging pairs, 5 suspicious, all re-checked in the archive;
    S1 and S2 confirmed in the amending laws' own text (142-IX, 4508-IX fetched). Report section "Deadlines".
35. [x] Audit 8 (unseen 30 dead-law hits): 22 held (73%, the honest number). Filters added: status 9 titles are not
    dead, amendment lists, acts repealed except named articles (header note), "розроблено на підставі". 277 dead refs,
    83 in laws; 64/69 still flagged hold across all 100 audited (optimistic). Audit 5 was wrong on D10 (art. 10 of 698-XII is dead).
36. [x] Audit 9 (independent agent, 12 of today's newest claims): 11 confirmed, 0 refuted, 1 unverifiable (coal gap may be
    covered by a Cabinet act not in the archive). Caveats added: 142-IX wording, KUpAP 221 restated in 2011 with the dead
    reference kept, sick-pay veteran case likely resolves to 50%.
37. [x] List-tail rule turned on in laws too (not the "names no act" rule): +711 refs, 1 new real fault (1058-IV art. 43
    → art. 30 part 3, repealed by 4158-IX with the art. 36 part 8 it also cites). Links: 761/763 agree.
38. [x] (17:05 UTC) node tools/refresh.ts from scratch: 0 new, 0 gone, generated Lean byte-identical, lake build ok (9,928 jobs).
39. [x] Report "Open" split into "your call" (Rada, Lexifina note, X thread, repo public, secondary legislation) and work;
    X draft: 26 code faults, a deadlines post.
40. [x] a private draft: 26 code faults, 5 deadlines, 8 code citations of dead laws, each linked. Not sent.
41. [x] (21:17 UTC) UaLaw/Rules/Criminal.lean: KK art. 12 gravity and art. 49 limitation, 32 quotes verified; overlapping fine ceilings,
    part 7 lowers a class when prison is added, 3,000/3,001 and 25,000/25,001 limitation jumps, disciplinary-battalion gap. lake build ok.
42. [x] (21:56 UTC) Bug: law titles in quotes never resolved ("qtitle0" split by the tokenizer). Fixed: +2,186 references, +50 broken.
    Also a definitions list read as a quoted block swallowed arts. 32-69 of 1264-12. Audit 10: 38 of 50 confirmed; its 4 rules added
    (explicit "№ N" wins, repealed namesakes listed apart, 9-1 is 9^1, 3^1) continues a list). Now 183 broken (codes 28, laws 155, 55 spent).
43. [ ] Secondary legislation: tools/secfetch.ts (overnight, 6 s), tools/secrefs.ts (articles of codes/laws), taxrefs (Tax Code),
    tools/secdead.ts (links to dead acts), tools/graphdead.ts (whole-register link graph: 21,271 links from 11,317 acts in force to dead acts).
44. [x] Tax Code rules merged (SingleTax, IncomeTax; 70 quotes); audit 13 corrected 4 wordings. Pension rules (98 quotes),
    deferral rules (79 quotes, audit 16), penalty ladders (946 checked, 6 exceptions, audit 15) merged.
45. [x] Audit 12: 40/40 random law findings. Audit 11: register link graph 13% precise, rejected (DECISIONS).
46. [x] New checks: borrowed definitions (KK art. 259/360 rest on a definition repealed in 2021), chapters (0 of 416),
    failed amendments (13), date ladders (1788-XII art. 55 overlap), dead fine (advertising law art. 27), Lexifina taxonomy table,
    named theorems in UaLaw/Cases/Night.lean. Audit 14: 5/5.
47. [ ] Resolutions: fetch running overnight; alignment.ts shows 6 of 7 Cabinet alignment deadlines past (560-2024 deferral).
48. [x] Audit 22 (whole-report consistency, 26 problems): every headline number recomputed from one snapshot (38,030 refs,
    35,680 articles, 13,803 in codes), repeal table rebuilt from blame (47 acts, 114 refs), p-anchors labelled, C1 = 2. Report v65.
49. [x] Procedural deadlines (UaLaw/Rules/Deadlines, 24 theorems, 84 quoted numbers). Audit 23: 2 confirmed, 3 qualified, 0 refuted. In report and rada-list s. 7.
50. [x] Repo public at github.com/vladknysh/ua-law (12 Dec, Vlad's request): history rewritten to the noreply email,
    drafts/ and the copy of Lexifina's taxonomy removed from history, README + MIT license. Privacy scan by an
    independent agent: one blocker (the taxonomy copy), fixed before the push.
51. [x] Budget Code tax splits (BudgetShares, audit 24), legal ages (Ages, audit 25) merged and in the report.
52. [ ] Text gaps (D2, B3, E4, E5: textgaps.ts, Cases/TextGaps.lean) merged; audit 26 running. Known gap: 72
    paragraphs hold a "{…}" note and a rule together, and periods.ts skips them.
53. [ ] Reserved-law check for Cabinet resolutions (C2, C4): delegated.
