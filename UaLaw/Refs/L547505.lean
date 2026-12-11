import UaLaw.Acts.L547505
import UaLaw.Acts.L20722
import UaLaw.Acts.L433082

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про ветеранське підприємництво". -/
namespace UaLaw.Refs.L547505
open UaLaw

/-- References from L547505 to L547505 that resolve (chunk 0). -/
def ok_L547505_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 9, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 9, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 6, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 10, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 11, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨6, 0⟩, line := 13, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨7, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨7, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L547505_0_resolve : allResolve L547505.act ok_L547505_0 = true := by decide +kernel

/-- References from L547505 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 12, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨2, 0⟩, line := 12, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨2, 0⟩, line := 12, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨2, 0⟩, line := 12, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨2, 0⟩, line := 12, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨2, 0⟩, line := 12, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨2, 0⟩, line := 12, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨2, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨2, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨2, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨2, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨2, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨2, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨16, 0⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

/-- References from L547505 to L433082 that resolve (chunk 0). -/
def ok_L433082_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨14, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L433082_0_resolve : allResolve L433082.act ok_L433082_0 = true := by decide +kernel

end UaLaw.Refs.L547505
