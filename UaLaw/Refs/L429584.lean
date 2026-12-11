import UaLaw.Acts.L429584
import UaLaw.Acts.BK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про вищу освіту". -/
namespace UaLaw.Refs.L429584
open UaLaw

/-- References from L429584 to L429584 that resolve (chunk 0). -/
def ok_L429584_0 : List Ref := [
  { src := ⟨9, 1⟩, line := 10, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 30, tgt := { art := ⟨6, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨19, 0⟩, line := 14, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨24, 0⟩, line := 38, tgt := { art := ⟨24, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨36, 0⟩, line := 30, tgt := { art := ⟨36, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨36, 0⟩, line := 30, tgt := { art := ⟨36, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨44, 0⟩, line := 19, tgt := { art := ⟨44, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨44, 0⟩, line := 21, tgt := { art := ⟨44, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L429584_0_resolve : allResolve L429584.act ok_L429584_0 = true := by decide +kernel

/-- References from L429584 to BK that resolve (chunk 0). -/
def ok_BK_0 : List Ref := [
  { src := ⟨70, 0⟩, line := 28, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨70, 0⟩, line := 28, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨27, 0⟩ } }
]

theorem ok_BK_0_resolve : allResolve BK.act ok_BK_0 = true := by decide +kernel

end UaLaw.Refs.L429584
