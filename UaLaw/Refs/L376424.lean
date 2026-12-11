import UaLaw.Acts.L376424

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про охоронну діяльність". -/
namespace UaLaw.Refs.L376424
open UaLaw

/-- References from L376424 to L376424 that resolve (chunk 0). -/
def ok_L376424_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 10, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L376424_0_resolve : allResolve L376424.act ok_L376424_0 = true := by decide +kernel

end UaLaw.Refs.L376424
