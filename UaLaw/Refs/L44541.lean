import UaLaw.Acts.L44541

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Гірничий закон України". -/
namespace UaLaw.Refs.L44541
open UaLaw

/-- References from L44541 to L44541 that resolve (chunk 0). -/
def ok_L44541_0 : List Ref := [
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨43, 0⟩, line := 21, tgt := { art := ⟨43, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨46, 0⟩, line := 15, tgt := { art := ⟨46, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨46, 0⟩, line := 15, tgt := { art := ⟨46, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L44541_0_resolve : allResolve L44541.act ok_L44541_0 = true := by decide +kernel

end UaLaw.Refs.L44541
