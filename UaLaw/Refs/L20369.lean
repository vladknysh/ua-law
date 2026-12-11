import UaLaw.Acts.L20369
import UaLaw.Acts.L442577

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Національний архівний фонд та архівні установи". -/
namespace UaLaw.Refs.L20369
open UaLaw

/-- References from L20369 to L20369 that resolve (chunk 0). -/
def ok_L20369_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 14, tgt := { art := ⟨6, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 14, tgt := { art := ⟨6, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨16, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨16, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 6, tgt := { art := ⟨28, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨31, 0⟩, line := 5, tgt := { art := ⟨31, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨32, 0⟩, line := 4, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨39, 0⟩, line := 4, tgt := { art := ⟨32, 0⟩ } },
  { src := ⟨39, 0⟩, line := 4, tgt := { art := ⟨33, 0⟩ } }
]

theorem ok_L20369_0_resolve : allResolve L20369.act ok_L20369_0 = true := by decide +kernel

/-- References from L20369 to L442577 that resolve (chunk 0). -/
def ok_L442577_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 21, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L442577_0_resolve : allResolve L442577.act ok_L442577_0 = true := by decide +kernel

end UaLaw.Refs.L20369
