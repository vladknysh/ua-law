import UaLaw.Acts.L43834

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про господарську діяльність у Збройних Силах України". -/
namespace UaLaw.Refs.L43834
open UaLaw

/-- References from L43834 to L43834 that resolve (chunk 0). -/
def ok_L43834_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨7, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨7, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨7, 0⟩, part := ⟨9, 0⟩ } }
]

theorem ok_L43834_0_resolve : allResolve L43834.act ok_L43834_0 = true := by decide +kernel

end UaLaw.Refs.L43834
