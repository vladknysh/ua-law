import UaLaw.Acts.L17773

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про органи і служби у справах дітей та спеціальні установи для дітей". -/
namespace UaLaw.Refs.L17773
open UaLaw

/-- References from L17773 to L17773 that resolve (chunk 0). -/
def ok_L17773_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 27, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 27, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 15, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L17773_0_resolve : allResolve L17773.act ok_L17773_0 = true := by decide +kernel

end UaLaw.Refs.L17773
