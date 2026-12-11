import UaLaw.Acts.L505622

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про основні засади молодіжної політики". -/
namespace UaLaw.Refs.L505622
open UaLaw

/-- References from L505622 to L505622 that resolve (chunk 0). -/
def ok_L505622_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨7, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 14, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨7, 0⟩, line := 16, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 7, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 7, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨24, 0⟩, line := 8, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩, point := some ⟨4, 0⟩ } }
]

theorem ok_L505622_0_resolve : allResolve L505622.act ok_L505622_0 = true := by decide +kernel

end UaLaw.Refs.L505622
