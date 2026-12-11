import UaLaw.Acts.L517311

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про антидопінгову діяльність у спорті". -/
namespace UaLaw.Refs.L517311
open UaLaw

/-- References from L517311 to L517311 that resolve (chunk 0). -/
def ok_L517311_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 19, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 19, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 19, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 19, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 19, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 19, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨6, 0⟩, line := 19, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨6, 0⟩, line := 19, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨6, 0⟩, line := 25, tgt := { art := ⟨6, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 25, tgt := { art := ⟨6, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨10, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨10, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨10, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨11, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨11, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨11, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨11, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨11, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, part := ⟨8, 0⟩, point := some ⟨8, 0⟩ } }
]

theorem ok_L517311_0_resolve : allResolve L517311.act ok_L517311_0 = true := by decide +kernel

end UaLaw.Refs.L517311
