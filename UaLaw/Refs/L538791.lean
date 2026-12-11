import UaLaw.Acts.L538791
import UaLaw.Acts.L36237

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
  { src := ⟨40, 0⟩, line := 10, tgt := { art := ⟨36, 0⟩ } },
  { src := ⟨43, 0⟩, line := 3, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨43, 0⟩, line := 4, tgt := { art := ⟨43, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨47, 0⟩, line := 33, tgt := { art := ⟨47, 0⟩, part := ⟨15, 0⟩ } },
  { src := ⟨53, 0⟩, line := 14, tgt := { art := ⟨53, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨55, 0⟩, line := 3, tgt := { art := ⟨51, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨55, 0⟩, line := 11, tgt := { art := ⟨55, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨55, 0⟩, line := 13, tgt := { art := ⟨55, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨56, 0⟩, line := 4, tgt := { art := ⟨56, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨62, 0⟩, line := 20, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨62, 0⟩, line := 22, tgt := { art := ⟨55, 0⟩ } },
  { src := ⟨62, 0⟩, line := 22, tgt := { art := ⟨56, 0⟩ } },
  { src := ⟨62, 0⟩, line := 28, tgt := { art := ⟨29, 0⟩ } },
  { src := ⟨62, 0⟩, line := 28, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨62, 0⟩, line := 28, tgt := { art := ⟨31, 0⟩ } },
  { src := ⟨62, 0⟩, line := 28, tgt := { art := ⟨32, 0⟩ } },
  { src := ⟨62, 0⟩, line := 32, tgt := { art := ⟨62, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨62, 0⟩, line := 33, tgt := { art := ⟨62, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨62, 0⟩, line := 41, tgt := { art := ⟨62, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨62, 0⟩, line := 42, tgt := { art := ⟨62, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨63, 0⟩, line := 6, tgt := { art := ⟨63, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨63, 0⟩, line := 59, tgt := { art := ⟨63, 0⟩, part := ⟨21, 0⟩ } },
  { src := ⟨63, 0⟩, line := 63, tgt := { art := ⟨63, 0⟩, part := ⟨23, 0⟩ } }
]

theorem ok_L538791_0_resolve : allResolve L538791.act ok_L538791_0 = true := by decide +kernel

/-- References from L538791 to L36237 that resolve (chunk 0). -/
def ok_L36237_0 : List Ref := [
  { src := ⟨37, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨38, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨14, 0⟩ } },
  { src := ⟨39, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨15, 0⟩ } },
  { src := ⟨39, 0⟩, line := 12, tgt := { art := ⟨11, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨39, 0⟩, line := 12, tgt := { art := ⟨11, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨39, 0⟩, line := 12, tgt := { art := ⟨11, 0⟩, part := ⟨14, 0⟩ } },
  { src := ⟨39, 0⟩, line := 12, tgt := { art := ⟨11, 0⟩, part := ⟨15, 0⟩ } },
  { src := ⟨40, 0⟩, line := 11, tgt := { art := ⟨14, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L36237_0_resolve : allResolve L36237.act ok_L36237_0 = true := by decide +kernel

end UaLaw.Refs.L538791
