import UaLaw.Acts.L541064

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про правовий і соціальний захист осіб, постраждалих від сексуального насильства, пов'язаного із збройною агресією Російської Федерації проти України, та надання їм невідкладних проміжних репарацій". -/
namespace UaLaw.Refs.L541064
open UaLaw

/-- References from L541064 to L541064 that resolve (chunk 0). -/
def ok_L541064_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 13, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L541064_0_resolve : allResolve L541064.act ok_L541064_0 = true := by decide +kernel

end UaLaw.Refs.L541064
