import UaLaw.Acts.L462254
import UaLaw.Acts.L442237

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про заходи, спрямовані на врегулювання заборгованості теплопостачальних та теплогенеруючих організацій та підприємств централізованого водопостачання і водовідведення". -/
namespace UaLaw.Refs.L462254
open UaLaw

/-- References from L462254 to L462254 that resolve (chunk 0). -/
def ok_L462254_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨3, 0⟩, line := 32, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 12, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 12, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 8, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 10, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L462254_0_resolve : allResolve L462254.act ok_L462254_0 = true := by decide +kernel

/-- References from L462254 to L442237 that resolve (chunk 0). -/
def ok_L442237_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩ } }
]

theorem ok_L442237_0_resolve : allResolve L442237.act ok_L442237_0 = true := by decide +kernel

end UaLaw.Refs.L462254
