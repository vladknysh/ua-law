import UaLaw.Acts.L197138
import UaLaw.Acts.L93853

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про захист тварин від жорстокого поводження". -/
namespace UaLaw.Refs.L197138
open UaLaw

/-- References from L197138 to L197138 that resolve (chunk 0). -/
def ok_L197138_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 25, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 20, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 18, tgt := { art := ⟨25, 0⟩, part := ⟨10, 0⟩ } }
]

theorem ok_L197138_0_resolve : allResolve L197138.act ok_L197138_0 = true := by decide +kernel

/-- References from L197138 to L93853 that resolve (chunk 0). -/
def ok_L93853_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨32, 0⟩ } }
]

theorem ok_L93853_0_resolve : allResolve L93853.act ok_L93853_0 = true := by decide +kernel

end UaLaw.Refs.L197138
