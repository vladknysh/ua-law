import UaLaw.Acts.L377394
import UaLaw.Acts.KZpP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості приватизації вугледобувних підприємств". -/
namespace UaLaw.Refs.L377394
open UaLaw

/-- References from L377394 to L377394 that resolve (chunk 0). -/
def ok_L377394_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L377394_0_resolve : allResolve L377394.act ok_L377394_0 = true := by decide +kernel

/-- References from L377394 to KZpP that resolve (chunk 0). -/
def ok_KZpP_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨36, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨36, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨36, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨36, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨36, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨40, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨40, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨40, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨40, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨40, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨41, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨40, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_KZpP_0_resolve : allResolve KZpP.act ok_KZpP_0 = true := by decide +kernel

end UaLaw.Refs.L377394
