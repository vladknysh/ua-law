import UaLaw.Acts.L279947
import UaLaw.Acts.TsK
import UaLaw.Acts.L20722

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про запобігання впливу світової фінансової кризи на розвиток будівельної галузі та житлового будівництва". -/
namespace UaLaw.Refs.L279947
open UaLaw

/-- References from L279947 to L279947 that resolve (chunk 0). -/
def ok_L279947_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L279947_0_resolve : allResolve L279947.act ok_L279947_0 = true := by decide +kernel

/-- References from L279947 to TsK that resolve (chunk 0). -/
def ok_TsK_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 14, tgt := { art := ⟨625, 0⟩ } }
]

theorem ok_TsK_0_resolve : allResolve TsK.act ok_TsK_0 = true := by decide +kernel

/-- References from L279947 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨10, 1⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

end UaLaw.Refs.L279947
