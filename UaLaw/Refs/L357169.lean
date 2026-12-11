import UaLaw.Acts.L357169

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості забезпечення громадського порядку та громадської безпеки у зв'язку з підготовкою та проведенням футбольних матчів". -/
namespace UaLaw.Refs.L357169
open UaLaw

/-- References from L357169 to L357169 that resolve (chunk 0). -/
def ok_L357169_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 10, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨22, 0⟩, line := 3, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨22, 0⟩, line := 12, tgt := { art := ⟨22, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L357169_0_resolve : allResolve L357169.act ok_L357169_0 = true := by decide +kernel

end UaLaw.Refs.L357169
