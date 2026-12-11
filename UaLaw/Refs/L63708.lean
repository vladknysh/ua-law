import UaLaw.Acts.L63708

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державну соціальну допомогу малозабезпеченим сім'ям". -/
namespace UaLaw.Refs.L63708
open UaLaw

/-- References from L63708 to L63708 that resolve (chunk 0). -/
def ok_L63708_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 7, tgt := { art := ⟨5, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L63708_0_resolve : allResolve L63708.act ok_L63708_0 = true := by decide +kernel

end UaLaw.Refs.L63708
