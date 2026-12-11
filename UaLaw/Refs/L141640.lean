import UaLaw.Acts.L141640

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Державну спеціальну службу транспорту". -/
namespace UaLaw.Refs.L141640
open UaLaw

/-- References from L141640 to L141640 that resolve (chunk 0). -/
def ok_L141640_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 23, tgt := { art := ⟨5, 0⟩, part := ⟨10, 0⟩ } }
]

theorem ok_L141640_0_resolve : allResolve L141640.act ok_L141640_0 = true := by decide +kernel

end UaLaw.Refs.L141640
