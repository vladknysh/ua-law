import UaLaw.Acts.L221162

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про науковий парк "Київська політехніка"". -/
namespace UaLaw.Refs.L221162
open UaLaw

/-- References from L221162 to L221162 that resolve (chunk 0). -/
def ok_L221162_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 11, tgt := { art := ⟨6, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨6, 0⟩, line := 14, tgt := { art := ⟨6, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨6, 0⟩, line := 15, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 15, tgt := { art := ⟨6, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 15, tgt := { art := ⟨6, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 15, tgt := { art := ⟨6, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨6, 0⟩, line := 15, tgt := { art := ⟨6, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨6, 0⟩, line := 15, tgt := { art := ⟨6, 0⟩, part := ⟨8, 0⟩ } }
]

theorem ok_L221162_0_resolve : allResolve L221162.act ok_L221162_0 = true := by decide +kernel

end UaLaw.Refs.L221162
