import UaLaw.Acts.L502625
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державну підтримку інвестиційних проектів із значними інвестиціями в Україні". -/
namespace UaLaw.Refs.L502625
open UaLaw

/-- References from L502625 to L502625 that resolve (chunk 0). -/
def ok_L502625_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨4, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨4, 0⟩, line := 16, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 24, tgt := { art := ⟨7, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 26, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨8, 0⟩, line := 30, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 9, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨15, 0⟩, line := 7, tgt := { art := ⟨12, 0⟩ } }
]

theorem ok_L502625_0_resolve : allResolve L502625.act ok_L502625_0 = true := by decide +kernel

/-- References from L502625 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨9, 0⟩, line := 10, tgt := { art := ⟨122, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

end UaLaw.Refs.L502625
