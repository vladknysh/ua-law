import UaLaw.Acts.L514603
import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.KZpP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про організацію трудових відносин в умовах воєнного стану". -/
namespace UaLaw.Refs.L514603
open UaLaw

/-- References from L514603 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 5, tgt := { art := ⟨43, 0⟩ } },
  { src := ⟨1, 0⟩, line := 5, tgt := { art := ⟨44, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L514603 to KZpP that resolve (chunk 0). -/
def ok_KZpP_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨103, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨43, 0⟩ } },
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨40, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨54, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨54, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨265, 0⟩ } }
]

theorem ok_KZpP_0_resolve : allResolve KZpP.act ok_KZpP_0 = true := by decide +kernel

/-- References from L514603 to KZpP that provably fail, each with its fault. -/
def broken_KZpP : List (Ref × Fault) := [
  ({ src := ⟨12, 0⟩, line := 11, tgt := { art := ⟨80, 0⟩, part := ⟨5, 0⟩ } }, .noPart)
]

theorem broken_KZpP_fail : allFail KZpP.act broken_KZpP = true := by decide +kernel

/-- References from L514603 to L514603 that resolve (chunk 0). -/
def ok_L514603_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 15, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 15, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 15, tgt := { art := ⟨6, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨7, 0⟩, line := 11, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 15, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 19, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L514603_0_resolve : allResolve L514603.act ok_L514603_0 = true := by decide +kernel

end UaLaw.Refs.L514603
