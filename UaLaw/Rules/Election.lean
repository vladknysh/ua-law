/-!
# Seats from votes: the Electoral Code

Hand-encoded from the official text of the Electoral Code (Виборчий кодекс України, 396-IX, register 396-20, archive
edition 22.10.2026) and the Constitution (254к/96-вр) for the size of the Rada. Every quote below is checked word for
word by tools/rules-election.ts against the paragraph whose anchor is given. Notes in plain words:
docs/election-rules-notes.md.

## What the text says

Parliament (Книга третя):
* Constitution ст. 76 (#n4406): the Rada has "чотириста п’ятдесят народних депутатів України".
* ст. 182 ч. 3 (#n2412): a party takes part in the allocation if its lists got "5 і більше відсотків загальної
  кількості голосів виборців, які підтримали виборчі списки кандидатів у депутати від усіх партій".
* ст. 186 ч. 1 (#n2445): such a party "гарантовано отримує дев’ять депутатських мандатів", from its national list.
* ст. 183 ч. 4 (#n2417): the quota "обчислюється як ціла частина результату ділення" of the passing parties' votes by
  450 minus the guaranteed seats.
* ст. 184 ч. 2, 3 (#n2421, #n2422): in each region a regional list gets "Ціла частина отриманої частки" of its votes
  divided by the quota; the rest of its votes are unused. ч. 7 (#n5259): if it won more seats than it has candidates,
  "весь залишок невикористаних голосів (у тому числі тих, що становить цілу частину від виборчої квоти)" goes to the
  party's national list. ст. 185 ч. 4 (#n5262): when a regional list runs out, "черговість отримання мандата
  передається загальнодержавному виборчому списку цієї партії".
* ст. 186 ч. 2 (#n2446): the national pool is 450 minus the regional seats and the guaranteed seats.
* ст. 186 ч. 4 (#n2448): abroad votes plus unused regional votes, divided by the quota; "Ціла частина" is seats, and
  "Дробові залишки до чотирьох знаків після коми" decide the rest. ч. 5 (#n2449): larger remainders get "по одному
  додатковому депутатському мандату"; equal remainders go first to the party with "більшу кількість голосів виборців
  у загальнодержавному окрузі"; (#n2450) it ends when the pool is used up.
* ст. 186 ч. 6 (#n2451): national seats go down the national list, skipping those elected in regions.
* ст. 185 ч. 2 (#n2432): candidates with votes that "дорівнює або перевищує 25 відсотків розміру виборчої квоти" go to
  the top of the regional list, "При рівній кількості голосів вище місце займає кандидат, розміщений вище".

Local councils of communities with 10 000 voters or more (Книга четверта):
* ст. 256 ч. 3 (#n3712): the same 5 percent threshold over the territorial lists.
* ст. 260 ч. 1 (#n5968): a passing party "гарантовано отримує один депутатський мандат".
* ст. 257 ч. 3 (#n3716): the quota is the whole part of the passing parties' votes divided by the council size minus
  the guaranteed seats.
* ст. 258 ч. 2, 3, 7 (#n3720, #n3721, #n5963): territorial lists as regional lists above.
* ст. 260 ч. 1 (#n3744): the pool is the council size minus the seats won in territorial districts; unlike ст. 186
  ч. 2 it does not subtract the guaranteed seats. ч. 3 (#n3746): "Дробові залишки до трьох знаків після коми";
  ч. 4 (#n3747, #n3748): the same tie-break, by votes "у єдиному багатомандатному окрузі".
* ст. 259 ч. 2 (#n3731): the 25 percent rule, "При рівній кількості голосів кандидати розміщуються у черговості,
  визначеній організацією партії".
* ст. 256 ч. 2 (#n3711): the percentages in the protocol are given "з точністю до сотих часток відсотка", but the
  threshold is decided "на підставі відомостей, зазначених у пункті 12" (#n3712), the raw vote sums.

## Assumptions (not in the text)

* Votes are whole numbers. "5 і більше відсотків" of T is `5 * T ≤ 100 * v`, exact, with no rounding.
* The remainders "до чотирьох знаків після коми" (and "до трьох" for councils) are read as truncation to that many
  decimals (`key`). The examples that depend on it are chosen to give the same answer under rounding half up.
* The Code's sequential "по одному ... починаючи з ... найбільший" is modelled as a rank: a party gets an extra seat if
  fewer than `extras` passing parties rank strictly above it (larger remainder, or the same remainder and more votes).
  When parties equal in both straddle the cut, more than `extras` parties qualify and the result is `Gap.tie`.
* The tie-break votes ("у загальнодержавному окрузі", "у єдиному багатомандатному окрузі") are the party's total votes.
* A list's length is an input: regional lists as `(votes, candidates)`, the national list as the number of its
  candidates not elected in a region (`Party.natList`, unchecked when `none`).
* ст. 260 ч. 1 for councils is modelled both ways: `poolMinusGuaranteed := true` subtracts the guaranteed seats as
  ст. 186 ч. 2 does for the Rada; `false` is the literal text.
* ст. 184 ч. 7 with ст. 185 ч. 4 is modelled both ways: `.returnVotes` keeps only as many regional seats as candidates
  and sends the rest of the votes on; `.alsoKeepSeats` also keeps the uncovered seats, filled from the national list.
* ст. 186 ч. 1 says "набрала 5 і більше відсотків голосів виборців" without naming the base; it is read as the
  ст. 182 ч. 3 base, so the guarantee goes to exactly the parties that pass.
* Council sizes come from another law; here they are an input.
-/

namespace UaLaw.Rules.Election

deriving instance DecidableEq for Except

/-! ## Threshold and quota -/

/-- ст. 182 ч. 3 (#n2412), ст. 256 ч. 3 (#n3712): "5 і більше відсотків" of `total`. -/
def passes (total v : Nat) : Bool := 5 * total ≤ 100 * v

/-- ст. 256 ч. 2 (#n3711): the protocol's percentage "з точністю до сотих часток відсотка", in hundredths of a
percent (500 is 5.00). Rounding half up is an assumption; the text names no rounding rule. -/
def pctHundredths (total v : Nat) : Nat := (20000 * v + total) / (2 * total)

/-- What happens to a regional list that won more seats than it has candidates (ст. 184 ч. 7, ст. 185 ч. 4). -/
inductive Exhausted
  /-- The list keeps a seat per candidate; all other votes go to the national list. -/
  | returnVotes
  /-- The list keeps every seat it won, the uncovered ones filled from the national list, and the votes still go. -/
  | alsoKeepSeats
  deriving DecidableEq, Repr

structure Params where
  /-- Seats in the body. -/
  house : Nat
  /-- Seats each passing party is guaranteed. -/
  guaranteed : Nat
  /-- Decimal places of the remainders. -/
  digits : Nat
  /-- Whether the pool for the multi-member district subtracts the guaranteed seats. -/
  poolMinusGuaranteed : Bool := true
  exhausted : Exhausted := .returnVotes
  deriving Repr

/-- The Rada: 450 seats (Constitution ст. 76), 9 guaranteed (ст. 186 ч. 1), four decimals (ст. 186 ч. 4). -/
def parliament : Params := { house := 450, guaranteed := 9, digits := 4 }

/-- A council of `seats` (communities of 10 000 voters or more): 1 guaranteed (ст. 260 ч. 1), three decimals (ч. 3). -/
def council (seats : Nat) : Params := { house := seats, guaranteed := 1, digits := 3 }

/-- The literal ст. 260 ч. 1: the pool does not subtract the guaranteed seats. -/
def councilLiteral (seats : Nat) : Params := { council seats with poolMinusGuaranteed := false }

/-- A party: its regional (territorial) lists as (votes, candidates), its votes abroad (the Rada only, ст. 186 ч. 4),
and the candidates on its national list not elected in a region. -/
structure Party where
  regions : List (Nat × Nat) := []
  abroad : Nat := 0
  natList : Option Nat := none
  deriving Repr

def Party.votes (p : Party) : Nat := p.abroad + (p.regions.map (·.1)).sum

/-- A party whose votes all sit in one region with candidates enough. -/
def pv (v : Nat) : Party := { regions := [(v, 1000)] }

/-- One regional list after ст. 184 ч. 2, 3, 7: seats its own candidates take, seats it won that the national list
fills, and the votes it sends to the national list. -/
structure Region where
  kept : Nat
  passed : Nat
  unused : Nat
  deriving Repr

def regionSeats (e : Exhausted) (q : Nat) (r : Nat × Nat) : Region :=
  let won := r.1 / q
  let kept := min won r.2
  { kept, passed := if e = .alsoKeepSeats then won - kept else 0, unused := r.1 - q * kept }

/-- A party after the regional stage: seats from regional lists, seats won regionally but filled from the national
list, whole quotas of its national votes (ст. 186 ч. 4), its remainder to `digits` decimals, its total votes. -/
structure Calc where
  idx : Nat
  pass : Bool
  votes : Nat
  regional : Nat := 0
  passedOn : Nat := 0
  natFloor : Nat := 0
  key : Nat := 0
  natList : Option Nat := none
  deriving DecidableEq, Repr

def calcOf (P : Params) (q : Nat) (pass : Bool) (p : Party) (i : Nat) : Calc :=
  if pass then
    let rs := p.regions.map (regionSeats P.exhausted q)
    let unused := p.abroad + (rs.map (·.unused)).sum
    { idx := i, pass, votes := p.votes, regional := (rs.map (·.kept)).sum, passedOn := (rs.map (·.passed)).sum,
      natFloor := unused / q, key := unused % q * 10 ^ P.digits / q, natList := p.natList }
  else { idx := i, pass := false, votes := p.votes }

/-- Where the procedure has no answer. -/
inductive Gap
  /-- No party reaches the threshold: the quota divides by nothing the Code defines. -/
  | noPartyPasses
  /-- The guaranteed seats use up the house: the quota's divisor is zero. -/
  | noSeats
  /-- Fewer votes than seats in the pool: the quota is 0 and ст. 184 ч. 2 divides by it. -/
  | zeroQuota
  /-- Whole quotas alone exceed the seats. -/
  | overAllocated
  /-- More remainder seats than passing parties, with one extra seat each. -/
  | tooManyExtras (extras parties : Nat)
  /-- Parties with equal remainders and equal votes straddle the last remainder seat: more parties rank into the
  remainder seats than there are seats. Lists them all. -/
  | tie (parties : List Nat)
  /-- A national list has fewer candidates than its seats; the Code does not say where they go. -/
  | listShort (party seats candidates : Nat)
  deriving DecidableEq, Repr

def indexed : List α → Nat → List (α × Nat)
  | [], _ => []
  | a :: as, i => (a, i) :: indexed as (i + 1)

/-- The quota (ст. 183 ч. 4, ст. 257 ч. 3) for the parties passing the threshold. -/
def quota (P : Params) (ps : List Party) : Nat :=
  let T := (ps.map Party.votes).sum
  let passing := ps.filter fun p => passes T p.votes
  (passing.map Party.votes).sum / (P.house - P.guaranteed * passing.length)

/-- Threshold, quota, and the regional stage. -/
def calcs (P : Params) (ps : List Party) : Except Gap (List Calc) :=
  let T := (ps.map Party.votes).sum
  let k := (ps.filter fun p => passes T p.votes).length
  let q := quota P ps
  if k = 0 then .error .noPartyPasses
  else if P.house ≤ P.guaranteed * k then .error .noSeats
  else if q = 0 then .error .zeroQuota
  else .ok ((indexed ps 0).map fun (p, i) => calcOf P q (passes T p.votes) p i)

/-- `d` ranks above `c` for a remainder seat: a larger remainder, or the same and more votes (ст. 186 ч. 5). -/
def Calc.above (d c : Calc) : Bool := c.key < d.key || (c.key == d.key && c.votes < d.votes)

def Calc.won (c : Calc) : Nat := c.regional + c.passedOn

structure Seats where
  regional : Nat
  national : Nat
  deriving DecidableEq, Repr

def Seats.total (s : Seats) : Nat := s.regional + s.national

/-- The national stage: guaranteed seats, whole quotas, then one remainder seat each down the ranking. -/
def finish (P : Params) (cs : List Calc) : Except Gap (List Seats) :=
  let k := (cs.filter Calc.pass).length
  let won := (cs.map Calc.won).sum
  let guar := if P.poolMinusGuaranteed then P.guaranteed * k else 0
  let floors := (cs.map Calc.natFloor).sum
  let extras := P.house - won - guar - floors
  let gets (c : Calc) : Bool := c.pass && decide ((cs.filter fun d => d.pass && d.above c).length < extras)
  let ss := cs.map fun c =>
    ({ regional := c.regional,
       national := (if c.pass then P.guaranteed else 0) + c.passedOn + c.natFloor + (if gets c then 1 else 0) } : Seats)
  if P.house < won + guar + floors then .error .overAllocated
  else if k < extras then .error (.tooManyExtras extras k)
  else if (cs.filter gets).length ≠ extras then .error (.tie ((cs.filter gets).map (·.idx)))
  else match (cs.zip ss).find? (fun (c, s) => c.natList.any (· < s.national)) with
    | some (c, s) => .error (.listShort c.idx s.national (c.natList.getD 0))
    | none => .ok ss

/-- Seats per party, in the order given, or the gap the Code leaves. -/
def allocate (P : Params) (ps : List Party) : Except Gap (List Seats) := (calcs P ps).bind (finish P)

/-- Total seats per party. -/
def totals (P : Params) (ps : List Party) : Except Gap (List Nat) := (allocate P ps).map (·.map Seats.total)

/-! ## Candidates within a list -/

/-- ст. 185 ч. 2 (#n2432), ст. 259 ч. 2 (#n3731): "дорівнює або перевищує 25 відсотків розміру виборчої квоти". -/
def topped (q v : Nat) : Bool := q ≤ 4 * v

/-- Insert keeping earlier entries first among equals. -/
def insertDesc (x : Nat × Nat) : List (Nat × Nat) → List (Nat × Nat)
  | [] => [x]
  | y :: ys => if y.2 < x.2 then x :: y :: ys else y :: insertDesc x ys

/-- The order of a regional list after the vote: candidates as (list position, votes) in the party's order. Those
at 25 percent of the quota or more come first by votes, ties by list position; the rest keep the party's order. -/
def openListOrder (q : Nat) (cands : List (Nat × Nat)) : List Nat :=
  let top := (cands.filter fun c => topped q c.2).foldl (fun acc c => insertDesc c acc) []
  (top ++ cands.filter fun c => !topped q c.2).map (·.1)

/-! ## Theorems: threshold -/

/-- Exactly 5 percent passes ("5 і більше"); one vote less of the same total does not. -/
theorem threshold_boundary (v : Nat) : passes (20 * v) v = true ∧ (0 < v → passes (20 * v) (v - 1) = false) := by
  unfold passes
  constructor
  · simp; omega
  · intro h; simp; omega

theorem filter_len_mul_le (T : Nat) (vs : List Nat) :
    5 * T * (vs.filter (passes T)).length ≤ 100 * (vs.filter (passes T)).sum := by
  induction vs with
  | nil => simp
  | cons v vs ih =>
    by_cases h : passes T v = true
    · simp only [List.filter_cons, h, ite_true, List.length_cons, List.sum_cons]
      unfold passes at h
      simp at h
      rw [Nat.mul_add, Nat.mul_add, Nat.mul_one]
      omega
    · simp only [List.filter_cons, h]
      simpa using ih

theorem filter_sum_le (p : Nat → Bool) (vs : List Nat) : (vs.filter p).sum ≤ vs.sum := by
  induction vs with
  | nil => simp
  | cons v vs ih => by_cases h : p v = true <;> simp [h] <;> omega

/-- At most 20 parties can pass a 5 percent threshold, whatever the votes (if anyone voted). -/
theorem at_most_twenty (vs : List Nat) (h : 0 < vs.sum) : (vs.filter (passes vs.sum)).length ≤ 20 := by
  have h1 := filter_len_mul_le vs.sum vs
  have h2 := filter_sum_le (passes vs.sum) vs
  have h3 : 5 * vs.sum * (vs.filter (passes vs.sum)).length ≤ 5 * vs.sum * 20 := by omega
  exact Nat.le_of_mul_le_mul_left h3 (by omega)

/-- So the Rada's guaranteed seats never use up the house: at most 20 times 9 is 180 of 450. -/
theorem rada_guarantee_fits (vs : List Nat) (h : 0 < vs.sum) :
    parliament.guaranteed * (vs.filter (passes vs.sum)).length ≤ 180 := by
  have := at_most_twenty vs h
  simp only [parliament]
  omega

/-! ## Theorems: the regional stage changes who sits, not how many -/

theorem region_split (q : Nat) (rs : List (Nat × Nat)) :
    q * ((rs.map (regionSeats .returnVotes q)).map (·.kept)).sum
      + ((rs.map (regionSeats .returnVotes q)).map (·.unused)).sum = (rs.map (·.1)).sum ∧
    ((rs.map (regionSeats .returnVotes q)).map (·.passed)).sum = 0 := by
  induction rs with
  | nil => simp
  | cons r rs ih =>
    simp only [List.map_cons, List.sum_cons, regionSeats]
    have h1 : r.1 / q * q ≤ r.1 := Nat.div_mul_le_self r.1 q
    have h2 : q * min (r.1 / q) r.2 ≤ q * (r.1 / q) := Nat.mul_le_mul_left q (Nat.min_le_left _ _)
    have h3 : q * (r.1 / q) = r.1 / q * q := Nat.mul_comm _ _
    simp only [reduceCtorEq, ite_false]
    rw [Nat.mul_add]
    omega

/-- Under `.returnVotes`, a passing party's regional seats plus its whole national quotas are exactly its total
votes over the quota, and its remainder is that of its total votes. So how its votes split across regions and
abroad decides which candidates sit, never how many seats the party gets. -/
theorem regions_irrelevant (P : Params) (hP : P.exhausted = .returnVotes) (q : Nat) (hq : 0 < q) (p : Party)
    (i : Nat) :
    (calcOf P q true p i).regional + (calcOf P q true p i).natFloor = p.votes / q ∧
    (calcOf P q true p i).passedOn = 0 ∧
    (calcOf P q true p i).key = p.votes % q * 10 ^ P.digits / q := by
  obtain ⟨h1, h2⟩ := region_split q p.regions
  simp only [calcOf, ite_true, hP]
  refine ⟨?_, h2, ?_⟩
  · have : p.votes = p.abroad + ((p.regions.map (regionSeats .returnVotes q)).map (·.unused)).sum
        + q * ((p.regions.map (regionSeats .returnVotes q)).map (·.kept)).sum := by
      unfold Party.votes; omega
    rw [this, Nat.add_mul_div_left _ _ hq]
    omega
  · have : p.votes = p.abroad + ((p.regions.map (regionSeats .returnVotes q)).map (·.unused)).sum
        + q * ((p.regions.map (regionSeats .returnVotes q)).map (·.kept)).sum := by
      unfold Party.votes; omega
    rw [this, Nat.add_mul_mod_self_left]

/-! ## Theorems: the house is filled -/

theorem sum_map_add (l : List α) (f g : α → Nat) :
    (l.map fun x => f x + g x).sum = (l.map f).sum + (l.map g).sum := by
  induction l with
  | nil => simp
  | cons a l ih => simp [ih]; omega

theorem sum_map_ite (l : List α) (p : α → Bool) (a : Nat) :
    (l.map fun x => if p x then a else 0).sum = a * (l.filter p).length := by
  induction l with
  | nil => simp
  | cons x l ih => by_cases h : p x = true <;> simp [h, ih, Nat.mul_add] <;> omega

/-- Whenever the procedure gives an answer, it hands out exactly the house: under the Rada's rule (the pool
subtracts the guaranteed seats) the seats add up to `house`; under the literal council text they add up to `house`
plus one seat for every passing party. -/
theorem finish_total (P : Params) (cs : List Calc) (ss : List Seats) (h : finish P cs = .ok ss) :
    (ss.map Seats.total).sum =
      P.house + (if P.poolMinusGuaranteed then 0 else P.guaranteed * (cs.filter Calc.pass).length) := by
  unfold finish at h
  dsimp only at h
  cases hp : P.poolMinusGuaranteed <;> simp only [hp, ite_true, ite_false, Bool.false_eq_true] at h ⊢ <;>
  · split at h
    · contradiction
    rename_i hover
    split at h
    · contradiction
    split at h
    · contradiction
    rename_i hwin
    split at h
    · contradiction
    injection h with h
    subst h
    simp only [List.map_map, Function.comp_def, Seats.total]
    rw [sum_map_add, sum_map_add, sum_map_add, sum_map_add, sum_map_ite, sum_map_ite]
    have hw : ((cs.map Calc.won).sum) = (cs.map Calc.regional).sum + (cs.map Calc.passedOn).sum := by
      unfold Calc.won; exact sum_map_add cs _ _
    simp only [Decidable.not_not] at hwin
    rw [hwin]
    omega

theorem allocate_total (P : Params) (ps : List Party) (ss : List Seats) (h : allocate P ps = .ok ss)
    (hP : P.poolMinusGuaranteed = true) : (ss.map Seats.total).sum = P.house := by
  unfold allocate at h
  cases hc : calcs P ps with
  | error e => rw [hc] at h; cases h
  | ok cs =>
    rw [hc] at h
    have := finish_total P cs ss h
    simp [hP] at this
    exact this

/-! ## Theorems: the quota rule -/

/-- Lower quota: with the floored quota `t / m` (ст. 183 ч. 4), a party's whole quotas are at least its exact share
`v * m / t` of the pool rounded down. -/
theorem lower_quota (v t m : Nat) (hq : 0 < t / m) : v * m / t ≤ v / (t / m) := by
  have hm : 0 < m := by
    cases m with
    | zero => simp at hq
    | succ m => exact Nat.succ_pos m
  have hle : t / m * m ≤ t := Nat.div_mul_le_self t m
  calc v * m / t ≤ v * m / (t / m * m) := Nat.div_le_div_left hle (Nat.mul_pos hq hm)
    _ = v / (t / m) := Nat.mul_div_mul_right v (t / m) hm

/-- The whole quotas of the passing parties never exceed the pool when the quota is at least the pool: only tiny
elections (quota below the number of seats) can reach `Gap.overAllocated` under `.returnVotes`. -/
theorem add_div_le (a b q : Nat) : a / q + b / q ≤ (a + b) / q := by
  cases q with
  | zero => simp
  | succ q =>
    rw [Nat.le_div_iff_mul_le (Nat.succ_pos q), Nat.add_mul]
    exact Nat.add_le_add (Nat.div_mul_le_self a _) (Nat.div_mul_le_self b _)

/-- The whole quotas of the passing parties never exceed the pool `m` when the quota is at least `m`: only tiny
elections (quota below the number of seats) can reach `Gap.overAllocated` under `.returnVotes`. -/
theorem floors_fit (vs : List Nat) (m : Nat) (hm0 : 0 < m) (hm : m ≤ vs.sum / m) :
    (vs.map (· / (vs.sum / m))).sum ≤ m := by
  have hsum : ∀ (l : List Nat) (q : Nat), (l.map (· / q)).sum ≤ l.sum / q := by
    intro l q
    induction l with
    | nil => simp
    | cons a l ih =>
      simp only [List.map_cons, List.sum_cons]
      exact Nat.le_trans (Nat.add_le_add_left ih _) (add_div_le a l.sum q)
  refine Nat.le_trans (hsum vs _) ?_
  have hq : 0 < vs.sum / m := by omega
  -- vs.sum < (q + 1) * m <= q * m + q = (m + 1) * q
  have h1 : vs.sum < vs.sum / m * m + m := Nat.lt_div_mul_add hm0
  have h2 : vs.sum < (m + 1) * (vs.sum / m) := by
    rw [Nat.add_mul, Nat.one_mul]
    have : vs.sum / m * m = m * (vs.sum / m) := Nat.mul_comm _ _
    omega
  have := (Nat.div_lt_iff_lt_mul hq).2 h2
  omega

/-! ## Theorems: concrete elections (evaluated by the kernel) -/

/-- The quota rule against the Code's own quota holds by construction (whole quotas plus at most one seat), and the
lower quota against the exact share holds always (`lower_quota`). The upper quota against the exact share can
fail because ст. 183 ч. 4 floors the quota: a 10-seat council, votes 4, 2, 34. All three pass (2 of 40 is exactly
5 percent). The pool is 7, the quota 40 / 7 = 5 instead of 5.71, so the third party's whole quotas are 6 and it wins
the last remainder seat on the votes tie-break: 7 proportional seats (under the reading that subtracts the guaranteed seats) against an exact share of 5.95 (upper quota 6). -/
theorem upper_quota_fails :
    totals (council 10) [pv 4, pv 2, pv 34] = .ok [1, 1, 8] ∧ quota (council 10) [pv 4, pv 2, pv 34] = 5 ∧
    34 * 7 / 40 + 1 < 8 - 1 := by decide +kernel

/-- Against the whole house the guaranteed nine seats break proportionality on purpose: with 95 and 5 percent the
small party takes 31 of 450 seats, where its exact share is 22.5. -/
theorem guarantee_overrepresents :
    totals parliament [pv 9500000, pv 500000] = .ok [419, 31] ∧ 500000 * 450 / 10000000 + 1 < 31 := by
  decide +kernel

/-- Alabama paradox (a council, since the Rada's 450 is fixed by the Constitution): with the same votes 28, 15, 5, a
7-seat council gives the third party 2 seats and an 8-seat council gives it 1. -/
theorem alabama_paradox :
    totals (council 7) [pv 28, pv 15, pv 5] = .ok [3, 2, 2] ∧
    totals (council 8) [pv 28, pv 15, pv 5] = .ok [4, 3, 1] := by decide +kernel

/-- Population paradox in the Rada: every party gains votes and the third grows faster than the first (by 0.20
against 0.17 percent), yet the third loses a seat to the first. -/
theorem population_paradox :
    totals parliament [pv 607859, pv 792973, pv 883364] = .ok [121, 156, 173] ∧
    totals parliament [pv 608889, pv 798442, pv 885163] = .ok [122, 156, 172] ∧
    1799 * 607859 > 1030 * 883364 := by decide +kernel

/-- "до чотирьох знаків після коми": the quota is 22 400 and the first two parties' remainders are 8736 and 8737,
0.390000 and 0.390045. To four places both are 0.3900 (truncated or rounded), so the tie-break by votes gives the
seat to the first party, though the second's remainder is larger by one vote. Compared exactly (nine places) the
second party gets it. -/
theorem four_places_decide :
    quota parliament [pv 4376736, pv 2069537, pv 3029290] = 22400 ∧
    4376736 % 22400 = 8736 ∧ 2069537 % 22400 = 8737 ∧
    totals parliament [pv 4376736, pv 2069537, pv 3029290] = .ok [205, 101, 144] ∧
    totals { parliament with digits := 9 } [pv 4376736, pv 2069537, pv 3029290] = .ok [204, 102, 144] := by
  decide +kernel

/-- A tie the Code does not resolve: two parties with the same votes have the same remainder, and one remainder seat
is left for them. ст. 186 ч. 5 breaks equal remainders by votes only; one vote more settles it either way. -/
theorem unresolved_tie :
    totals parliament [pv 1887398, pv 1887398, pv 2633863] = .error (.tie [0, 1, 2]) ∧
    totals parliament [pv 1887398, pv 1887399, pv 2633863] = .ok [133, 134, 183] ∧
    totals parliament [pv 1887399, pv 1887398, pv 2633863] = .ok [134, 133, 183] := by decide +kernel

/-- Cases the procedure does not cover. 21 equal parties: none reaches 5 percent and the quota has no divisor the
Code defines. No votes at all: every party "passes" (0 is 5 percent of 0) and the quota is 0. Fewer votes than
seats: the quota is 0. A tiny electorate with a quota below the pool: whole quotas alone exceed the house. -/
theorem uncovered :
    totals parliament (List.replicate 21 (pv 100)) = .error .noPartyPasses ∧
    passes 0 0 = true ∧ totals parliament [pv 0, pv 0] = .error .zeroQuota ∧
    totals parliament [pv 100, pv 100] = .error .zeroQuota ∧
    totals parliament [pv 500] = .error .overAllocated := by decide +kernel

/-- A regional list with only 10 candidates and 5 000 000 votes: under `.returnVotes` the party ends level with a
party holding the same votes in one region (`regions_irrelevant`). Under `.alsoKeepSeats` (ст. 185 ч. 4 read as
keeping the uncovered seats while ст. 184 ч. 7 also sends their votes on) the whole quotas exceed the house. -/
theorem exhausted_list_readings :
    totals parliament [{ regions := [(5000000, 10)] }, pv 5000000] = .ok [225, 225] ∧
    totals { parliament with exhausted := .alsoKeepSeats } [{ regions := [(5000000, 10)] }, pv 5000000] =
      .error .overAllocated ∧
    totals { parliament with exhausted := .alsoKeepSeats } [{ regions := [(1000000, 40)] }, pv 5000000,
      pv 3000000] = .error .overAllocated := by decide +kernel

/-- Fewer candidates than seats: a party entitled to 16 national seats (9 guaranteed and 7 quotas) with 5 national
candidates left. The Code moves seats from an exhausted regional list to the national list (ст. 185 ч. 4) but says
nothing when the national list runs out. -/
theorem national_list_short :
    allocate parliament [{ regions := [(1000000, 40)], natList := some 5 }, pv 5000000, pv 3000000] =
      .error (.listShort 0 16 5) := by decide +kernel

/-- The council pool, literal ст. 260 ч. 1 against the Rada's ст. 186 ч. 2. With votes 700 and 700 for a 10-seat
council: the consistent reading gives 5 and 5; the literal one gives 6 and 6, a 12-seat council (`finish_total`
in general: the house plus one seat per passing party). With votes 4000, 3000, 2000 the literal reading needs
4 remainder seats for 3 parties. -/
theorem council_pool_readings :
    totals (council 10) [pv 700, pv 700] = .ok [5, 5] ∧
    totals (councilLiteral 10) [pv 700, pv 700] = .ok [6, 6] ∧
    totals (council 10) [pv 4000, pv 3000, pv 2000] = .ok [4, 3, 3] ∧
    totals (councilLiteral 10) [pv 4000, pv 3000, pv 2000] = .error (.tooManyExtras 4 3) := by decide +kernel

/-- The protocol's two-decimal percentage and the threshold disagree: 4996 of 100 000 votes is 4.996 percent,
printed 5.00 if rounded half up, yet the party fails, since ст. 256 ч. 3 decides on the raw sums. -/
theorem printed_five_fails :
    pctHundredths 100000 4996 = 500 ∧ passes 100000 4996 = false ∧ passes 100000 5000 = true := by decide

/-- ст. 185 ч. 2: with a quota of 100, 25 votes is "дорівнює ... 25 відсотків" and moves up, 24 does not; equal votes
keep the party's order (candidates 3 and 5 at 25 votes each). -/
theorem open_list :
    topped 100 25 = true ∧ topped 100 24 = false ∧
    openListOrder 100 [(1, 30), (2, 10), (3, 25), (4, 40), (5, 25)] = [4, 1, 3, 5, 2] ∧
    openListOrder 100 [(1, 30), (2, 24), (3, 10)] = [1, 2, 3] := by decide

end UaLaw.Rules.Election
