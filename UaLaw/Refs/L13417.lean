import UaLaw.Acts.L13417

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про трубопровідний транспорт". -/
namespace UaLaw.Refs.L13417
open UaLaw

/-- References from L13417 to L13417 that resolve (chunk 0). -/
def ok_L13417_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 16, tgt := { art := ⟨7, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 20, tgt := { art := ⟨7, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L13417_0_resolve : allResolve L13417.act ok_L13417_0 = true := by decide +kernel

end UaLaw.Refs.L13417
