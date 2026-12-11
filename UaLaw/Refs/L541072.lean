import UaLaw.Acts.L541072

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про облік інформації про шкоду, завдану особистим немайновим правам фізичних осіб внаслідок збройної агресії Російської Федерації проти України". -/
namespace UaLaw.Refs.L541072
open UaLaw

/-- References from L541072 to L541072 that resolve (chunk 0). -/
def ok_L541072_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 12, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L541072_0_resolve : allResolve L541072.act ok_L541072_0 = true := by decide +kernel

end UaLaw.Refs.L541072
