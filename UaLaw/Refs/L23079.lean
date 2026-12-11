import UaLaw.Acts.L23079

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про протидію поширенню хвороб, зумовлених вірусом імунодефіциту людини (ВІЛ), та правовий і соціальний захист людей, які живуть з ВІЛ". -/
namespace UaLaw.Refs.L23079
open UaLaw

/-- References from L23079 to L23079 that resolve (chunk 0). -/
def ok_L23079_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 10, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨20, 0⟩, line := 5, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 6, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 7, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 9, tgt := { art := ⟨20, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L23079_0_resolve : allResolve L23079.act ok_L23079_0 = true := by decide +kernel

end UaLaw.Refs.L23079
