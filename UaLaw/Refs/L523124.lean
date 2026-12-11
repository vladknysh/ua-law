import UaLaw.Acts.L523124

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про водовідведення та очищення стічних вод". -/
namespace UaLaw.Refs.L523124
open UaLaw

/-- References from L523124 to L523124 that resolve (chunk 0). -/
def ok_L523124_0 : List Ref := [
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨18, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 14, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L523124_0_resolve : allResolve L523124.act ok_L523124_0 = true := by decide +kernel

end UaLaw.Refs.L523124
