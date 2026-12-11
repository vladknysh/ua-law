import UaLaw.Acts.L5663

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Основи законодавства України про загальнообов'язкове державне соціальне страхування". -/
namespace UaLaw.Refs.L5663
open UaLaw

/-- References from L5663 to L5663 that resolve (chunk 0). -/
def ok_L5663_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 11, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 6, tgt := { art := ⟨25, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨28, 0⟩, line := 5, tgt := { art := ⟨28, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L5663_0_resolve : allResolve L5663.act ok_L5663_0 = true := by decide +kernel

end UaLaw.Refs.L5663
