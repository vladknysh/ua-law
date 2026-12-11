import UaLaw.Acts.L41801
import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.KK
import UaLaw.Acts.KZpP
import UaLaw.Acts.L270847

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про професійні спілки, їх права та гарантії діяльності". -/
namespace UaLaw.Refs.L41801
open UaLaw

/-- References from L41801 to L41801 that resolve (chunk 0). -/
def ok_L41801_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 7, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨39, 0⟩, line := 4, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 16, tgt := { art := ⟨22, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨41, 0⟩, line := 16, tgt := { art := ⟨22, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L41801_0_resolve : allResolve L41801.act ok_L41801_0 = true := by decide +kernel

/-- References from L41801 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 9, tgt := { art := ⟨133, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L41801 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨18, 0⟩, line := 5, tgt := { art := ⟨111, 1⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

/-- References from L41801 to KZpP that resolve (chunk 0). -/
def ok_KZpP_0 : List Ref := [
  { src := ⟨38, 0⟩, line := 17, tgt := { art := ⟨49, 8⟩ } }
]

theorem ok_KZpP_0_resolve : allResolve KZpP.act ok_KZpP_0 = true := by decide +kernel

/-- References from L41801 to L270847 that resolve (chunk 0). -/
def ok_L270847_0 : List Ref := [
  { src := ⟨40, 0⟩, line := 10, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L270847_0_resolve : allResolve L270847.act ok_L270847_0 = true := by decide +kernel

end UaLaw.Refs.L41801
