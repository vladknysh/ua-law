import UaLaw.Acts.L55253

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про загальнообов'язкове державне соціальне страхування на випадок безробіття". -/
namespace UaLaw.Refs.L55253
open UaLaw

/-- References from L55253 to L55253 that resolve (chunk 0). -/
def ok_L55253_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨6, 0⟩, line := 11, tgt := { art := ⟨7, 1⟩ } },
  { src := ⟨7, 1⟩, line := 10, tgt := { art := ⟨7, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨16, 0⟩, line := 13, tgt := { art := ⟨7, 1⟩ } },
  { src := ⟨16, 0⟩, line := 15, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 22, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨16, 0⟩, line := 22, tgt := { art := ⟨7, 1⟩ } },
  { src := ⟨17, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨17, 0⟩, line := 12, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 15, tgt := { art := ⟨7, 1⟩ } },
  { src := ⟨22, 0⟩, line := 17, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 17, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 26, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 37, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 37, tgt := { art := ⟨22, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 37, tgt := { art := ⟨22, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 44, tgt := { art := ⟨23, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 19, tgt := { art := ⟨22, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨23, 0⟩, line := 21, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 21, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨23, 0⟩, line := 22, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 22, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨35, 0⟩, line := 17, tgt := { art := ⟨35, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨35, 0⟩, line := 19, tgt := { art := ⟨35, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L55253_0_resolve : allResolve L55253.act ok_L55253_0 = true := by decide +kernel

end UaLaw.Refs.L55253
