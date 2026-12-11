import UaLaw.Acts.L518321
import UaLaw.Acts.L442237
import UaLaw.Acts.L120250
import UaLaw.Acts.L13417
import UaLaw.Acts.L198377
import UaLaw.Acts.L21866

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості регулювання відносин на ринку природного газу та у сфері теплопостачання під час дії воєнного стану та подальшого відновлення їх функціонування". -/
namespace UaLaw.Refs.L518321
open UaLaw

/-- References from L518321 to L442237 that resolve (chunk 0). -/
def ok_L442237_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 8, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 18, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 9, tgt := { art := ⟨15, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L442237_0_resolve : allResolve L442237.act ok_L442237_0 = true := by decide +kernel

/-- References from L518321 to L518321 that resolve (chunk 0). -/
def ok_L518321_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 12, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 17, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 17, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨2, 0⟩, line := 17, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 134, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 197, tgt := { art := ⟨3, 0⟩, part := ⟨7, 0⟩ } }
]

theorem ok_L518321_0_resolve : allResolve L518321.act ok_L518321_0 = true := by decide +kernel

/-- References from L518321 to L120250 that resolve (chunk 0). -/
def ok_L120250_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 156, tgt := { art := ⟨9, 3⟩ } },
  { src := ⟨3, 0⟩, line := 157, tgt := { art := ⟨9, 3⟩ } },
  { src := ⟨3, 0⟩, line := 161, tgt := { art := ⟨9, 3⟩ } },
  { src := ⟨3, 0⟩, line := 169, tgt := { art := ⟨9, 1⟩ } },
  { src := ⟨3, 0⟩, line := 169, tgt := { art := ⟨9, 2⟩ } },
  { src := ⟨3, 0⟩, line := 169, tgt := { art := ⟨9, 3⟩ } },
  { src := ⟨3, 0⟩, line := 171, tgt := { art := ⟨9, 1⟩ } },
  { src := ⟨3, 0⟩, line := 171, tgt := { art := ⟨9, 2⟩ } },
  { src := ⟨3, 0⟩, line := 171, tgt := { art := ⟨9, 3⟩ } }
]

theorem ok_L120250_0_resolve : allResolve L120250.act ok_L120250_0 = true := by decide +kernel

/-- References from L518321 to L13417 that resolve (chunk 0). -/
def ok_L13417_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 205, tgt := { art := ⟨7, 0⟩, part := ⟨7, 0⟩ } }
]

theorem ok_L13417_0_resolve : allResolve L13417.act ok_L13417_0 = true := by decide +kernel

/-- References from L518321 to L198377 that resolve (chunk 0). -/
def ok_L198377_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 207, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L198377_0_resolve : allResolve L198377.act ok_L198377_0 = true := by decide +kernel

/-- References from L518321 to L21866 that resolve (chunk 0). -/
def ok_L21866_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 208, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L21866_0_resolve : allResolve L21866.act ok_L21866_0 = true := by decide +kernel

end UaLaw.Refs.L518321
