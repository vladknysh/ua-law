import UaLaw.Acts.L528394

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про використання доменних імен у спеціальному публічному домені .gov.ua". -/
namespace UaLaw.Refs.L528394
open UaLaw

/-- References from L528394 to L528394 that resolve (chunk 0). -/
def ok_L528394_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 27, tgt := { art := ⟨8, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨5, 0⟩, line := 32, tgt := { art := ⟨8, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨5, 0⟩, line := 32, tgt := { art := ⟨8, 0⟩, part := ⟨10, 0⟩ } }
]

theorem ok_L528394_0_resolve : allResolve L528394.act ok_L528394_0 = true := by decide +kernel

end UaLaw.Refs.L528394
