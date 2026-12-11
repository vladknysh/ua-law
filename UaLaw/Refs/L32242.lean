import UaLaw.Acts.L32242

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про обов'язковий примірник документів". -/
namespace UaLaw.Refs.L32242
open UaLaw

/-- References from L32242 to L32242 that resolve (chunk 0). -/
def ok_L32242_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨8, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨8, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨8, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨8, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨8, 0⟩, line := 24, tgt := { art := ⟨8, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 26, tgt := { art := ⟨8, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 27, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L32242_0_resolve : allResolve L32242.act ok_L32242_0 = true := by decide +kernel

end UaLaw.Refs.L32242
