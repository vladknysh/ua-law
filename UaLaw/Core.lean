/-!
# Core model of a Ukrainian act's structure

An act is a list of articles. Each article knows its number (`Стаття 111-1` is `⟨111, 1⟩`),
whether it was repealed (`{Статтю … виключено …}`), and its parts (частини) with their points (пункти).

Generated modules (`UaLaw/Acts/*.lean`) define one `Act` per code or law, and
`UaLaw/Refs/*.lean` prove facts about the cross-references found in the text:
every reference in `ok` resolves, and every reference in `broken` provably does not.
-/
namespace UaLaw

/-- Article or point number: `111-1` is `⟨111, 1⟩`, plain `40` is `⟨40, 0⟩`. -/
structure No where
  n : Nat
  s : Nat := 0
  deriving DecidableEq, Repr

/-- A part (частина) of an article, by its number (`2-1.` is `⟨2, 1⟩`). `points` are the numbers of its пункти, in text order. -/
structure Part where
  no : No
  excluded : Bool := false
  points : List No := []
  /-- Points repealed by a note ("{Пункт 4 … виключено …}"). -/
  gone : List No := []
  deriving DecidableEq, Repr

structure Art where
  no : No
  excluded : Bool := false
  parts : List Part := []
  deriving DecidableEq, Repr

abbrev Act := List Art

/-- What a reference points at. `part = ⟨0, 0⟩` means the whole article, `point = none` means no point named. -/
structure Target where
  art : No
  part : No := ⟨0, 0⟩
  point : Option No := none
  deriving DecidableEq, Repr

/-- A reference found in the text: where it sits (article and line of the source file) and what it names. -/
structure Ref where
  src : No
  line : Nat
  tgt : Target
  deriving DecidableEq, Repr

/-- Why a reference fails. `none` means it resolves. -/
inductive Fault where
  | noArticle
  | articleRepealed
  | noPart
  | partRepealed
  | noPoint
  | pointRepealed
  deriving DecidableEq, Repr

def Part.hasPoint (p : Part) (x : No) : Bool := p.points.contains x

/-- Why point `x` is missing from the parts searched: repealed by a note, or never there. -/
def pointFault (ps : List Part) (x : No) : Fault :=
  if ps.any (·.gone.contains x) then .pointRepealed else .noPoint

/-- Resolve a target against an act. A point with no part named may sit in any part. -/
def check (act : Act) (t : Target) : Option Fault :=
  match act.find? (·.no == t.art) with
  | none => some .noArticle
  | some a =>
    if a.excluded then some .articleRepealed
    else if t.part == ⟨0, 0⟩ then
      match t.point with
      | none => none
      -- Older laws call numbered paragraphs "пункти": "пунктом 6 цієї статті" is paragraph "6.".
      | some x => if a.parts.any (·.hasPoint x) || a.parts.any (fun p => p.no == x && !p.excluded) then none
        else some (pointFault a.parts x)
    else
      match a.parts.find? (·.no == t.part) with
      | none => some .noPart
      | some p =>
        if p.excluded then some .partRepealed
        else match t.point with
          | none => none
          | some x => if p.hasPoint x then none else some (pointFault [p] x)

/-- Every reference in the list resolves. -/
def allResolve (act : Act) (rs : List Ref) : Bool := rs.all (check act ·.tgt |>.isNone)

/-- Every reference fails with exactly the fault recorded beside it. -/
def allFail (act : Act) (rs : List (Ref × Fault)) : Bool := rs.all fun (r, f) => check act r.tgt == some f

/-- Numbering fault inside one part: the same point number appears twice. -/
def Part.dupPoints (p : Part) : Bool := p.points.length != p.points.eraseDups.length

end UaLaw
