import UaLaw.Acts.L525595
import UaLaw.Acts.TsK
import UaLaw.Acts.L214141

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості припинення державних підприємств за рішенням Фонду державного майна України". -/
namespace UaLaw.Refs.L525595
open UaLaw

/-- References from L525595 to L525595 that resolve (chunk 0). -/
def ok_L525595_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 4, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨6, 0⟩, line := 24, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 10, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 12, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 13, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 13, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 13, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 14, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 16, tgt := { art := ⟨9, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨11, 0⟩, line := 20, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 23, tgt := { art := ⟨19, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨23, 0⟩, line := 4, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 6, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L525595_0_resolve : allResolve L525595.act ok_L525595_0 = true := by decide +kernel

/-- References from L525595 to TsK that resolve (chunk 0). -/
def ok_TsK_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨112, 0⟩ } }
]

theorem ok_TsK_0_resolve : allResolve TsK.act ok_TsK_0 = true := by decide +kernel

/-- References from L525595 to L214141 that resolve (chunk 0). -/
def ok_L214141_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L214141_0_resolve : allResolve L214141.act ok_L214141_0 = true := by decide +kernel

end UaLaw.Refs.L525595
