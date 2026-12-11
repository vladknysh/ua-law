import UaLaw.Acts.L13174

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про захист від недобросовісної конкуренції". -/
namespace UaLaw.Refs.L13174
open UaLaw

/-- References from L13174 to L13174 that resolve (chunk 0). -/
def ok_L13174_0 : List Ref := [
  { src := ⟨21, 0⟩, line := 4, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨25, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L13174_0_resolve : allResolve L13174.act ok_L13174_0 = true := by decide +kernel

end UaLaw.Refs.L13174
