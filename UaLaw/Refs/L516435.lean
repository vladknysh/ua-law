import UaLaw.Acts.L516435

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про заборону пропаганди російського нацистського тоталітарного режиму, збройної агресії Російської Федерації як держави-терориста проти України, символіки воєнного вторгнення російського нацистського тоталітарного режиму в Україну". -/
namespace UaLaw.Refs.L516435
open UaLaw

/-- References from L516435 to L516435 that resolve (chunk 0). -/
def ok_L516435_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 11, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨2, 0⟩, line := 17, tgt := { art := ⟨2, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L516435_0_resolve : allResolve L516435.act ok_L516435_0 = true := by decide +kernel

end UaLaw.Refs.L516435
