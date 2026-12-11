import UaLaw.Acts.L182959
import UaLaw.Acts.L12889

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про автомобільні дороги". -/
namespace UaLaw.Refs.L182959
open UaLaw

/-- References from L182959 to L182959 that resolve (chunk 0). -/
def ok_L182959_0 : List Ref := [
  { src := ⟨37, 0⟩, line := 5, tgt := { art := ⟨37, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨37, 0⟩, line := 7, tgt := { art := ⟨37, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L182959_0_resolve : allResolve L182959.act ok_L182959_0 = true := by decide +kernel

/-- References from L182959 to L12889 that resolve (chunk 0). -/
def ok_L12889_0 : List Ref := [
  { src := ⟨38, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩ } }
]

theorem ok_L12889_0_resolve : allResolve L12889.act ok_L12889_0 = true := by decide +kernel

end UaLaw.Refs.L182959
