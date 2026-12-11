import UaLaw.Acts.L447700
import UaLaw.Acts.TsPK
import UaLaw.Acts.HPK
import UaLaw.Acts.KAS

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про електронну комерцію". -/
namespace UaLaw.Refs.L447700
open UaLaw

/-- References from L447700 to L447700 that resolve (chunk 0). -/
def ok_L447700_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨11, 0⟩, line := 18, tgt := { art := ⟨11, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨11, 0⟩, line := 24, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨11, 0⟩, line := 25, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨11, 0⟩, line := 31, tgt := { art := ⟨11, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨11, 0⟩, line := 46, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨11, 0⟩, line := 47, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨14, 0⟩, line := 7, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨17, 0⟩, line := 6, tgt := { art := ⟨9, 0⟩ } }
]

theorem ok_L447700_0_resolve : allResolve L447700.act ok_L447700_0 = true := by decide +kernel

/-- References from L447700 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 49, tgt := { art := ⟨64, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

/-- References from L447700 to HPK that resolve (chunk 0). -/
def ok_HPK_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 49, tgt := { art := ⟨36, 0⟩ } }
]

theorem ok_HPK_0_resolve : allResolve HPK.act ok_HPK_0 = true := by decide +kernel

/-- References from L447700 to KAS that resolve (chunk 0). -/
def ok_KAS_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 49, tgt := { art := ⟨79, 0⟩ } }
]

theorem ok_KAS_0_resolve : allResolve KAS.act ok_KAS_0 = true := by decide +kernel

end UaLaw.Refs.L447700
