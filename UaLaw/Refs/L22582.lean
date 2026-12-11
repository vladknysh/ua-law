import UaLaw.Acts.L22582
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про природно-заповідний фонд України". -/
namespace UaLaw.Refs.L22582
open UaLaw

/-- References from L22582 to L22582 that resolve (chunk 0). -/
def ok_L22582_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L22582_0_resolve : allResolve L22582.act ok_L22582_0 = true := by decide +kernel

/-- References from L22582 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨55, 0⟩, line := 7, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨55, 0⟩, line := 8, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨55, 0⟩, line := 14, tgt := { art := ⟨122, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

end UaLaw.Refs.L22582
