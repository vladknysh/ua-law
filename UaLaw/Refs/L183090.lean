import UaLaw.Acts.L183090

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про благоустрій населених пунктів". -/
namespace UaLaw.Refs.L183090
open UaLaw

/-- References from L183090 to L183090 that resolve (chunk 0). -/
def ok_L183090_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 12, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨24, 0⟩, line := 4, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 6, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨26, 1⟩, line := 23, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨42, 0⟩, line := 12, tgt := { art := ⟨28, 0⟩ } }
]

theorem ok_L183090_0_resolve : allResolve L183090.act ok_L183090_0 = true := by decide +kernel

end UaLaw.Refs.L183090
