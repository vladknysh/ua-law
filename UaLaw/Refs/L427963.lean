import UaLaw.Acts.L427963

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про стандартизацію". -/
namespace UaLaw.Refs.L427963
open UaLaw

/-- References from L427963 to L427963 that resolve (chunk 0). -/
def ok_L427963_0 : List Ref := [
  { src := ⟨17, 0⟩, line := 11, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 4, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 8, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L427963_0_resolve : allResolve L427963.act ok_L427963_0 = true := by decide +kernel

end UaLaw.Refs.L427963
