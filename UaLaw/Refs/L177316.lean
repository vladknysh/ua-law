import UaLaw.Acts.L177316

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про організацію формування та обігу кредитних історій". -/
namespace UaLaw.Refs.L177316
open UaLaw

/-- References from L177316 to L177316 that resolve (chunk 0). -/
def ok_L177316_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 7, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 8, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨15, 0⟩, line := 15, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 15, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 16, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 17, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } }
]

theorem ok_L177316_0_resolve : allResolve L177316.act ok_L177316_0 = true := by decide +kernel

end UaLaw.Refs.L177316
