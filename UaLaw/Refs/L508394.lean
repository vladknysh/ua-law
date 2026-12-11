import UaLaw.Acts.L508394

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про заходи, спрямовані на подолання кризових явищ та забезпечення фінансової стабільності на ринку природного газу". -/
namespace UaLaw.Refs.L508394
open UaLaw

/-- References from L508394 to L508394 that resolve (chunk 0). -/
def ok_L508394_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 31, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 50, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨3, 0⟩, line := 50, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 13, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 17, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 24, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 24, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 26, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 26, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 11, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L508394_0_resolve : allResolve L508394.act ok_L508394_0 = true := by decide +kernel

end UaLaw.Refs.L508394
