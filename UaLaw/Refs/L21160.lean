import UaLaw.Acts.L21160

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про дорожній рух". -/
namespace UaLaw.Refs.L21160
open UaLaw

/-- References from L21160 to L21160 that resolve (chunk 0). -/
def ok_L21160_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 32, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 1⟩, line := 5, tgt := { art := ⟨26, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 1⟩, line := 7, tgt := { art := ⟨26, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 1⟩, line := 8, tgt := { art := ⟨26, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 1⟩, line := 10, tgt := { art := ⟨26, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨35, 0⟩, line := 19, tgt := { art := ⟨35, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨52, 2⟩, line := 4, tgt := { art := ⟨52, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨53, 1⟩, line := 4, tgt := { art := ⟨53, 1⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L21160_0_resolve : allResolve L21160.act ok_L21160_0 = true := by decide +kernel

end UaLaw.Refs.L21160
