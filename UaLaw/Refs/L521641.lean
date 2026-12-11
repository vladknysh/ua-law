import UaLaw.Acts.L521641
import UaLaw.Acts.L151999

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про зупинення дії та вихід з Конвенції про правову допомогу і правові відносини у цивільних, сімейних та кримінальних справах та Протоколу до Конвенції про правову допомогу і правові відносини у цивільних, сімейних та кримінальних справах від 22 січня 1993 року". -/
namespace UaLaw.Refs.L521641
open UaLaw

/-- References from L521641 to L151999 that resolve (chunk 0). -/
def ok_L151999_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩ } }
]

theorem ok_L151999_0_resolve : allResolve L151999.act ok_L151999_0 = true := by decide +kernel

end UaLaw.Refs.L521641
