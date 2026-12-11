import UaLaw.Acts.L432256
import UaLaw.Acts.KZpP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про тимчасові заходи на період проведення антитерористичної операції". -/
namespace UaLaw.Refs.L432256
open UaLaw

/-- References from L432256 to L432256 that resolve (chunk 0). -/
def ok_L432256_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 6, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 6, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 3⟩, line := 5, tgt := { art := ⟨9, 3⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L432256_0_resolve : allResolve L432256.act ok_L432256_0 = true := by decide +kernel

/-- References from L432256 to KZpP that resolve (chunk 0). -/
def ok_KZpP_0 : List Ref := [
  { src := ⟨5, 1⟩, line := 8, tgt := { art := ⟨36, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } }
]

theorem ok_KZpP_0_resolve : allResolve KZpP.act ok_KZpP_0 = true := by decide +kernel

end UaLaw.Refs.L432256
