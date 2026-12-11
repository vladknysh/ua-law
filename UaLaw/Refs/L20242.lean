import UaLaw.Acts.L20242
import UaLaw.Acts.KUpAP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про порядок виїзду з України і в'їзду в Україну громадян України". -/
namespace UaLaw.Refs.L20242
open UaLaw

/-- References from L20242 to L20242 that resolve (chunk 0). -/
def ok_L20242_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 10, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 6, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨6, 0⟩, line := 22, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 22, tgt := { art := ⟨6, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L20242_0_resolve : allResolve L20242.act ok_L20242_0 = true := by decide +kernel

/-- References from L20242 to KUpAP that resolve (chunk 0). -/
def ok_KUpAP_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 26, tgt := { art := ⟨184, 0⟩, part := ⟨7, 0⟩ } }
]

theorem ok_KUpAP_0_resolve : allResolve KUpAP.act ok_KUpAP_0 = true := by decide +kernel

end UaLaw.Refs.L20242
