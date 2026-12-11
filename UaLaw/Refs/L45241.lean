import UaLaw.Acts.L45241

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про транзит вантажів". -/
namespace UaLaw.Refs.L45241
open UaLaw

/-- References from L45241 to L45241 that resolve (chunk 0). -/
def ok_L45241_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 17, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩ } }
]

theorem ok_L45241_0_resolve : allResolve L45241.act ok_L45241_0 = true := by decide +kernel

end UaLaw.Refs.L45241
