import UaLaw.Acts.L21165
import UaLaw.Acts.MK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про карантин рослин". -/
namespace UaLaw.Refs.L21165
open UaLaw

/-- References from L21165 to L21165 that resolve (chunk 0). -/
def ok_L21165_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 29, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨12, 0⟩, line := 11, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨26, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨29, 0⟩, line := 15, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨39, 0⟩, line := 22, tgt := { art := ⟨41, 0⟩ } },
  { src := ⟨39, 0⟩, line := 28, tgt := { art := ⟨41, 0⟩ } },
  { src := ⟨40, 0⟩, line := 3, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨40, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨43, 0⟩, line := 6, tgt := { art := ⟨41, 0⟩ } },
  { src := ⟨45, 0⟩, line := 3, tgt := { art := ⟨39, 0⟩ } },
  { src := ⟨45, 0⟩, line := 3, tgt := { art := ⟨40, 0⟩ } },
  { src := ⟨45, 0⟩, line := 3, tgt := { art := ⟨41, 0⟩ } },
  { src := ⟨46, 0⟩, line := 20, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨47, 0⟩, line := 8, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨50, 0⟩, line := 4, tgt := { art := ⟨49, 0⟩ } }
]

theorem ok_L21165_0_resolve : allResolve L21165.act ok_L21165_0 = true := by decide +kernel

/-- References from L21165 to MK that resolve (chunk 0). -/
def ok_MK_0 : List Ref := [
  { src := ⟨45, 1⟩, line := 5, tgt := { art := ⟨319, 0⟩ } }
]

theorem ok_MK_0_resolve : allResolve MK.act ok_MK_0 = true := by decide +kernel

end UaLaw.Refs.L21165
