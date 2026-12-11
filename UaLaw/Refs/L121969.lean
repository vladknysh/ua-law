import UaLaw.Acts.L121969
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про боротьбу з тероризмом". -/
namespace UaLaw.Refs.L121969
open UaLaw

/-- References from L121969 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 5, tgt := { art := ⟨258, 0⟩ } },
  { src := ⟨24, 0⟩, line := 10, tgt := { art := ⟨258, 0⟩ } },
  { src := ⟨24, 0⟩, line := 10, tgt := { art := ⟨258, 1⟩ } },
  { src := ⟨24, 0⟩, line := 10, tgt := { art := ⟨258, 2⟩ } },
  { src := ⟨24, 0⟩, line := 10, tgt := { art := ⟨258, 3⟩ } },
  { src := ⟨24, 0⟩, line := 10, tgt := { art := ⟨258, 4⟩ } },
  { src := ⟨24, 0⟩, line := 10, tgt := { art := ⟨258, 5⟩ } },
  { src := ⟨24, 0⟩, line := 10, tgt := { art := ⟨258, 6⟩ } },
  { src := ⟨24, 0⟩, line := 11, tgt := { art := ⟨258, 0⟩ } },
  { src := ⟨24, 0⟩, line := 11, tgt := { art := ⟨258, 1⟩ } },
  { src := ⟨24, 0⟩, line := 11, tgt := { art := ⟨258, 2⟩ } },
  { src := ⟨24, 0⟩, line := 11, tgt := { art := ⟨258, 3⟩ } },
  { src := ⟨24, 0⟩, line := 11, tgt := { art := ⟨258, 4⟩ } },
  { src := ⟨24, 0⟩, line := 11, tgt := { art := ⟨258, 5⟩ } },
  { src := ⟨24, 0⟩, line := 11, tgt := { art := ⟨258, 6⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

/-- References from L121969 to L121969 that resolve (chunk 0). -/
def ok_L121969_0 : List Ref := [
  { src := ⟨11, 2⟩, line := 5, tgt := { art := ⟨11, 1⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 4, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨24, 0⟩, line := 15, tgt := { art := ⟨24, 0⟩, part := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨24, 0⟩, line := 16, tgt := { art := ⟨24, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨24, 0⟩, line := 16, tgt := { art := ⟨24, 0⟩, part := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨29, 0⟩, line := 4, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L121969_0_resolve : allResolve L121969.act ok_L121969_0 = true := by decide +kernel

end UaLaw.Refs.L121969
