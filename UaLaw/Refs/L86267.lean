import UaLaw.Acts.L86267

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про розвиток літакобудівної промисловості". -/
namespace UaLaw.Refs.L86267
open UaLaw

/-- References from L86267 to L86267 that resolve (chunk 0). -/
def ok_L86267_0 : List Ref := [
  { src := ⟨3, 2⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨3, 2⟩, line := 4, tgt := { art := ⟨3, 2⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L86267_0_resolve : allResolve L86267.act ok_L86267_0 = true := by decide +kernel

end UaLaw.Refs.L86267
