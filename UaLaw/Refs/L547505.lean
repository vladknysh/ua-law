import UaLaw.Acts.L547505

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про ветеранське підприємництво". -/
namespace UaLaw.Refs.L547505
open UaLaw

/-- References from L547505 to L547505 that resolve (chunk 0). -/
def ok_L547505_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 9, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 9, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 6, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 10, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 11, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨7, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L547505_0_resolve : allResolve L547505.act ok_L547505_0 = true := by decide +kernel

end UaLaw.Refs.L547505
