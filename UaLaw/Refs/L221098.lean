import UaLaw.Acts.L221098

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про статус депутата Верховної Ради Автономної Республіки Крим". -/
namespace UaLaw.Refs.L221098
open UaLaw

/-- References from L221098 to L221098 that resolve (chunk 0). -/
def ok_L221098_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨4, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 7, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 0⟩, line := 5, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L221098_0_resolve : allResolve L221098.act ok_L221098_0 = true := by decide +kernel

end UaLaw.Refs.L221098
