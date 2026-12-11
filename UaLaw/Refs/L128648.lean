import UaLaw.Acts.L128648
import UaLaw.Acts.L518757

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про фінансово-кредитні механізми і управління майном при будівництві житла та операціях з нерухомістю". -/
namespace UaLaw.Refs.L128648
open UaLaw

/-- References from L128648 to L128648 that resolve (chunk 0). -/
def ok_L128648_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 15, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨10, 0⟩, line := 6, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨10, 0⟩, line := 9, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨10, 0⟩, line := 10, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨10, 0⟩, line := 19, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨10, 0⟩, line := 20, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨10, 0⟩, line := 22, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨10, 0⟩, line := 23, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨18, 0⟩, line := 9, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨18, 0⟩, line := 11, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨18, 0⟩, line := 13, tgt := { art := ⟨18, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 13, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨20, 0⟩, line := 18, tgt := { art := ⟨20, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨20, 0⟩, line := 18, tgt := { art := ⟨20, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨20, 0⟩, line := 18, tgt := { art := ⟨20, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨20, 0⟩, line := 23, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨20, 0⟩, line := 26, tgt := { art := ⟨14, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨21, 0⟩, line := 11, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨21, 0⟩, line := 12, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨25, 0⟩, line := 18, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨32, 0⟩, line := 12, tgt := { art := ⟨10, 0⟩ } }
]

theorem ok_L128648_0_resolve : allResolve L128648.act ok_L128648_0 = true := by decide +kernel

/-- References from L128648 to L518757 that resolve (chunk 0). -/
def ok_L518757_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 27, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 36, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L518757_0_resolve : allResolve L518757.act ok_L518757_0 = true := by decide +kernel

end UaLaw.Refs.L128648
