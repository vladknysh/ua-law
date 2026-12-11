import UaLaw.Acts.L197599

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про виконання рішень та застосування практики Європейського суду з прав людини". -/
namespace UaLaw.Refs.L197599
open UaLaw

/-- References from L197599 to L197599 that resolve (chunk 0). -/
def ok_L197599_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 11, tgt := { art := ⟨8, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨11, 0⟩, line := 8, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨15, 0⟩, line := 11, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨19, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 7, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L197599_0_resolve : allResolve L197599.act ok_L197599_0 = true := by decide +kernel

end UaLaw.Refs.L197599
