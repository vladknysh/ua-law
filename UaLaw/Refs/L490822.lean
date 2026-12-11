import UaLaw.Acts.L490822

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про верифікацію та моніторинг державних виплат". -/
namespace UaLaw.Refs.L490822
open UaLaw

/-- References from L490822 to L490822 that resolve (chunk 0). -/
def ok_L490822_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 7, tgt := { art := ⟨13, 0⟩ } }
]

theorem ok_L490822_0_resolve : allResolve L490822.act ok_L490822_0 = true := by decide +kernel

end UaLaw.Refs.L490822
