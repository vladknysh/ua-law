import UaLaw.Acts.L451909
import UaLaw.Acts.L451439
import UaLaw.Acts.KK
import UaLaw.Acts.TsPK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державне бюро розслідувань". -/
namespace UaLaw.Refs.L451909
open UaLaw

/-- References from L451909 to L451439 that resolve (chunk 0). -/
def ok_L451439_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L451439_0_resolve : allResolve L451439.act ok_L451439_0 = true := by decide +kernel

/-- References from L451909 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨422, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

/-- References from L451909 to L451909 that resolve (chunk 0). -/
def ok_L451909_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 19, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨11, 0⟩, line := 5, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨11, 0⟩, line := 5, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨12, 0⟩, line := 33, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 33, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨12, 0⟩, line := 42, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 26, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨13, 0⟩, line := 36, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨13, 0⟩, line := 42, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨24, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 5, tgt := { art := ⟨23, 0⟩ } }
]

theorem ok_L451909_0_resolve : allResolve L451909.act ok_L451909_0 = true := by decide +kernel

/-- References from L451909 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 28, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

end UaLaw.Refs.L451909
