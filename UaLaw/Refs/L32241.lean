import UaLaw.Acts.L32241

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про місцеві державні адміністрації". -/
namespace UaLaw.Refs.L32241
open UaLaw

/-- References from L32241 to L32241 that resolve (chunk 0). -/
def ok_L32241_0 : List Ref := [
  { src := ⟨28, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨46, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨46, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨46, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨46, 0⟩, line := 5, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨46, 0⟩, line := 7, tgt := { art := ⟨10, 0⟩ } }
]

theorem ok_L32241_0_resolve : allResolve L32241.act ok_L32241_0 = true := by decide +kernel

end UaLaw.Refs.L32241
