import UaLaw.Acts.L20375

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про фізичну культуру і спорт". -/
namespace UaLaw.Refs.L20375
open UaLaw

/-- References from L20375 to L20375 that resolve (chunk 0). -/
def ok_L20375_0 : List Ref := [
  { src := ⟨21, 1⟩, line := 4, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨21, 2⟩, line := 4, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨30, 0⟩, line := 7, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨30, 0⟩, line := 8, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨45, 0⟩, line := 17, tgt := { art := ⟨45, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨45, 0⟩, line := 17, tgt := { art := ⟨45, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨45, 0⟩, line := 19, tgt := { art := ⟨45, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨45, 0⟩, line := 19, tgt := { art := ⟨45, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨51, 1⟩, line := 11, tgt := { art := ⟨51, 1⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L20375_0_resolve : allResolve L20375.act ok_L20375_0 = true := by decide +kernel

end UaLaw.Refs.L20375
