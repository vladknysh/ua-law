import UaLaw.Acts.L521967
import UaLaw.Acts.L484006
import UaLaw.Acts.L12889

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про національні меншини (спільноти) України". -/
namespace UaLaw.Refs.L521967
open UaLaw

/-- References from L521967 to L521967 that resolve (chunk 0). -/
def ok_L521967_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 12, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 43, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 43, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 43, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 43, tgt := { art := ⟨10, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨10, 0⟩, line := 43, tgt := { art := ⟨10, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 43, tgt := { art := ⟨10, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨10, 0⟩, line := 43, tgt := { art := ⟨10, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨10, 0⟩, line := 43, tgt := { art := ⟨10, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨10, 0⟩, line := 43, tgt := { art := ⟨10, 0⟩, part := ⟨13, 0⟩ } }
]

theorem ok_L521967_0_resolve : allResolve L521967.act ok_L521967_0 = true := by decide +kernel

/-- References from L521967 to L484006 that resolve (chunk 0). -/
def ok_L484006_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 10, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 10, tgt := { art := ⟨23, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 14, tgt := { art := ⟨26, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 15, tgt := { art := ⟨26, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L484006_0_resolve : allResolve L484006.act ok_L484006_0 = true := by decide +kernel

/-- References from L521967 to L12889 that resolve (chunk 0). -/
def ok_L12889_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 37, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L12889_0_resolve : allResolve L12889.act ok_L12889_0 = true := by decide +kernel

end UaLaw.Refs.L521967
