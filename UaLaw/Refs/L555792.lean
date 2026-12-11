import UaLaw.Acts.L555792
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про забезпечення прав і свобод внутрішньо переміщених осіб". -/
namespace UaLaw.Refs.L555792
open UaLaw

/-- References from L555792 to L555792 that resolve (chunk 0). -/
def ok_L555792_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 9, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 14, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 18, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 16, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 22, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 4, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 5, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 5, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 7, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 9, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 9, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 9, tgt := { art := ⟨20, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨20, 0⟩, line := 9, tgt := { art := ⟨20, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨20, 0⟩, line := 10, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 10, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 10, tgt := { art := ⟨20, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨20, 0⟩, line := 10, tgt := { art := ⟨20, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨20, 0⟩, line := 12, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨28, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨28, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨28, 0⟩, line := 14, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨28, 0⟩, line := 16, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨29, 0⟩, line := 14, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨29, 0⟩, line := 15, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨29, 0⟩, line := 16, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L555792_0_resolve : allResolve L555792.act ok_L555792_0 = true := by decide +kernel

/-- References from L555792 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 17, tgt := { art := ⟨436, 2⟩ } },
  { src := ⟨10, 0⟩, line := 10, tgt := { art := ⟨436, 2⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.L555792
