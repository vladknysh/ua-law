import UaLaw.Acts.L23259
import UaLaw.Acts.L42967

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про охорону навколишнього природного середовища". -/
namespace UaLaw.Refs.L23259
open UaLaw

/-- References from L23259 to L23259 that resolve (chunk 0). -/
def ok_L23259_0 : List Ref := [
  { src := ⟨20, 2⟩, line := 50, tgt := { art := ⟨20, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 3⟩, line := 16, tgt := { art := ⟨20, 3⟩, part := ⟨1, 0⟩ } },
  { src := ⟨31, 1⟩, line := 10, tgt := { art := ⟨31, 1⟩, part := ⟨8, 0⟩ } }
]

theorem ok_L23259_0_resolve : allResolve L23259.act ok_L23259_0 = true := by decide +kernel

/-- References from L23259 to L42967 that resolve (chunk 0). -/
def ok_L42967_0 : List Ref := [
  { src := ⟨69, 0⟩, line := 7, tgt := { art := ⟨29, 0⟩ } }
]

theorem ok_L42967_0_resolve : allResolve L42967.act ok_L42967_0 = true := by decide +kernel

end UaLaw.Refs.L23259
