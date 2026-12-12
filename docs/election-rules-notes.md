# Seats from votes: the Electoral Code

`UaLaw/Rules/Election.lean` encodes how the Electoral Code (396-IX, register 396-20, archive edition 22.10.2026) turns
votes into seats: the Rada (ст. 182 to 186) and councils of communities with 10 000 voters or more (ст. 256 to 260).
The size of the Rada comes from the Constitution (254к/96-вр, ст. 76). Given the parties' votes per regional
(territorial) list, `allocate` returns each party's seats from regional lists and from the national (single) list, or
the `Gap` where the Code gives no answer.

`node tools/rules-election.ts` checks 33 quotes word for word in the paragraph each cites, under the article it
names. It also checks that 14 lines of the Lean model that carry a number or a rule are in the file as written and
names the quotes each rests on, that every Cyrillic quote in `Election.lean` (35 pieces) sits in one of the cited
paragraphs, and that the Rada's card for 396-20 lists the 805-IX edition (23.07.2020), which rewrote ст. 182 to 186.
It exits 1 on any miss: changing `guaranteed := 9` to 8, and one letter of a quote in a docstring, were each caught.

Anchors are paragraph anchors in the official HTML: `#n2449` is zakon.rada.gov.ua/laws/show/396-20#n2449. Build:
`PATH=$HOME/.elan/bin:$PATH lake build UaLaw.Rules.Election` (under a second; no `sorry`, no `native_decide`;
`#print axioms` shows only `propext`, `Quot.sound`, `Classical.choice`, or none for the kernel-evaluated examples).
The module is not yet imported from `UaLaw.lean`.

**Measured** means proved by Lean from the hand encoding, with the words it rests on found verbatim by the checker.
**Inferred** is a conclusion drawn from measured text that the text does not state. **Assumption** is a modelling
choice the text does not make.

## The procedure, as the text gives it

1. Threshold (ст. 182 ч. 3 #n2412, ст. 256 ч. 3 #n3712): a party takes part if its lists got "5 і більше відсотків"
   of the votes cast for all parties' lists. For the Rada that is its regional lists plus its national list abroad.
2. Guarantee (ст. 186 ч. 1 #n2445, ст. 260 ч. 1 #n5968): each passing party gets 9 Rada seats, or 1 council seat,
   from its national (single) list.
3. Quota (ст. 183 ч. 4 #n2417, ст. 257 ч. 3 #n3716): "ціла частина" of the passing parties' votes divided by the
   house minus the guaranteed seats. The quota is rounded down.
4. Regional seats (ст. 184 ч. 2, 3 #n2421 #n2422, ст. 258 #n3720 #n3721): each regional list gets the whole part of
   its votes over the quota; the rest of its votes are unused and go to the national list.
5. National seats (ст. 186 ч. 2, 4 #n2446 #n2448; ст. 260 ч. 1, 3 #n3744 #n3746): the pool is the house minus the
   regional seats (minus the guaranteed seats for the Rada). Each party's abroad votes plus unused votes, over the
   quota: the whole part is seats.
6. Remainder seats (ст. 186 ч. 5 #n2449 #n2450, ст. 260 ч. 4 #n3747 #n3748): one each, largest remainder first,
   remainders taken "до чотирьох знаків після коми" for the Rada and "до трьох" for councils. Equal remainders: the
   party with more votes first. Stop when the pool is used up.
7. Who sits (ст. 185 ч. 2 #n2432, ст. 259 ч. 2 #n3731): candidates with at least 25 percent of the quota go to the top
   of their regional list by votes; equal votes keep the party's order.

In the model: `passes`, `quota`, `regionSeats`, `calcOf` and `calcs` (steps 1 to 5), `finish` (steps 2, 5 and 6),
`allocate` (both), `totals` (seat counts only), `openListOrder` (step 7). `parliament` and `council n` are the two
parameter sets.

## Assumptions

* Votes are whole numbers; "5 і більше відсотків" is `5 * T ≤ 100 * v`, exact.
* Remainders to four (three) places are truncated. The one example that depends on the places gives the same answer
  under rounding half up.
* "Starting from the largest remainder, one seat each" is modelled as a rank: a party gets a remainder seat if fewer
  than `extras` passing parties rank strictly above it. This equals the Code's sequential reading whenever no group
  of parties equal in remainder and votes straddles the last seat; when one does, the result is `Gap.tie`.
* The tie-break votes are each party's total votes.
* The length of each list is an input. The national list is given as the number of its candidates not elected in a
  region (ст. 186 ч. 6 #n2451 skips them); `none` means it is not checked.
* ст. 186 ч. 1 does not name the base of its "5 і більше відсотків"; it is read as the base of ст. 182 ч. 3.
* Council sizes come from another law; here they are an input.
* Two places are modelled both ways because the text reads two ways (see "What could not be settled"):
  `Exhausted.returnVotes` / `.alsoKeepSeats` and `poolMinusGuaranteed`.

## Theorems

### Threshold

* `threshold_boundary` (measured, ст. 182 ч. 3): a party with exactly 5 percent of the votes passes; with one vote
  less of the same total it does not. For any vote count.
* `at_most_twenty` (measured): if anyone voted, at most 20 parties pass. `rada_guarantee_fits`: so the guaranteed
  seats are at most 180 of 450, and the Rada never reaches `Gap.noSeats` (inferred from the two).
* `printed_five_fails` (measured; the rounding is an assumption): 4996 votes of 100 000 is 4.996 percent. The council
  protocol prints percentages to hundredths (ст. 256 ч. 2 #n3711); rounded half up that is 5.00. The party still
  fails, because ст. 256 ч. 3 decides on the raw sums of п. 12.

### What the method is

* `regions_irrelevant` (measured, under `.returnVotes`): a passing party's regional seats plus its national whole
  quotas equal its total votes over the quota, and its remainder is its total votes' remainder. So the regions and
  the abroad district decide which candidates sit, never how many seats a party gets. Each party ends with the
  guaranteed seats plus its total votes over the quota, rounded down, plus at most one remainder seat (that part by
  construction of `finish`): the largest-remainder (Hamilton) method on totals with a rounded-down Hare quota, on
  top of a fixed guarantee.
* `finish_total` and `allocate_total` (measured): whenever the procedure gives an answer, the seats add up to the
  house exactly. Under the literal ст. 260 ч. 1 they add up to the house plus one seat per passing party.
* `floors_fit` (measured): if the quota is at least the pool, whole quotas alone never exceed the pool. The quota is
  at least the pool once the passing votes reach the pool squared, at most 194 481 for the Rada (441 squared), so
  only tiny elections can reach `Gap.overAllocated` under `.returnVotes` (inferred).

### Quota rule

* By construction each party gets its whole quotas (against the Code's own quota) plus zero or one seat.
* `lower_quota` (measured): against the exact share of the pool, every party gets at least that share rounded down,
  because a rounded-down quota only raises a party's whole quotas.
* `upper_quota_fails` (measured): the upper quota can fail. A 10-seat council, votes 4, 2 and 34: the pool is 7, the
  quota is 5 instead of 5.71, the third party's whole quotas are already 6, and it wins the last remainder seat on
  the votes tie-break. It gets 7 proportional seats (under the reading that subtracts the guaranteed seats); its exact share is 5.95, so the upper quota is 6. (The second party has
  exactly 5 percent and passes.)
* At Rada scale no upper-quota violation turned up: 0 in 499 993 random elections of 2 to 7 parties with up to
  5 million votes each (measured by a scratch search, not committed; not a proof).
* `guarantee_overrepresents` (measured): against the whole house the guarantee breaks proportionality on purpose.
  With 95 and 5 percent the small party gets 31 of 450 seats; its exact share is 22.5.

### Paradoxes

* `alabama_paradox` (measured): with the same votes 28, 15, 5, a 7-seat council gives the third party 2 seats, an
  8-seat council gives it 1. The Rada's size is fixed at 450, so there the paradox is only hypothetical; council
  sizes differ by community, so the same votes can mean fewer seats in a larger council.
* `population_paradox` (measured): in the Rada, all three parties gain votes and the third grows faster than the
  first (0.20 against 0.17 percent), yet the third loses a seat (173 to 172) and the first gains one (121 to 122).

### Rounding and ties

* `four_places_decide` (measured): quota 22 400, remainders 8736 and 8737, that is 0.390000 and 0.390045. To four
  places both are 0.3900, so the seat goes by votes to the first party (205, 101, 144), although the second party's
  remainder is larger by one vote. Compared exactly the second party gets it (204, 102, 144).
* `unresolved_tie` (measured): two parties with the same votes have the same remainder; with one remainder seat left
  for the two of them the Code names no winner (`Gap.tie`). One vote more for either settles it.

### Cases the procedure does not cover

* `uncovered` (measured): 21 equal parties, none reaches 5 percent, and the quota has nothing to divide
  (`noPartyPasses`). No votes at all: every party "passes" (0 is 5 percent of 0) and the quota is 0. Two parties
  with 100 votes each: fewer votes than seats, quota 0, and ст. 184 ч. 2 would divide by it. One party with 500
  votes: quota 1, 500 whole quotas for 441 seats (`overAllocated`).
* `national_list_short` (measured): a party entitled to 16 national seats has 5 national candidates left. The Code
  moves seats from an exhausted regional list to the national list (ст. 185 ч. 4 #n5262, ст. 186 ч. 6 #n5268) but
  says nothing when the national list runs out: no transfer to other parties, no vacancy rule here.
* `exhausted_list_readings` (measured): a list with 10 candidates and 5 000 000 votes. Under `.returnVotes` the party
  ends level with a party of the same votes in one big list (225 and 225). Under `.alsoKeepSeats` the seats run out
  (`overAllocated`), in this and in a smaller three-party example.
* `council_pool_readings` (measured): votes 700 and 700 in a 10-seat council give 5 and 5 when the pool subtracts the
  guaranteed seats, and 6 and 6 (12 seats) under the literal text. Votes 4000, 3000, 2000 give 4, 3, 3, and under the
  literal text need 4 remainder seats for 3 parties with one each (`tooManyExtras`).

### Candidates

* `open_list` (measured): with a quota of 100, 25 votes reaches "дорівнює або перевищує 25 відсотків" and 24 does
  not; two candidates with 25 votes keep the party's order.

## What could not be settled

* Remainders "до чотирьох знаків після коми": truncated or rounded. The text says neither. `four_places_decide` is
  chosen to hold both ways; other elections can differ.
* A regional list that won more seats than it has candidates. ст. 184 ч. 7 sends "весь залишок" of its votes,
  whole quotas included, to the national list; ст. 185 ч. 4 says that when a regional list runs out "черговість
  отримання мандата передається" to the national list. Read together as both, the same votes count twice and the
  seats run out (`.alsoKeepSeats`). The model's default (`.returnVotes`) reads ч. 7 as replacing the uncovered seats
  and ст. 185 ч. 4 as covering lists that run out later (a candidate withdraws). That is an assumption.
* The council pool. ст. 186 ч. 2 subtracts the guaranteed seats from the Rada's pool; ст. 260 ч. 1 for councils does
  not, while ст. 257 ч. 3 does subtract them from the quota's divisor. Read literally the council gets one seat per
  passing party too many, or more remainder seats than parties (`council_pool_readings`). Only the subtracting
  reading fills the council exactly (`finish_total`). Which one the commissions apply is not in the text.
* Equal remainders and equal votes (`unresolved_tie`): the Code has no further rule (no lot, no list order).
* No party passes, or the quota is 0 (`uncovered`): the procedure divides by zero. In a real Rada election a zero
  quota needs fewer passing votes than the pool (270 to 441 seats), but 21 or more parties under 5 percent each is
  possible in principle.
* A national list with fewer candidates than its seats (`national_list_short`).
* ст. 186 ч. 1's "набрала 5 і більше відсотків голосів виборців" names no base. If it meant all voters (invalid
  ballots included), a party could pass ст. 182 ч. 3 and still miss the guarantee. The model reads one base.
* The Rada threshold is decided "на підставі відомостей, зазначених у пункті 18" of ст. 182 ч. 1, a percentage, and
  the Code gives that percentage no precision. The council rule decides on raw sums. The model uses exact
  arithmetic for both.
* The upper quota at Rada scale: no proof either way (see the random search above).
