import UaLaw.Acts.L376425

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про розвиток та державну підтримку малого і середнього підприємництва в Україні". -/
namespace UaLaw.Refs.L376425
open UaLaw

/-- References from L376425 to L376425 that resolve (chunk 0). -/
def ok_L376425_0 : List Ref := [
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 7, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨18, 0⟩, line := 11, tgt := { art := ⟨18, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L376425_0_resolve : allResolve L376425.act ok_L376425_0 = true := by decide +kernel

end UaLaw.Refs.L376425
