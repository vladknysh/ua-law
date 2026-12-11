import UaLaw.Acts.L357258
import UaLaw.Acts.L343023

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про рибне господарство, промислове рибальство та охорону водних біоресурсів". -/
namespace UaLaw.Refs.L357258
open UaLaw

/-- References from L357258 to L343023 that resolve (chunk 0). -/
def ok_L343023_0 : List Ref := [
  { src := ⟨27, 2⟩, line := 25, tgt := { art := ⟨7, 0⟩ } }
]

theorem ok_L343023_0_resolve : allResolve L343023.act ok_L343023_0 = true := by decide +kernel

/-- References from L357258 to L357258 that resolve (chunk 0). -/
def ok_L357258_0 : List Ref := [
  { src := ⟨35, 1⟩, line := 4, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨35, 1⟩, line := 5, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨35, 1⟩, line := 7, tgt := { art := ⟨23, 0⟩ } }
]

theorem ok_L357258_0_resolve : allResolve L357258.act ok_L357258_0 = true := by decide +kernel

end UaLaw.Refs.L357258
