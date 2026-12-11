import UaLaw.Acts.L538791

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про виноград, вино та продукти виноградарства". -/
namespace UaLaw.Refs.L538791
open UaLaw

/-- References from L538791 to L538791 that resolve (chunk 0). -/
def ok_L538791_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 11, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨15, 0⟩, line := 14, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 20, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 23, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 5, tgt := { art := ⟨16, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨20, 0⟩, line := 7, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨39, 0⟩, line := 3, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨39, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨40, 0⟩, line := 3, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨40, 0⟩, line := 4, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨40, 0⟩, line := 10, tgt := { art := ⟨36, 0⟩ } }
]

theorem ok_L538791_0_resolve : allResolve L538791.act ok_L538791_0 = true := by decide +kernel

end UaLaw.Refs.L538791
