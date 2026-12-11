import UaLaw.Acts.L274964
import UaLaw.Acts.L23172

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про першочергові заходи щодо запобігання негативним наслідкам фінансової кризи та про внесення змін до деяких законодавчих актів України". -/
namespace UaLaw.Refs.L274964
open UaLaw

/-- References from L274964 to L274964 that resolve (chunk 0). -/
def ok_L274964_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L274964_0_resolve : allResolve L274964.act ok_L274964_0 = true := by decide +kernel

/-- References from L274964 to L23172 that resolve (chunk 0). -/
def ok_L23172_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 13, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L23172_0_resolve : allResolve L23172.act ok_L23172_0 = true := by decide +kernel

end UaLaw.Refs.L274964
