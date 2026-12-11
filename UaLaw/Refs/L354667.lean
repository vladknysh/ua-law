import UaLaw.Acts.L354667

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про ратифікацію Другого додаткового протоколу до Європейської конвенції про взаємну допомогу у кримінальних справах". -/
namespace UaLaw.Refs.L354667
open UaLaw

/-- References from L354667 to L354667 that resolve (chunk 0). -/
def ok_L354667_0 : List Ref := [
  { src := ⟨0, 0⟩, line := 23, tgt := { art := ⟨0, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L354667_0_resolve : allResolve L354667.act ok_L354667_0 = true := by decide +kernel

end UaLaw.Refs.L354667
