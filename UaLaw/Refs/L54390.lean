import UaLaw.Acts.L54390
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про порядок допуску та умови перебування підрозділів збройних сил інших держав на території України". -/
namespace UaLaw.Refs.L54390
open UaLaw

/-- References from L54390 to L54390 that resolve (chunk 0). -/
def ok_L54390_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨8, 0⟩, line := 7, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨8, 0⟩, line := 7, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 7, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 9, tgt := { art := ⟨2, 0⟩ } }
]

theorem ok_L54390_0_resolve : allResolve L54390.act ok_L54390_0 = true := by decide +kernel

/-- References from L54390 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨85, 0⟩, point := some ⟨23, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

end UaLaw.Refs.L54390
