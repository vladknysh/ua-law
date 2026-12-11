import UaLaw.Acts.L509522

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості реформування підприємств оборонно-промислового комплексу державної форми власності". -/
namespace UaLaw.Refs.L509522
open UaLaw

/-- References from L509522 to L509522 that resolve (chunk 0). -/
def ok_L509522_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 13, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨4, 0⟩, line := 5, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨11, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨20, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L509522_0_resolve : allResolve L509522.act ok_L509522_0 = true := by decide +kernel

end UaLaw.Refs.L509522
