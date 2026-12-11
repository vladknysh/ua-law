import UaLaw.Acts.L471843

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державні фінансові гарантії медичного обслуговування населення". -/
namespace UaLaw.Refs.L471843
open UaLaw

/-- References from L471843 to L471843 that resolve (chunk 0). -/
def ok_L471843_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L471843_0_resolve : allResolve L471843.act ok_L471843_0 = true := by decide +kernel

end UaLaw.Refs.L471843
