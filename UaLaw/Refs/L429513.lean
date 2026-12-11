import UaLaw.Acts.L429513
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державну допомогу суб'єктам господарювання". -/
namespace UaLaw.Refs.L429513
open UaLaw

/-- References from L429513 to L429513 that resolve (chunk 0). -/
def ok_L429513_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 10, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 23, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 17, tgt := { art := ⟨10, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨8, 0⟩, line := 17, tgt := { art := ⟨11, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨10, 0⟩, part := ⟨6, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨10, 0⟩, part := ⟨6, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨11, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨11, 0⟩, part := ⟨7, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨11, 0⟩, part := ⟨7, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 12, tgt := { art := ⟨10, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 12, tgt := { art := ⟨11, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨10, 0⟩, line := 12, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨11, 0⟩, line := 19, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨11, 0⟩, line := 20, tgt := { art := ⟨11, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨11, 0⟩, line := 20, tgt := { art := ⟨10, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨12, 0⟩, line := 7, tgt := { art := ⟨11, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨12, 0⟩, line := 8, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨12, 0⟩, line := 8, tgt := { art := ⟨11, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 9, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨15, 0⟩, line := 9, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨7, 0⟩ } }
]

theorem ok_L429513_0_resolve : allResolve L429513.act ok_L429513_0 = true := by decide +kernel

/-- References from L429513 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨18, 0⟩, line := 3, tgt := { art := ⟨96, 1001⟩, part := ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 3, tgt := { art := ⟨96, 1001⟩, part := ⟨2, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.L429513
