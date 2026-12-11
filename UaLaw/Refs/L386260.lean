import UaLaw.Acts.L386260

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про адміністративні послуги". -/
namespace UaLaw.Refs.L386260
open UaLaw

/-- References from L386260 to L386260 that resolve (chunk 0). -/
def ok_L386260_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 15, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 40, tgt := { art := ⟨12, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨13, 0⟩, line := 23, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨16, 0⟩, line := 13, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L386260_0_resolve : allResolve L386260.act ok_L386260_0 = true := by decide +kernel

end UaLaw.Refs.L386260
