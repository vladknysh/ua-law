import UaLaw.Acts.L471302
import UaLaw.Acts.L93138

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про житлово-комунальні послуги". -/
namespace UaLaw.Refs.L471302
open UaLaw

/-- References from L471302 to L93138 that resolve (chunk 0). -/
def ok_L93138_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 4, tgt := { art := ⟨22, 0⟩ } }
]

theorem ok_L93138_0_resolve : allResolve L93138.act ok_L93138_0 = true := by decide +kernel

/-- References from L471302 to L471302 that resolve (chunk 0). -/
def ok_L471302_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 15, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨12, 0⟩, line := 15, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨12, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 15, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 18, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 60, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 60, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨17, 0⟩, line := 15, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 15, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 35, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 35, tgt := { art := ⟨14, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨21, 0⟩, line := 9, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨28, 0⟩, line := 3, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨29, 0⟩, line := 10, tgt := { art := ⟨29, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 14, tgt := { art := ⟨29, 0⟩, part := ⟨8, 0⟩ } }
]

theorem ok_L471302_0_resolve : allResolve L471302.act ok_L471302_0 = true := by decide +kernel

end UaLaw.Refs.L471302
