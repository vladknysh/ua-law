import UaLaw.Acts.L54677

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про мисливське господарство та полювання". -/
namespace UaLaw.Refs.L54677
open UaLaw

/-- References from L54677 to L54677 that resolve (chunk 0). -/
def ok_L54677_0 : List Ref := [
  { src := ⟨20, 0⟩, line := 5, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨20, 0⟩, line := 52, tgt := { art := ⟨20, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 52, tgt := { art := ⟨20, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 52, tgt := { art := ⟨20, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨20, 0⟩, line := 52, tgt := { art := ⟨20, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨20, 0⟩, line := 52, tgt := { art := ⟨20, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨20, 0⟩, line := 52, tgt := { art := ⟨20, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨20, 0⟩, line := 52, tgt := { art := ⟨20, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨20, 0⟩, line := 52, tgt := { art := ⟨20, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨23, 0⟩, line := 12, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 13, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 5, tgt := { art := ⟨32, 0⟩ } },
  { src := ⟨25, 0⟩, line := 5, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨31, 0⟩, line := 4, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨39, 0⟩, line := 24, tgt := { art := ⟨39, 0⟩, point := some ⟨15, 0⟩ } }
]

theorem ok_L54677_0_resolve : allResolve L54677.act ok_L54677_0 = true := by decide +kernel

end UaLaw.Refs.L54677
