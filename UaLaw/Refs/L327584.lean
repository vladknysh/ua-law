import UaLaw.Acts.L327584
import UaLaw.Acts.L466159

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державну реєстрацію актів цивільного стану". -/
namespace UaLaw.Refs.L327584
open UaLaw

/-- References from L327584 to L466159 that resolve (chunk 0). -/
def ok_L466159_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 24, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨11, 0⟩, line := 24, tgt := { art := ⟨14, 0⟩ } }
]

theorem ok_L466159_0_resolve : allResolve L466159.act ok_L466159_0 = true := by decide +kernel

/-- References from L327584 to L327584 that resolve (chunk 0). -/
def ok_L327584_0 : List Ref := [
  { src := ⟨17, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 7, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 4, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L327584_0_resolve : allResolve L327584.act ok_L327584_0 = true := by decide +kernel

end UaLaw.Refs.L327584
