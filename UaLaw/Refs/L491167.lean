import UaLaw.Acts.L491167

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про засади моніторингу, звітності та верифікації викидів парникових газів". -/
namespace UaLaw.Refs.L491167
open UaLaw

/-- References from L491167 to L491167 that resolve (chunk 0). -/
def ok_L491167_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨11, 0⟩, line := 7, tgt := { art := ⟨11, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨11, 0⟩, line := 14, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨11, 0⟩, line := 25, tgt := { art := ⟨11, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨11, 0⟩, line := 31, tgt := { art := ⟨11, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L491167_0_resolve : allResolve L491167.act ok_L491167_0 = true := by decide +kernel

end UaLaw.Refs.L491167
