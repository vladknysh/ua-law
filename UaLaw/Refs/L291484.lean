import UaLaw.Acts.L291484

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про асоціації органів місцевого самоврядування". -/
namespace UaLaw.Refs.L291484
open UaLaw

/-- References from L291484 to L291484 that resolve (chunk 0). -/
def ok_L291484_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 15, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 25, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 25, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 30, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 30, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } }
]

theorem ok_L291484_0_resolve : allResolve L291484.act ok_L291484_0 = true := by decide +kernel

end UaLaw.Refs.L291484
