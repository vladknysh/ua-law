import UaLaw.Acts.L380336

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про присвоєння юридичним особам та об'єктам права власності імен (псевдонімів) фізичних осіб, ювілейних та святкових дат, назв і дат історичних подій". -/
namespace UaLaw.Refs.L380336
open UaLaw

/-- References from L380336 to L380336 that resolve (chunk 0). -/
def ok_L380336_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 9, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨6, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨6, 0⟩, line := 7, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 10, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L380336_0_resolve : allResolve L380336.act ok_L380336_0 = true := by decide +kernel

end UaLaw.Refs.L380336
