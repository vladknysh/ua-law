import UaLaw.Acts.L93853
import UaLaw.Acts.L23259

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про тваринний світ". -/
namespace UaLaw.Refs.L93853
open UaLaw

/-- References from L93853 to L93853 that resolve (chunk 0). -/
def ok_L93853_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 7, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 6, tgt := { art := ⟨34, 0⟩ } },
  { src := ⟨35, 0⟩, line := 4, tgt := { art := ⟨19, 0⟩ } }
]

theorem ok_L93853_0_resolve : allResolve L93853.act ok_L93853_0 = true := by decide +kernel

/-- References from L93853 to L23259 that resolve (chunk 0). -/
def ok_L23259_0 : List Ref := [
  { src := ⟨45, 0⟩, line := 6, tgt := { art := ⟨42, 0⟩ } }
]

theorem ok_L23259_0_resolve : allResolve L23259.act ok_L23259_0 = true := by decide +kernel

end UaLaw.Refs.L93853
