import UaLaw.Acts.L20487

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про охорону прав на знаки для товарів і послуг". -/
namespace UaLaw.Refs.L20487
open UaLaw

/-- References from L20487 to L20487 that resolve (chunk 0). -/
def ok_L20487_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 9, tgt := { art := ⟨18, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 11, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨6, 0⟩, line := 49, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 51, tgt := { art := ⟨6, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨10, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨10, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨10, 0⟩, line := 33, tgt := { art := ⟨10, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨10, 0⟩, line := 43, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 44, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨10, 0⟩, line := 48, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 53, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 54, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨10, 0⟩, line := 56, tgt := { art := ⟨7, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 57, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨10, 0⟩, line := 60, tgt := { art := ⟨10, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨10, 0⟩, line := 63, tgt := { art := ⟨10, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 67, tgt := { art := ⟨15, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 67, tgt := { art := ⟨10, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 71, tgt := { art := ⟨10, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨10, 0⟩, line := 73, tgt := { art := ⟨10, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨15, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨15, 0⟩, line := 11, tgt := { art := ⟨15, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 14, tgt := { art := ⟨15, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 17, tgt := { art := ⟨15, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 19, tgt := { art := ⟨15, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 26, tgt := { art := ⟨15, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨20, 0⟩, line := 5, tgt := { art := ⟨16, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨22, 0⟩, line := 3, tgt := { art := ⟨18, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 3, tgt := { art := ⟨18, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 4, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L20487_0_resolve : allResolve L20487.act ok_L20487_0 = true := by decide +kernel

end UaLaw.Refs.L20487
