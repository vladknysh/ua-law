import UaLaw.Acts.L476370
import UaLaw.Acts.L467859

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про основні принципи та вимоги до органічного виробництва, обігу та маркування органічної продукції". -/
namespace UaLaw.Refs.L476370
open UaLaw

/-- References from L476370 to L476370 that resolve (chunk 0). -/
def ok_L476370_0 : List Ref := [
  { src := ⟨29, 0⟩, line := 8, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L476370_0_resolve : allResolve L476370.act ok_L476370_0 = true := by decide +kernel

/-- References from L476370 to L467859 that resolve (chunk 0). -/
def ok_L467859_0 : List Ref := [
  { src := ⟨41, 0⟩, line := 3, tgt := { art := ⟨66, 0⟩ } }
]

theorem ok_L467859_0_resolve : allResolve L467859.act ok_L467859_0 = true := by decide +kernel

end UaLaw.Refs.L476370
