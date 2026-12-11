import UaLaw.Acts.L191341
import UaLaw.Acts.L466159
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про доступ до судових рішень". -/
namespace UaLaw.Refs.L191341
open UaLaw

/-- References from L191341 to L466159 that resolve (chunk 0). -/
def ok_L466159_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 10, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨3, 0⟩, line := 10, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩, point := some ⟨9, 0⟩ } }
]

theorem ok_L466159_0_resolve : allResolve L466159.act ok_L466159_0 = true := by decide +kernel

/-- References from L191341 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 12, tgt := { art := ⟨369, 0⟩ } },
  { src := ⟨3, 0⟩, line := 12, tgt := { art := ⟨369, 2⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

/-- References from L191341 to L191341 that resolve (chunk 0). -/
def ok_L191341_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨4, 0⟩, line := 10, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨9, 0⟩, line := 19, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L191341_0_resolve : allResolve L191341.act ok_L191341_0 = true := by decide +kernel

end UaLaw.Refs.L191341
