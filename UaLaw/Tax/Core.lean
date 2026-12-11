import UaLaw.Core
/-!
# Decimal-numbered acts (the Tax Code)

The Tax Code addresses provisions by path: стаття 14 → пункт 14.1 → підпункт 14.1.54 (and 14.1.54¹).
A path is a list of numbers; each article keeps the paths of its provisions, and the paths that a note
says were repealed. A reference names a path and, optionally, the parents it is "of":
"підпункт 14.1.212 пункту 14.1 статті 14" names 14.1.212, its parent 14.1 and its article 14.
-/
namespace UaLaw.Tax
open UaLaw

abbrev Path := List No

/-- One article: its number, its provisions' paths, and paths repealed by a note. -/
structure DArt where
  no : No
  paths : List Path
  gone : List Path := []
  /-- The whole article lost force ("Стаття 209. {Стаття 209 втратила чинність …}"). -/
  repealed : Bool := false
  deriving Repr

/-- A reference: the cited path, and the parent path / article it says the provision belongs to. -/
structure DRef where
  line : String
  path : Path
  parent : Option Path := none
  art : Option No := none
  deriving Repr

inductive DFault where
  | missing      -- no such provision, and no note repealing it
  | repealed     -- a note says it was repealed
  | wrongParent  -- "підпункт 215.3.4 пункту 215.4": the stated parent isn't a prefix of the path
  deriving DecidableEq, Repr

/-- Look up a path in its article (the article is the path's first number). -/
def dcheck (code : List DArt) (r : DRef) : Option DFault :=
  let parentOk := (match r.parent with | none => true | some p => p.isPrefixOf r.path)
    && (match r.art with | none => true | some a => r.path.head? == some a)
  if !parentOk then some .wrongParent
  else match r.path.head? >>= fun h => code.find? (·.no == h) with
    | none => some .missing
    | some a =>
      if a.repealed then some .repealed
      else if r.path.length == 1 || a.paths.contains r.path then none
      else if a.gone.contains r.path then some .repealed
      else some .missing

def dAllResolve (code : List DArt) (rs : List DRef) : Bool := rs.all (dcheck code · |>.isNone)
def dAllFail (code : List DArt) (rs : List (DRef × DFault)) : Bool := rs.all fun (r, f) => dcheck code r == some f

end UaLaw.Tax

/-!
## Transitional provisions (розділ XX)

Розділ XX is split into підрозділи, each a list of numbered items: "пункт 44 підрозділу 4 розділу XX".
-/
namespace UaLaw.Tax

/-- One підрозділ of розділ XX: its items, and items a note says were repealed. -/
structure Sub where
  no : No
  items : List No
  gone : List No := []
  deriving Repr

/-- "пункт 44 підрозділу 4 розділу XX" (`item = some 44`) or "підрозділ 4 розділу XX" (`item = none`). -/
structure XRef where
  line : String
  sub : No
  item : Option No := none
  deriving Repr

def xcheck (xx : List Sub) (r : XRef) : Option DFault :=
  match xx.find? (·.no == r.sub) with
  | none => some .missing
  | some s => match r.item with
    | none => none
    | some i => if s.items.contains i then none else if s.gone.contains i then some .repealed else some .missing

def xAllResolve (xx : List Sub) (rs : List XRef) : Bool := rs.all (xcheck xx · |>.isNone)
def xAllFail (xx : List Sub) (rs : List (XRef × DFault)) : Bool := rs.all fun (r, f) => xcheck xx r == some f

end UaLaw.Tax
