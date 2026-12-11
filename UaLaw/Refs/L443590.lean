import UaLaw.Acts.L443590

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості здійснення права власності у багатоквартирному будинку". -/
namespace UaLaw.Refs.L443590
open UaLaw

/-- References from L443590 to L443590 that resolve (chunk 0). -/
def ok_L443590_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 29, tgt := { art := ⟨10, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨10, 0⟩, line := 29, tgt := { art := ⟨10, 0⟩, part := ⟨14, 0⟩ } },
  { src := ⟨10, 0⟩, line := 35, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 36, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 39, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 42, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 43, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 46, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 61, tgt := { art := ⟨10, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨10, 0⟩, line := 61, tgt := { art := ⟨10, 0⟩, part := ⟨14, 0⟩ } },
  { src := ⟨10, 0⟩, line := 83, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 83, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 22, tgt := { art := ⟨11, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L443590_0_resolve : allResolve L443590.act ok_L443590_0 = true := by decide +kernel

end UaLaw.Refs.L443590
