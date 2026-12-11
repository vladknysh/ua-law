import UaLaw.Acts.L374811

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості утворення акціонерного товариства залізничного транспорту загального користування". -/
namespace UaLaw.Refs.L374811
open UaLaw

/-- References from L374811 to L374811 that resolve (chunk 0). -/
def ok_L374811_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 9, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L374811_0_resolve : allResolve L374811.act ok_L374811_0 = true := by decide +kernel

end UaLaw.Refs.L374811
