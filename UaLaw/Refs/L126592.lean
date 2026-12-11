import UaLaw.Acts.L126592
import UaLaw.Acts.ZK
import UaLaw.Acts.L379944

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про порядок виділення в натурі (на місцевості) земельних ділянок власникам земельних часток (паїв)". -/
namespace UaLaw.Refs.L126592
open UaLaw

/-- References from L126592 to L126592 that resolve (chunk 0). -/
def ok_L126592_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 8, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 10, tgt := { art := ⟨13, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 1⟩, line := 3, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 1⟩, line := 5, tgt := { art := ⟨14, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 1⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 1⟩, line := 9, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 1⟩, line := 11, tgt := { art := ⟨7, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨14, 1⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 1⟩, line := 13, tgt := { art := ⟨14, 1⟩, part := ⟨7, 0⟩ } },
  { src := ⟨14, 1⟩, line := 13, tgt := { art := ⟨14, 1⟩, part := ⟨8, 0⟩ } },
  { src := ⟨14, 1⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨14, 1⟩, line := 23, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L126592_0_resolve : allResolve L126592.act ok_L126592_0 = true := by decide +kernel

/-- References from L126592 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨5, 1⟩, line := 3, tgt := { art := ⟨17, 2⟩ } },
  { src := ⟨14, 1⟩, line := 20, tgt := { art := ⟨37, 1⟩, part := ⟨5, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

/-- References from L126592 to L379944 that resolve (chunk 0). -/
def ok_L379944_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 14, tgt := { art := ⟨14, 1⟩ } },
  { src := ⟨13, 0⟩, line := 14, tgt := { art := ⟨14, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 14, tgt := { art := ⟨14, 1⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L379944_0_resolve : allResolve L379944.act ok_L379944_0 = true := by decide +kernel

end UaLaw.Refs.L126592
