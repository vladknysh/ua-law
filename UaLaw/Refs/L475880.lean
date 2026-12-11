import UaLaw.Acts.L475880
import UaLaw.Acts.L445864

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Дисциплінарний статут Національної поліції України". -/
namespace UaLaw.Refs.L475880
open UaLaw

/-- References from L475880 to L445864 that resolve (chunk 0). -/
def ok_L445864_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 5, tgt := { art := ⟨18, 0⟩ } }
]

theorem ok_L445864_0_resolve : allResolve L445864.act ok_L445864_0 = true := by decide +kernel

/-- References from L475880 to L475880 that resolve (chunk 0). -/
def ok_L475880_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 9, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨19, 0⟩, line := 24, tgt := { art := ⟨19, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L475880_0_resolve : allResolve L475880.act ok_L475880_0 = true := by decide +kernel

end UaLaw.Refs.L475880
