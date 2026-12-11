import UaLaw.Acts.L87106

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про оцінку майна, майнових прав та професійну оціночну діяльність в Україні". -/
namespace UaLaw.Refs.L87106
open UaLaw

/-- References from L87106 to L87106 that resolve (chunk 0). -/
def ok_L87106_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨3, 0⟩, line := 10, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨4, 0⟩, line := 10, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 11, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨15, 0⟩, line := 24, tgt := { art := ⟨15, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨15, 0⟩, line := 24, tgt := { art := ⟨15, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨15, 0⟩, line := 26, tgt := { art := ⟨15, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨15, 0⟩, line := 26, tgt := { art := ⟨15, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨15, 0⟩, line := 30, tgt := { art := ⟨15, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨16, 0⟩, line := 5, tgt := { art := ⟨16, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨18, 0⟩, line := 12, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨18, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨18, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨19, 0⟩, line := 7, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨20, 0⟩, line := 9, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 9, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 11, tgt := { art := ⟨20, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨20, 0⟩, line := 13, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨20, 0⟩, line := 15, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨21, 0⟩, line := 9, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨21, 0⟩, line := 12, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 13, tgt := { art := ⟨12, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨21, 0⟩, line := 15, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 13, tgt := { art := ⟨15, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨22, 0⟩, line := 14, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨27, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L87106_0_resolve : allResolve L87106.act ok_L87106_0 = true := by decide +kernel

end UaLaw.Refs.L87106
