import UaLaw.Acts.L489231

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про матеріальну відповідальність військовослужбовців та прирівняних до них осіб за шкоду, завдану державі". -/
namespace UaLaw.Refs.L489231
open UaLaw

/-- References from L489231 to L489231 that resolve (chunk 0). -/
def ok_L489231_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨8, 0⟩, line := 8, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 5, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨13, 0⟩, line := 7, tgt := { art := ⟨11, 0⟩ } }
]

theorem ok_L489231_0_resolve : allResolve L489231.act ok_L489231_0 = true := by decide +kernel

end UaLaw.Refs.L489231
