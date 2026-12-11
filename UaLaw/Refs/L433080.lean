import UaLaw.Acts.L433080
import UaLaw.Acts.L418449
import UaLaw.Acts.TsPK
import UaLaw.Acts.L433082

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Національне антикорупційне бюро України". -/
namespace UaLaw.Refs.L433080
open UaLaw

/-- References from L433080 to L433080 that resolve (chunk 0). -/
def ok_L433080_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 17, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨4, 0⟩, line := 19, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨6, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 17, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 17, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 17, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 17, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 17, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 17, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨6, 0⟩, line := 17, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨6, 0⟩, line := 17, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨6, 0⟩, line := 34, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨6, 0⟩, line := 46, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 22, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 22, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 22, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 20, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 22, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨26, 0⟩, line := 35, tgt := { art := ⟨7, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨26, 0⟩, line := 39, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 39, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 39, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } }
]

theorem ok_L433080_0_resolve : allResolve L433080.act ok_L433080_0 = true := by decide +kernel

/-- References from L433080 to L418449 that resolve (chunk 0). -/
def ok_L418449_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L418449_0_resolve : allResolve L418449.act ok_L418449_0 = true := by decide +kernel

/-- References from L433080 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 38, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

/-- References from L433080 to L433082 that resolve (chunk 0). -/
def ok_L433082_0 : List Ref := [
  { src := ⟨26, 0⟩, line := 14, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L433082_0_resolve : allResolve L433082.act ok_L433082_0 = true := by decide +kernel

end UaLaw.Refs.L433080
