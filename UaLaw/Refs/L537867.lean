import UaLaw.Acts.L537867

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про захист конституційного ладу у сфері діяльності релігійних організацій". -/
namespace UaLaw.Refs.L537867
open UaLaw

/-- References from L537867 to L537867 that resolve (chunk 0). -/
def ok_L537867_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 9, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨2, 0⟩, line := 10, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨2, 0⟩, line := 10, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 13, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L537867_0_resolve : allResolve L537867.act ok_L537867_0 = true := by decide +kernel

end UaLaw.Refs.L537867
