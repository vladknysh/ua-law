import UaLaw.Acts.L20466

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про основні засади соціального захисту ветеранів праці та інших громадян похилого віку в Україні". -/
namespace UaLaw.Refs.L20466
open UaLaw

/-- References from L20466 to L20466 that resolve (chunk 0). -/
def ok_L20466_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 37, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 37, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 37, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨9, 0⟩, line := 37, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨21, 0⟩, line := 4, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L20466_0_resolve : allResolve L20466.act ok_L20466_0 = true := by decide +kernel

end UaLaw.Refs.L20466
