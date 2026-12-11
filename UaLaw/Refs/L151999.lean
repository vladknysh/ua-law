import UaLaw.Acts.L151999

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про міжнародні договори України". -/
namespace UaLaw.Refs.L151999
open UaLaw

/-- References from L151999 to L151999 that resolve (chunk 0). -/
def ok_L151999_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 17, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 7, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 23, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 30, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 30, tgt := { art := ⟨4, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 37, tgt := { art := ⟨9, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 8, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 14, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 18, tgt := { art := ⟨12, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 20, tgt := { art := ⟨12, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨12, 0⟩, line := 20, tgt := { art := ⟨4, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨12, 0⟩, line := 22, tgt := { art := ⟨12, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 8, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 8, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 6, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨24, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨24, 0⟩, line := 9, tgt := { art := ⟨24, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 3, tgt := { art := ⟨21, 0⟩ } }
]

theorem ok_L151999_0_resolve : allResolve L151999.act ok_L151999_0 = true := by decide +kernel

end UaLaw.Refs.L151999
