import UaLaw.Acts.L307557
import UaLaw.Acts.L345848
import UaLaw.Acts.L23331

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про будівельні норми". -/
namespace UaLaw.Refs.L307557
open UaLaw

/-- References from L307557 to L345848 that resolve (chunk 0). -/
def ok_L345848_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 11, tgt := { art := ⟨34, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨11, 0⟩, line := 8, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } }
]

theorem ok_L345848_0_resolve : allResolve L345848.act ok_L345848_0 = true := by decide +kernel

/-- References from L307557 to L23331 that resolve (chunk 0). -/
def ok_L23331_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 11, tgt := { art := ⟨12, 1⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L23331_0_resolve : allResolve L23331.act ok_L23331_0 = true := by decide +kernel

end UaLaw.Refs.L307557
