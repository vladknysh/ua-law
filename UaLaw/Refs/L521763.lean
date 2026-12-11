import UaLaw.Acts.L521763

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Національну програму інформатизації". -/
namespace UaLaw.Refs.L521763
open UaLaw

/-- References from L521763 to L521763 that resolve (chunk 0). -/
def ok_L521763_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨11, 0⟩, line := 7, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨12, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩ } }
]

theorem ok_L521763_0_resolve : allResolve L521763.act ok_L521763_0 = true := by decide +kernel

end UaLaw.Refs.L521763
