import UaLaw.Acts.L234658

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про основні засади державного нагляду (контролю) у сфері господарської діяльності". -/
namespace UaLaw.Refs.L234658
open UaLaw

/-- References from L234658 to L234658 that resolve (chunk 0). -/
def ok_L234658_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 14, tgt := { art := ⟨2, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨2, 0⟩, line := 16, tgt := { art := ⟨2, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨6, 0⟩, line := 24, tgt := { art := ⟨2, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 12, tgt := { art := ⟨6, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩, part := ⟨9, 0⟩ } }
]

theorem ok_L234658_0_resolve : allResolve L234658.act ok_L234658_0 = true := by decide +kernel

end UaLaw.Refs.L234658
