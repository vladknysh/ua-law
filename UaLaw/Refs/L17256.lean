import UaLaw.Acts.L17256

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про оплату праці". -/
namespace UaLaw.Refs.L17256
open UaLaw

/-- References from L17256 to L17256 that resolve (chunk 0). -/
def ok_L17256_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 5, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨26, 0⟩, line := 5, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L17256_0_resolve : allResolve L17256.act ok_L17256_0 = true := by decide +kernel

end UaLaw.Refs.L17256
