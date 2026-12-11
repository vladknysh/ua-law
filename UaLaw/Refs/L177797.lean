import UaLaw.Acts.L177797

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про заходи, спрямовані на забезпечення сталого функціонування підприємств паливно-енергетичного комплексу". -/
namespace UaLaw.Refs.L177797
open UaLaw

/-- References from L177797 to L177797 that resolve (chunk 0). -/
def ok_L177797_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 15, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 38, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨3, 0⟩, line := 44, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨3, 0⟩, line := 45, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨4, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨4, 0⟩, line := 16, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 33, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨10, 0⟩, line := 20, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨11, 0⟩, line := 7, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨11, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩ } }
]

theorem ok_L177797_0_resolve : allResolve L177797.act ok_L177797_0 = true := by decide +kernel

end UaLaw.Refs.L177797
