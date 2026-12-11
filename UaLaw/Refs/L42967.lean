import UaLaw.Acts.L42967

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про угоди про розподіл продукції". -/
namespace UaLaw.Refs.L42967
open UaLaw

/-- References from L42967 to L42967 that resolve (chunk 0). -/
def ok_L42967_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 4, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 4, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨6, 0⟩, line := 23, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 23, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 26, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 56, tgt := { art := ⟨7, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨8, 0⟩, line := 13, tgt := { art := ⟨8, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 45, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 45, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 45, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 45, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨9, 0⟩, line := 20, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 36, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 5, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨31, 0⟩ } },
  { src := ⟨14, 0⟩, line := 5, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 4, tgt := { art := ⟨18, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 16, tgt := { art := ⟨7, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨19, 0⟩, line := 16, tgt := { art := ⟨6, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨22, 0⟩, line := 6, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨25, 0⟩, line := 6, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨25, 0⟩, line := 8, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨27, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨28, 0⟩, line := 10, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨28, 0⟩, line := 10, tgt := { art := ⟨27, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L42967_0_resolve : allResolve L42967.act ok_L42967_0 = true := by decide +kernel

end UaLaw.Refs.L42967
