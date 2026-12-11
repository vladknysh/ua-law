import UaLaw.Acts.L355560
import UaLaw.Acts.L443590

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про забезпечення комерційного обліку природного газу". -/
namespace UaLaw.Refs.L355560
open UaLaw

/-- References from L355560 to L443590 that resolve (chunk 0). -/
def ok_L443590_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 10, tgt := { art := ⟨10, 0⟩ } }
]

theorem ok_L443590_0_resolve : allResolve L443590.act ok_L443590_0 = true := by decide +kernel

/-- References from L355560 to L355560 that resolve (chunk 0). -/
def ok_L355560_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 29, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 29, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } }
]

theorem ok_L355560_0_resolve : allResolve L355560.act ok_L355560_0 = true := by decide +kernel

end UaLaw.Refs.L355560
