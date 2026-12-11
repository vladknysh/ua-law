import UaLaw.Acts.L127979
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державний контроль за використанням та охороною земель". -/
namespace UaLaw.Refs.L127979
open UaLaw

/-- References from L127979 to L127979 that resolve (chunk 0). -/
def ok_L127979_0 : List Ref := [
  { src := ⟨6, 1⟩, line := 16, tgt := { art := ⟨10, 0⟩ } }
]

theorem ok_L127979_0_resolve : allResolve L127979.act ok_L127979_0 = true := by decide +kernel

/-- References from L127979 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨8, 1⟩, line := 3, tgt := { art := ⟨17, 2⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

end UaLaw.Refs.L127979
