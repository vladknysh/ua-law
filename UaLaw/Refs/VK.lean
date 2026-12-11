import UaLaw.Acts.VK

set_option maxRecDepth 100000

/-! Cross-references found in Водний кодекс України. -/
namespace UaLaw.Refs.VK
open UaLaw

/-- References from VK to VK that resolve (chunk 0). -/
def ok_VK_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 11, tgt := { art := ⟨47, 0⟩, part := 0 } },
  { src := ⟨10, 0⟩, line := 6, tgt := { art := ⟨47, 0⟩, part := 0 } },
  { src := ⟨45, 0⟩, line := 7, tgt := { art := ⟨47, 0⟩, part := 0 } },
  { src := ⟨49, 0⟩, line := 8, tgt := { art := ⟨49, 0⟩, part := 2 } },
  { src := ⟨49, 0⟩, line := 14, tgt := { art := ⟨49, 0⟩, part := 6 } },
  { src := ⟨49, 0⟩, line := 14, tgt := { art := ⟨49, 0⟩, part := 6 } },
  { src := ⟨49, 0⟩, line := 16, tgt := { art := ⟨49, 0⟩, part := 2 } },
  { src := ⟨49, 0⟩, line := 21, tgt := { art := ⟨49, 0⟩, part := 2 } },
  { src := ⟨49, 0⟩, line := 33, tgt := { art := ⟨55, 0⟩, part := 0 } },
  { src := ⟨49, 0⟩, line := 38, tgt := { art := ⟨49, 0⟩, part := 6 } },
  { src := ⟨64, 0⟩, line := 5, tgt := { art := ⟨45, 0⟩, part := 0 } },
  { src := ⟨88, 0⟩, line := 12, tgt := { art := ⟨88, 0⟩, part := 2 } },
  { src := ⟨102, 0⟩, line := 3, tgt := { art := ⟨67, 0⟩, part := 0 } }
]

theorem ok_VK_0_resolve : allResolve VK.act ok_VK_0 = true := by decide +kernel

end UaLaw.Refs.VK
