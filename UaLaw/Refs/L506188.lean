import UaLaw.Acts.L506188

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про обмеження обігу пластикових пакетів на території України". -/
namespace UaLaw.Refs.L506188
open UaLaw

/-- References from L506188 to L506188 that resolve (chunk 0). -/
def ok_L506188_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 12, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 17, tgt := { art := ⟨6, 0⟩, part := ⟨7, 0⟩ } }
]

theorem ok_L506188_0_resolve : allResolve L506188.act ok_L506188_0 = true := by decide +kernel

end UaLaw.Refs.L506188
