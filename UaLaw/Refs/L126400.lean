import UaLaw.Acts.L126400
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про землеустрій". -/
namespace UaLaw.Refs.L126400
open UaLaw

/-- References from L126400 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨19, 1⟩, line := 3, tgt := { art := ⟨17, 2⟩ } },
  { src := ⟨50, 0⟩, line := 5, tgt := { art := ⟨122, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

/-- References from L126400 to L126400 that resolve (chunk 0). -/
def ok_L126400_0 : List Ref := [
  { src := ⟨26, 0⟩, line := 10, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨28, 0⟩, line := 31, tgt := { art := ⟨28, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨29, 0⟩, line := 23, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨35, 0⟩, line := 20, tgt := { art := ⟨35, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨54, 0⟩, line := 7, tgt := { art := ⟨54, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨57, 0⟩, line := 3, tgt := { art := ⟨57, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨57, 0⟩, line := 3, tgt := { art := ⟨35, 0⟩ } },
  { src := ⟨66, 0⟩, line := 23, tgt := { art := ⟨68, 0⟩ } },
  { src := ⟨66, 0⟩, line := 33, tgt := { art := ⟨68, 0⟩ } },
  { src := ⟨68, 0⟩, line := 15, tgt := { art := ⟨32, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨68, 0⟩, line := 15, tgt := { art := ⟨66, 0⟩, part := ⟨13, 0⟩ } }
]

theorem ok_L126400_0_resolve : allResolve L126400.act ok_L126400_0 = true := by decide +kernel

end UaLaw.Refs.L126400
