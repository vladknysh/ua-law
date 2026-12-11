import UaLaw.Acts.L514603
import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.KZpP
import UaLaw.Acts.L11440
import UaLaw.Acts.L20736
import UaLaw.Acts.L41801
import UaLaw.Acts.L234658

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
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨32, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨103, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨43, 0⟩ } },
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨40, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨54, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨54, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 11, tgt := { art := ⟨79, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨12, 0⟩, line := 11, tgt := { art := ⟨80, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨265, 0⟩ } }
]

theorem ok_KZpP_0_resolve : allResolve KZpP.act ok_KZpP_0 = true := by decide +kernel

/-- References from L514603 to L11440 that resolve (chunk 0). -/
def ok_L11440_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 11, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 11, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨12, 0⟩, line := 11, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 12, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨12, 0⟩, line := 16, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 16, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 18, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } }
]

theorem ok_L11440_0_resolve : allResolve L11440.act ok_L11440_0 = true := by decide +kernel

/-- References from L514603 to L20736 that resolve (chunk 0). -/
def ok_L20736_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 7, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } }
]

theorem ok_L20736_0_resolve : allResolve L20736.act ok_L20736_0 = true := by decide +kernel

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

/-- References from L514603 to L41801 that resolve (chunk 0). -/
def ok_L41801_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨44, 0⟩ } }
]

theorem ok_L41801_0_resolve : allResolve L41801.act ok_L41801_0 = true := by decide +kernel

/-- References from L514603 to L234658 that resolve (chunk 0). -/
def ok_L234658_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L234658_0_resolve : allResolve L234658.act ok_L234658_0 = true := by decide +kernel

end UaLaw.Refs.L514603
