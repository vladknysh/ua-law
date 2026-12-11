import UaLaw.Acts.L443094

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості здійснення правочинів з державним, гарантованим державою боргом та місцевим боргом і державними деривативами". -/
namespace UaLaw.Refs.L443094
open UaLaw

/-- References from L443094 to L443094 that resolve (chunk 0). -/
def ok_L443094_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨2, 1⟩ } },
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } }
]

theorem ok_L443094_0_resolve : allResolve L443094.act ok_L443094_0 = true := by decide +kernel

end UaLaw.Refs.L443094
