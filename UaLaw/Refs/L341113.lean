import UaLaw.Acts.L341113
import UaLaw.Acts.L132587

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про прискорений перегляд регуляторних актів, прийнятих органами та посадовими особами місцевого самоврядування". -/
namespace UaLaw.Refs.L341113
open UaLaw

/-- References from L341113 to L132587 that resolve (chunk 0). -/
def ok_L132587_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L132587_0_resolve : allResolve L132587.act ok_L132587_0 = true := by decide +kernel

/-- References from L341113 to L341113 that resolve (chunk 0). -/
def ok_L341113_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 7, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 17, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 19, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 20, tgt := { art := ⟨8, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L341113_0_resolve : allResolve L341113.act ok_L341113_0 = true := by decide +kernel

end UaLaw.Refs.L341113
