import UaLaw.Acts.L11377

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державні гарантії відновлення заощаджень громадян України". -/
namespace UaLaw.Refs.L11377
open UaLaw

/-- References from L11377 to L11377 that resolve (chunk 0). -/
def ok_L11377_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩ } }
]

theorem ok_L11377_0_resolve : allResolve L11377.act ok_L11377_0 = true := by decide +kernel

end UaLaw.Refs.L11377
