import UaLaw.Acts.L393481
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про благодійну діяльність та благодійні організації". -/
namespace UaLaw.Refs.L393481
open UaLaw

/-- References from L393481 to L393481 that resolve (chunk 0). -/
def ok_L393481_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 13, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 8, tgt := { art := ⟨18, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨19, 0⟩, line := 8, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L393481_0_resolve : allResolve L393481.act ok_L393481_0 = true := by decide +kernel

/-- References from L393481 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨27, 0⟩, line := 7, tgt := { art := ⟨111, 1⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.L393481
