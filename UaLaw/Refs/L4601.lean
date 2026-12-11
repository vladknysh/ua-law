import UaLaw.Acts.L4601

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державну охорону органів державної влади України та посадових осіб". -/
namespace UaLaw.Refs.L4601
open UaLaw

/-- References from L4601 to L4601 that resolve (chunk 0). -/
def ok_L4601_0 : List Ref := [
  { src := ⟨16, 2⟩, line := 5, tgt := { art := ⟨16, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 8, tgt := { art := ⟨18, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 8, tgt := { art := ⟨18, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 8, tgt := { art := ⟨18, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨20, 0⟩, line := 8, tgt := { art := ⟨18, 0⟩, point := some ⟨5, 0⟩ } }
]

theorem ok_L4601_0_resolve : allResolve L4601.act ok_L4601_0 = true := by decide +kernel

end UaLaw.Refs.L4601
