import UaLaw.Acts.L362857

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про протидію торгівлі людьми". -/
namespace UaLaw.Refs.L362857
open UaLaw

/-- References from L362857 to L362857 that resolve (chunk 0). -/
def ok_L362857_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 25, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 9, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 13, tgt := { art := ⟨15, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨16, 0⟩, line := 10, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 17, tgt := { art := ⟨16, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨20, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L362857_0_resolve : allResolve L362857.act ok_L362857_0 = true := by decide +kernel

end UaLaw.Refs.L362857
