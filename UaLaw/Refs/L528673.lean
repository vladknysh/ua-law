import UaLaw.Acts.L528673
import UaLaw.Acts.L214141
import UaLaw.Acts.KZpP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про оптимізацію структури власності оператора газотранспортної системи України". -/
namespace UaLaw.Refs.L528673
open UaLaw

/-- References from L528673 to L214141 that resolve (chunk 0). -/
def ok_L214141_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 16, tgt := { art := ⟨11, 2⟩ } }
]

theorem ok_L214141_0_resolve : allResolve L214141.act ok_L214141_0 = true := by decide +kernel

/-- References from L528673 to KZpP that resolve (chunk 0). -/
def ok_KZpP_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 11, tgt := { art := ⟨36, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } }
]

theorem ok_KZpP_0_resolve : allResolve KZpP.act ok_KZpP_0 = true := by decide +kernel

/-- References from L528673 to L528673 that resolve (chunk 0). -/
def ok_L528673_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 18, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 22, tgt := { art := ⟨3, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L528673_0_resolve : allResolve L528673.act ok_L528673_0 = true := by decide +kernel

end UaLaw.Refs.L528673
