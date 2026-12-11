import UaLaw.Acts.L389838
import UaLaw.Acts.L466159
import UaLaw.Acts.L363592

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Єдиний державний демографічний реєстр та документи, що підтверджують громадянство України, посвідчують особу чи її спеціальний статус". -/
namespace UaLaw.Refs.L389838
open UaLaw

/-- References from L389838 to L389838 that resolve (chunk 0). -/
def ok_L389838_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 18, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 28, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 28, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 28, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨7, 0⟩, line := 28, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨7, 0⟩, line := 28, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨7, 0⟩, line := 28, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨7, 0⟩, line := 28, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨7, 0⟩, line := 28, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨7, 0⟩, line := 41, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 41, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 41, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 41, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 1⟩ } },
  { src := ⟨7, 0⟩, line := 41, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨7, 0⟩, line := 41, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 41, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 19, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 12, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 1⟩, line := 3, tgt := { art := ⟨14, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 18, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 18, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 18, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨15, 0⟩, line := 18, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨15, 0⟩, line := 18, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨16, 0⟩, line := 19, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 31, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 1⟩ } },
  { src := ⟨20, 0⟩, line := 18, tgt := { art := ⟨22, 0⟩, part := ⟨14, 0⟩ } },
  { src := ⟨20, 0⟩, line := 54, tgt := { art := ⟨27, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨21, 0⟩, line := 11, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨21, 0⟩, line := 11, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 1⟩ } },
  { src := ⟨21, 0⟩, line := 19, tgt := { art := ⟨22, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨21, 0⟩, line := 20, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 1⟩ } },
  { src := ⟨21, 0⟩, line := 21, tgt := { art := ⟨20, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 12, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 1⟩ } },
  { src := ⟨22, 0⟩, line := 12, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 12, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 1⟩ } },
  { src := ⟨22, 0⟩, line := 49, tgt := { art := ⟨21, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨22, 0⟩, line := 51, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 1⟩ } },
  { src := ⟨25, 0⟩, line := 16, tgt := { art := ⟨25, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨27, 0⟩, line := 3, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨31, 0⟩, line := 21, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨32, 0⟩, line := 21, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } }
]

theorem ok_L389838_0_resolve : allResolve L389838.act ok_L389838_0 = true := by decide +kernel

/-- References from L389838 to L466159 that resolve (chunk 0). -/
def ok_L466159_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨11, 0⟩, line := 14, tgt := { art := ⟨14, 0⟩ } }
]

theorem ok_L466159_0_resolve : allResolve L466159.act ok_L466159_0 = true := by decide +kernel

/-- References from L389838 to L363592 that resolve (chunk 0). -/
def ok_L363592_0 : List Ref := [
  { src := ⟨20, 0⟩, line := 49, tgt := { art := ⟨6, 1⟩ } },
  { src := ⟨32, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L363592_0_resolve : allResolve L363592.act ok_L363592_0 = true := by decide +kernel

end UaLaw.Refs.L389838
