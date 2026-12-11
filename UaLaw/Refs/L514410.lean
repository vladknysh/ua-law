import UaLaw.Acts.L514410

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про хмарні послуги". -/
namespace UaLaw.Refs.L514410
open UaLaw

/-- References from L514410 to L514410 that resolve (chunk 0). -/
def ok_L514410_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 24, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 10, tgt := { art := ⟨8, 0⟩ } }
]

theorem ok_L514410_0_resolve : allResolve L514410.act ok_L514410_0 = true := by decide +kernel

end UaLaw.Refs.L514410
