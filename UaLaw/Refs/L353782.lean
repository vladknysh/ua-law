import UaLaw.Acts.L353782

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Перелік документів дозвільного характеру у сфері господарської діяльності". -/
namespace UaLaw.Refs.L353782
open UaLaw

/-- References from L353782 to L353782 that resolve (chunk 0). -/
def ok_L353782_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 11, tgt := { art := ⟨1, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L353782_0_resolve : allResolve L353782.act ok_L353782_0 = true := by decide +kernel

end UaLaw.Refs.L353782
