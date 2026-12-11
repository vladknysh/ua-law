import UaLaw.Acts.L26791

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про регулювання товарообмінних (бартерних) операцій у галузі зовнішньоекономічної діяльності". -/
namespace UaLaw.Refs.L26791
open UaLaw

/-- References from L26791 to L26791 that resolve (chunk 0). -/
def ok_L26791_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 8, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 9, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 10, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 14, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L26791_0_resolve : allResolve L26791.act ok_L26791_0 = true := by decide +kernel

end UaLaw.Refs.L26791
