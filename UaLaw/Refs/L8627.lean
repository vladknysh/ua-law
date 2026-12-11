import UaLaw.Acts.L8627

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державне регулювання імпорту сільськогосподарської продукції". -/
namespace UaLaw.Refs.L8627
open UaLaw

/-- References from L8627 to L8627 that resolve (chunk 0). -/
def ok_L8627_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨1, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨1, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨2, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L8627_0_resolve : allResolve L8627.act ok_L8627_0 = true := by decide +kernel

end UaLaw.Refs.L8627
