import UaLaw.Acts.L6691

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про видобування і переробку уранових руд". -/
namespace UaLaw.Refs.L6691
open UaLaw

/-- References from L6691 to L6691 that resolve (chunk 0). -/
def ok_L6691_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩ } }
]

theorem ok_L6691_0_resolve : allResolve L6691.act ok_L6691_0 = true := by decide +kernel

end UaLaw.Refs.L6691
