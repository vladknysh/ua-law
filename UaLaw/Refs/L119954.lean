import UaLaw.Acts.L119954

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державний контроль за міжнародними передачами товарів військового призначення та подвійного використання". -/
namespace UaLaw.Refs.L119954
open UaLaw

/-- References from L119954 to L119954 that resolve (chunk 0). -/
def ok_L119954_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 40, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 14, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 16, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 4, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 24, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨16, 0⟩, line := 27, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 5, tgt := { art := ⟨18, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨19, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨19, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨22, 0⟩, line := 3, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨23, 0⟩, line := 4, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨24, 0⟩, line := 16, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨25, 0⟩, line := 4, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨25, 0⟩, line := 10, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨25, 0⟩, line := 12, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨25, 0⟩, line := 14, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨25, 0⟩, line := 16, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨25, 0⟩, line := 18, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨25, 0⟩, line := 22, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨25, 0⟩, line := 26, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨26, 0⟩, line := 3, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨26, 0⟩, line := 4, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨26, 0⟩, line := 4, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 5, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨30, 0⟩, line := 5, tgt := { art := ⟨30, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L119954_0_resolve : allResolve L119954.act ok_L119954_0 = true := by decide +kernel

end UaLaw.Refs.L119954
