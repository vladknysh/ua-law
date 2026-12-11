import UaLaw.Acts.L355981

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Раду міністрів Автономної Республіки Крим". -/
namespace UaLaw.Refs.L355981
open UaLaw

/-- References from L355981 to L355981 that resolve (chunk 0). -/
def ok_L355981_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨7, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨12, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨12, 0⟩, line := 14, tgt := { art := ⟨12, 0⟩, part := ⟨5, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 14, tgt := { art := ⟨12, 0⟩, part := ⟨5, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 14, tgt := { art := ⟨12, 0⟩, part := ⟨5, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨13, 0⟩, line := 10, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨44, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L355981_0_resolve : allResolve L355981.act ok_L355981_0 = true := by decide +kernel

end UaLaw.Refs.L355981
