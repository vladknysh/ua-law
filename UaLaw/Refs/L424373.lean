import UaLaw.Acts.L424373

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про відновлення прав осіб, депортованих за національною ознакою". -/
namespace UaLaw.Refs.L424373
open UaLaw

/-- References from L424373 to L424373 that resolve (chunk 0). -/
def ok_L424373_0 : List Ref := [
  { src := ⟨7, 1⟩, line := 4, tgt := { art := ⟨7, 1⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L424373_0_resolve : allResolve L424373.act ok_L424373_0 = true := by decide +kernel

end UaLaw.Refs.L424373
