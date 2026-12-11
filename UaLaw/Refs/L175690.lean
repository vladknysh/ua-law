import UaLaw.Acts.L175690
import UaLaw.Acts.SK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про основи соціального захисту бездомних осіб і безпритульних дітей". -/
namespace UaLaw.Refs.L175690
open UaLaw

/-- References from L175690 to SK that resolve (chunk 0). -/
def ok_SK_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 10, tgt := { art := ⟨177, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 11, tgt := { art := ⟨177, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 13, tgt := { art := ⟨177, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_SK_0_resolve : allResolve SK.act ok_SK_0 = true := by decide +kernel

/-- References from L175690 to L175690 that resolve (chunk 0). -/
def ok_L175690_0 : List Ref := [
  { src := ⟨15, 0⟩, line := 7, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 9, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 4, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L175690_0_resolve : allResolve L175690.act ok_L175690_0 = true := by decide +kernel

end UaLaw.Refs.L175690
