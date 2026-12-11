import UaLaw.Acts.L20402

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державний захист працівників суду і правоохоронних органів". -/
namespace UaLaw.Refs.L20402
open UaLaw

/-- References from L20402 to L20402 that resolve (chunk 0). -/
def ok_L20402_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 9, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 22, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 25, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨16, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 12, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 8, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨21, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨21, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩ } }
]

theorem ok_L20402_0_resolve : allResolve L20402.act ok_L20402_0 = true := by decide +kernel

end UaLaw.Refs.L20402
