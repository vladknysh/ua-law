import UaLaw.Acts.L73988

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державну соціальну допомогу особам з інвалідністю з дитинства та дітям з інвалідністю". -/
namespace UaLaw.Refs.L73988
open UaLaw

/-- References from L73988 to L73988 that resolve (chunk 0). -/
def ok_L73988_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 25, tgt := { art := ⟨3, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L73988_0_resolve : allResolve L73988.act ok_L73988_0 = true := by decide +kernel

end UaLaw.Refs.L73988
