import UaLaw.Acts.L531656

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про мінімальні запаси нафти та нафтопродуктів". -/
namespace UaLaw.Refs.L531656
open UaLaw

/-- References from L531656 to L531656 that resolve (chunk 0). -/
def ok_L531656_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 11, tgt := { art := ⟨8, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨11, 0⟩, line := 12, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨13, 0⟩, line := 5, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 10, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨15, 0⟩, line := 10, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨16, 0⟩, line := 9, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 12, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨18, 0⟩, line := 19, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 21, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L531656_0_resolve : allResolve L531656.act ok_L531656_0 = true := by decide +kernel

end UaLaw.Refs.L531656
