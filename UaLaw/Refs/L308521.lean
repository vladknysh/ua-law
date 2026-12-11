import UaLaw.Acts.L308521
import UaLaw.Acts.L379944
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про відчуження земельних ділянок, інших об'єктів нерухомого майна, що на них розміщені, які перебувають у приватній власності, для суспільних потреб чи з мотивів суспільної необхідності". -/
namespace UaLaw.Refs.L308521
open UaLaw

/-- References from L308521 to L308521 that resolve (chunk 0). -/
def ok_L308521_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨4, 0⟩, line := 7, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨4, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨7, 0⟩, line := 17, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨15, 0⟩, line := 12, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 6, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L308521_0_resolve : allResolve L308521.act ok_L308521_0 = true := by decide +kernel

/-- References from L308521 to L379944 that resolve (chunk 0). -/
def ok_L379944_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 13, tgt := { art := ⟨14, 1⟩ } }
]

theorem ok_L379944_0_resolve : allResolve L379944.act ok_L379944_0 = true := by decide +kernel

/-- References from L308521 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨4, 1⟩, line := 3, tgt := { art := ⟨17, 2⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨151, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

end UaLaw.Refs.L308521
