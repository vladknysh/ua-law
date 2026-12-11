import UaLaw.Acts.L438129

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про встановлення додаткових гарантій щодо захисту прав громадян, які проживають на територіях проведення антитерористичної операції, та обмеження відповідальності підприємств - виконавців/виробників житлово-комунальних послуг у разі несвоєчасного здійснення платежів за спожиті енергетичні ресурси". -/
namespace UaLaw.Refs.L438129
open UaLaw

/-- References from L438129 to L438129 that resolve (chunk 0). -/
def ok_L438129_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L438129_0_resolve : allResolve L438129.act ok_L438129_0 = true := by decide +kernel

end UaLaw.Refs.L438129
