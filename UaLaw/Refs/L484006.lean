import UaLaw.Acts.L484006
import UaLaw.Acts.L363592

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про забезпечення функціонування української мови як державної". -/
namespace UaLaw.Refs.L484006
open UaLaw

/-- References from L484006 to L363592 that resolve (chunk 0). -/
def ok_L363592_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨20, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨24, 0⟩ } }
]

theorem ok_L363592_0_resolve : allResolve L363592.act ok_L363592_0 = true := by decide +kernel

/-- References from L484006 to L484006 that resolve (chunk 0). -/
def ok_L484006_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨40, 0⟩ } },
  { src := ⟨9, 0⟩, line := 22, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 23, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 1⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨10, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 7, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨12, 0⟩, line := 7, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨12, 0⟩, line := 7, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨25, 0⟩, line := 9, tgt := { art := ⟨25, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨25, 0⟩, line := 9, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨25, 0⟩, line := 10, tgt := { art := ⟨25, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨26, 0⟩, line := 5, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 10, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 10, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨27, 0⟩, line := 9, tgt := { art := ⟨27, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨27, 0⟩, line := 15, tgt := { art := ⟨25, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨27, 0⟩, line := 15, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨30, 0⟩, line := 4, tgt := { art := ⟨30, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 7, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨30, 0⟩, line := 10, tgt := { art := ⟨30, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨44, 0⟩, line := 9, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨44, 0⟩, line := 9, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨48, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨48, 0⟩, line := 8, tgt := { art := ⟨48, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨48, 0⟩, line := 17, tgt := { art := ⟨48, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨48, 0⟩, line := 23, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨49, 0⟩, line := 15, tgt := { art := ⟨49, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨49, 0⟩, line := 16, tgt := { art := ⟨57, 0⟩ } },
  { src := ⟨55, 0⟩, line := 17, tgt := { art := ⟨55, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨56, 0⟩, line := 3, tgt := { art := ⟨55, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨23, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨29, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨31, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨32, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨33, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨34, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨35, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨36, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨38, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨39, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨40, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨41, 0⟩ } },
  { src := ⟨56, 0⟩, line := 21, tgt := { art := ⟨42, 0⟩ } },
  { src := ⟨57, 0⟩, line := 3, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨57, 0⟩, line := 4, tgt := { art := ⟨56, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨57, 0⟩, line := 5, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨57, 0⟩, line := 17, tgt := { art := ⟨30, 0⟩ } }
]

theorem ok_L484006_0_resolve : allResolve L484006.act ok_L484006_0 = true := by decide +kernel

end UaLaw.Refs.L484006
