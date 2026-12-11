import UaLaw.Acts.L539240

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості продажу пакетів акцій, що належать державі у статутному капіталі банків". -/
namespace UaLaw.Refs.L539240
open UaLaw

/-- References from L539240 to L539240 that resolve (chunk 0). -/
def ok_L539240_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨5, 0⟩, line := 10, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 10, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 10, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 11, tgt := { art := ⟨6, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨5, 0⟩, line := 14, tgt := { art := ⟨6, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 16, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 23, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 26, tgt := { art := ⟨6, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨6, 0⟩, line := 27, tgt := { art := ⟨11, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨6, 0⟩, line := 29, tgt := { art := ⟨11, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨9, 0⟩, line := 10, tgt := { art := ⟨11, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨11, 0⟩, line := 22, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨11, 0⟩, line := 33, tgt := { art := ⟨6, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨11, 0⟩, line := 33, tgt := { art := ⟨6, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨17, 0⟩, line := 9, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨17, 0⟩, line := 12, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 12, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 5, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L539240_0_resolve : allResolve L539240.act ok_L539240_0 = true := by decide +kernel

end UaLaw.Refs.L539240
