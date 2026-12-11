import UaLaw.Acts.L542551

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про систему охорони психічного здоров'я в Україні". -/
namespace UaLaw.Refs.L542551
open UaLaw

/-- References from L542551 to L542551 that resolve (chunk 0). -/
def ok_L542551_0 : List Ref := [
  { src := ⟨31, 0⟩, line := 11, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨39, 0⟩, line := 7, tgt := { art := ⟨39, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨39, 0⟩, line := 8, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L542551_0_resolve : allResolve L542551.act ok_L542551_0 = true := by decide +kernel

end UaLaw.Refs.L542551
