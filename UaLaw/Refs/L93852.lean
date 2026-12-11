import UaLaw.Acts.L93852

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про цивільну відповідальність за ядерну шкоду та її фінансове забезпечення". -/
namespace UaLaw.Refs.L93852
open UaLaw

/-- References from L93852 to L93852 that resolve (chunk 0). -/
def ok_L93852_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L93852_0_resolve : allResolve L93852.act ok_L93852_0 = true := by decide +kernel

end UaLaw.Refs.L93852
