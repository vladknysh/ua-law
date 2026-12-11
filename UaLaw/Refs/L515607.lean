import UaLaw.Acts.L515607

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про дерадянізацію законодавства України". -/
namespace UaLaw.Refs.L515607
open UaLaw

/-- References from L515607 to L515607 that resolve (chunk 0). -/
def ok_L515607_0 : List Ref := [
  { src := ⟨214, 0⟩, line := 4, tgt := { art := ⟨214, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L515607_0_resolve : allResolve L515607.act ok_L515607_0 = true := by decide +kernel

/-- References from L515607 to L515607 that provably fail, each with its fault. -/
def broken_L515607 : List (Ref × Fault) := [
  ({ src := ⟨216, 0⟩, line := 18, tgt := { art := ⟨216, 0⟩, part := ⟨4, 0⟩ } }, .noPart)
]

theorem broken_L515607_fail : allFail L515607.act broken_L515607 = true := by decide +kernel

end UaLaw.Refs.L515607
