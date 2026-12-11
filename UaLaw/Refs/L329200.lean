import UaLaw.Acts.L329200
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про землі енергетики та правовий режим спеціальних зон енергетичних об'єктів". -/
namespace UaLaw.Refs.L329200
open UaLaw

/-- References from L329200 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨5, 1⟩, line := 3, tgt := { art := ⟨17, 2⟩ } },
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

/-- References from L329200 to L329200 that resolve (chunk 0). -/
def ok_L329200_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨17, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L329200_0_resolve : allResolve L329200.act ok_L329200_0 = true := by decide +kernel

end UaLaw.Refs.L329200
