import UaLaw.Acts.L56034
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державні нагороди України". -/
namespace UaLaw.Refs.L56034
open UaLaw

/-- References from L56034 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨258, 0⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨258, 1⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨258, 2⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨258, 3⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨258, 4⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨258, 5⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨260, 0⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨261, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

/-- References from L56034 to L56034 that resolve (chunk 0). -/
def ok_L56034_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 6, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 7, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } }
]

theorem ok_L56034_0_resolve : allResolve L56034.act ok_L56034_0 = true := by decide +kernel

end UaLaw.Refs.L56034
