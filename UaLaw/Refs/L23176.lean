import UaLaw.Acts.L23176
import UaLaw.Acts.L81073
import UaLaw.Acts.KUpAP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про джерела фінансування дорожнього господарства України". -/
namespace UaLaw.Refs.L23176
open UaLaw

/-- References from L23176 to L23176 that resolve (chunk 0). -/
def ok_L23176_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 15, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨3, 0⟩, line := 38, tgt := { art := ⟨3, 0⟩, part := ⟨4, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 38, tgt := { art := ⟨3, 0⟩, part := ⟨4, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 39, tgt := { art := ⟨3, 0⟩, part := ⟨4, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 5, tgt := { art := ⟨5, 0⟩ } }
]

theorem ok_L23176_0_resolve : allResolve L23176.act ok_L23176_0 = true := by decide +kernel

/-- References from L23176 to L81073 that resolve (chunk 0). -/
def ok_L81073_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨60, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L81073_0_resolve : allResolve L81073.act ok_L81073_0 = true := by decide +kernel

/-- References from L23176 to KUpAP that resolve (chunk 0). -/
def ok_KUpAP_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨122, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨132, 1⟩, part := ⟨2, 0⟩ } }
]

theorem ok_KUpAP_0_resolve : allResolve KUpAP.act ok_KUpAP_0 = true := by decide +kernel

end UaLaw.Refs.L23176
