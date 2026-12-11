import UaLaw.Acts.L5664

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про захист людини від впливу іонізуючого випромінювання". -/
namespace UaLaw.Refs.L5664
open UaLaw

/-- References from L5664 to L5664 that resolve (chunk 0). -/
def ok_L5664_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 12, tgt := { art := ⟨6, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L5664_0_resolve : allResolve L5664.act ok_L5664_0 = true := by decide +kernel

end UaLaw.Refs.L5664
