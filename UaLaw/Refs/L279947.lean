import UaLaw.Acts.L279947
import UaLaw.Acts.TsK
import UaLaw.Acts.ZhK
import UaLaw.Acts.KUpAP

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

/-- References from L279947 to ZhK that resolve (chunk 0). -/
def ok_ZhK_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 42, tgt := { art := ⟨9, 0⟩ } }
]

theorem ok_ZhK_0_resolve : allResolve ZhK.act ok_ZhK_0 = true := by decide +kernel

/-- References from L279947 to KUpAP that resolve (chunk 0). -/
def ok_KUpAP_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 45, tgt := { art := ⟨96, 0⟩ } }
]

theorem ok_KUpAP_0_resolve : allResolve KUpAP.act ok_KUpAP_0 = true := by decide +kernel

end UaLaw.Refs.L279947
