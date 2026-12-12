# Repeal before replacement (E1) over the acts in force

`node tools/repealgap.ts` looks for Lexifina's E1: a provision repealed on one day while the provision meant to replace
it starts later. It reads every act in force in the Rada archive (2,477: the codes and the laws in `build/ogd`) and the
register cards (`build/ogd/cards.csv`), writes `build/repealgap.json`, and checks `UaLaw/Cases/RepealGap.lean`: every
quote must be a substring of the paragraph at its anchor, a dated quote must state its date, and the register values the
Lean file uses (a publication day, an entry into force, a card's event list) must equal the card. It exits non-zero on a
mismatch. Build: `PATH=$HOME/.elan/bin:$PATH lake build UaLaw.Cases.RepealGap` (no `sorry`, no `native_decide`).

Run of 12 Dec 2026: 20 Lean quotes and register values checked. Result: no open gap found.

## Counts and measured precision

| Pass | Pattern | Hits | Read | Real |
|---|---|---|---|---|
| text, repeal-first | a repeal point named among the "крім" exceptions that start earlier than the law, or a repeal with its own earlier date | 1 | 1 | 0 |
| text, delayed-part | the old act goes at commencement, some provisions of the new one start later, the repeal keeps nothing ("крім") | 36 in 32 acts | 20 acts | 0 |
| register | an act lost force on D1 by X, and X entered into force more than a day after D1 | 1 | 1 | 0 |
| register, same title | as above, with a law in force of the same title as the successor | 6 (dropped) | 6 | 0 |
| notes | "{… втрачає чинність з …}" notes inside acts in force | 13 | 13 | 0 |

The text pass parses the commencement point of each act's final section (791 acts have one, 186 with exceptions) and
its 137 repeal clauses. Timings it understands: a calendar day, "з дня (наступного за днем) опублікування", "через N
днів/місяців/років з дня опублікування" (publication day from the card's `publics`), "з дня набрання чинності цим
Законом"; the end of martial law and other laws' adoption are events with no day.

The register's `history` column is "yyyymmdd:event:act". The event dictionary is not in the archive; the codes are read
from known acts: 4 adoption, 1 entry into force, 0 amended by, 3 lost force by (514-VI: `20230101:3:2465-20`, the day the
new Law on joint-stock companies started).

## The 20 delayed-part acts read (seeded shuffle, one hit per act)

Six are bridged by a transitional rule that covers exactly the interval; fourteen delay something that replaces nothing
in the repealed act (a new duty, a funding step, an amendment to a third act).

| Act | What starts later | Verdict |
|---|---|---|
| 1909-IX insurance | section XII on selling insurance, 1 Jan 2025 | bridged, #n2672 keeps intermediaries governed until then |
| 3720-IX motor insurance | art. 11 on concluding the contract, 1 Jan 2026 | bridged, #n895 |
| 4510-IX public-private partnership | art. 29 part 1, appeals to the Antimonopoly Committee | bridged, #n1042: courts hear them until then |
| Air Code 3393-VI | art. 9, accident investigation body, 1 Jan 2012 | bridged, #n1231 |
| 4574-IX vocational education | art. 40 (choosing the head), art. 61 part 3 | bridged, #n1103 and #n1106; the rest are funding steps |
| 463-IX secondary education | class size (art. 12) and other standards | class size bridged, #n1000; the rest new standards |
| 912-IX intelligence | pay specifics, medical insurance, programme funding | new guarantees; the fallback parts and other laws apply (#n443) |
| 2275-VIII limited liability companies | art. 23 part 2, excluding heirs who do not join | a new power delayed a year; part 1 applies |
| 768-IX gambling | the new wording of Criminal Code art. 203^2, a month later | the old crime stays a month: an overlap, not a gap |
| 1818-IX energy efficiency | arts. 7, 8 part 6, 12 part 5 | new duties |
| 5080-VI collective investment | asset limits of art. 48, 2015 | tightened limits |
| 3254-IX credit unions | art. 61 part 4 point 2, 2026 | a new requirement |
| 1206-IX veterinary medicine | art. 55 part 5, waits for the GMO law | a new rule |
| 2398-VI civil registration | electronic civil records | a new feature |
| 2145-VIII education | the qualifications agency, pay and funding steps | new |
| 922-VIII public procurement | section VI, tenders with restricted participation | a new procedure; the repealed acts were special procurement laws |
| 3480-IX capital markets | market operator rules, 2024 | unrelated to the repealed privatisation-papers law |
| 5204-VI state lotteries | an amendment to another law, 2013 | not a replacement |
| 1089-IX electronic communications | an amendment to another law, July 2023 | not a replacement |
| 1315-VIII standardisation | an amendment to another law, two years later | not a replacement |

## What the Lean file states

`UaLaw/Cases/RepealGap.lean`, with a `Handover` (old rule ends, new rule starts, last day a bridge covers) and `open`
(ungoverned for at least a day):

1. **Law 889-VIII on civil service** (889-19#n946, #n950, #n954): the repeal of the 2011 law 4050-VI took effect on
   publication, 31 Dec 2015, 122 days before 889-VIII started on 1 May 2016 (`cs_repeal_first`). It is the only repeal
   in force timed before its own law. Not a gap: the card of 4050-VI has no entry-into-force event, only adoption, five
   amendments and the repeal (`cs4050_never_in_force`). The 1993 law 3723-XII governed until 889-VIII started: its card
   records an event by 889-19 on 1 May 2016 (`20160501:38:889-19`; code 38 is not in the codes read above, inferred to
   be its loss of force except some provisions).
2. **Law 1697-VII on the prosecution** (1697-18#n866, #n869, #n1923): the 1991 law goes on 15 July 2015 except its
   art. 13 on local prosecutor's offices, which goes on 15 Dec 2015, the day the new art. 12 starts
   (`prosecutors_same_day`). The cleanest handover in the corpus.
3. **Air Code** (3393-17#n1230, #n1231, #n1234), **Law 1909-IX on insurance** (1909-20#n2316, #n2318, #n2320, #n2672),
   **Law 3720-IX on motor insurance** (3720-20#n776, #n777, #n781, #n895): each would be open without its bridge
   (`*_open_without_bridge`) and is closed with it (`*_closed`, `all_closed`).

## Rejected

- **Same-title successors in the register**: 6 flags, all false. The card list holds the acts in force and only some
  repealed ones, so the successor in between is missing ("Про Митний тариф України" of 2001, 2013, 2020, 2022 shows as
  a jump from 2001 to 2022), or the old act never entered into force (2400-XII, 1774-XII).
- **One-day register differences**: 2132-XII lost force on 27 Feb 2002 and its repealer 2210-III started on 28 Feb.
  The register writes the last day in force; the repeal and the new law share one commencement (2210-14#n607).
- **The "after martial law" placeholder**: 2493-III loses force on 3000-01-01 and 3077-IX starts on 3000-01-02. Both
  are the register's code for "a day not yet known"; 3077-IX#n880 ties both to the end of martial law.
- **A code article "виключено" by law A against a new article added by law B**: not measurable on disk. The amending
  laws are not in the archive (1 of the 2,477 texts is a "Про внесення змін" law), the consolidated text drops the
  excluded article's words so its subject is unknown, notes give adoption dates (the card gives effective dates per
  amending act, not per provision), and the local Lexifina clone holds one commit, no old editions.
- **Notes with their own dates**: 13 "втрачає чинність" notes. Nine record Constitutional Court rulings; 1805-14#n653
  and 698-12#n3 lose force on the day the Land Code and the Commercial Code start; 2920-14#n125 and 2210-14#n624 name
  no replacement.

## Task 1: notes glued to a rule, in tools/periods.ts

`tools/periods.ts` now drops the leading "{…}" notes of a paragraph and reads the rest, instead of skipping every
paragraph that starts with "{". It reaches all 72 glued paragraphs of build/textgaps.json (E5 note-glued), but none of
them holds a "з … по/до …" range, so the run is unchanged: 26 ladders, 1 gap, 4 overlaps (555-15 art. 9-4, 1639-20
art. 4, 1788-12 art. 55, as before).
