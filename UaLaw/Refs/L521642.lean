import UaLaw.Acts.L521642

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про зняття застережень України до Конвенції про боротьбу з незаконним захопленням повітряних суден та Конвенції про боротьбу з незаконними актами, спрямованими проти безпеки цивільної авіації". -/
namespace UaLaw.Refs.L521642
open UaLaw

/-- References from L521642 to L521642 that resolve (chunk 0). -/
def ok_L521642_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L521642_0_resolve : allResolve L521642.act ok_L521642_0 = true := by decide +kernel

end UaLaw.Refs.L521642
