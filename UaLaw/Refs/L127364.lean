import UaLaw.Acts.L127364
import UaLaw.Acts.L75146

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про списання вартості несплачених обсягів природного газу". -/
namespace UaLaw.Refs.L127364
open UaLaw

/-- References from L127364 to L75146 that resolve (chunk 0). -/
def ok_L75146_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 14, tgt := { art := ⟨70, 0⟩ } }
]

theorem ok_L75146_0_resolve : allResolve L75146.act ok_L75146_0 = true := by decide +kernel

/-- References from L127364 to L127364 that resolve (chunk 0). -/
def ok_L127364_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 15, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨3, 0⟩, line := 15, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨3, 0⟩, line := 16, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 16, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L127364_0_resolve : allResolve L127364.act ok_L127364_0 = true := by decide +kernel

end UaLaw.Refs.L127364
