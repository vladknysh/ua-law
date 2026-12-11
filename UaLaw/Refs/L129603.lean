import UaLaw.Acts.L129603
import UaLaw.Acts.L129651
import UaLaw.Acts.KZpP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про недержавне пенсійне забезпечення". -/
namespace UaLaw.Refs.L129603
open UaLaw

/-- References from L129603 to L129603 that resolve (chunk 0). -/
def ok_L129603_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨9, 0⟩, line := 33, tgt := { art := ⟨16, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 11, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 12, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 12, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 33, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 44, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨15, 0⟩, line := 6, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 19, tgt := { art := ⟨16, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨20, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨17, 0⟩, line := 14, tgt := { art := ⟨20, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨18, 0⟩, line := 18, tgt := { art := ⟨51, 0⟩ } },
  { src := ⟨18, 0⟩, line := 19, tgt := { art := ⟨18, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 14, tgt := { art := ⟨20, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨20, 0⟩, line := 24, tgt := { art := ⟨8, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨20, 0⟩, line := 24, tgt := { art := ⟨8, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨20, 0⟩, line := 24, tgt := { art := ⟨8, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨20, 1⟩, line := 22, tgt := { art := ⟨20, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨20, 1⟩, line := 23, tgt := { art := ⟨20, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨20, 1⟩, line := 24, tgt := { art := ⟨20, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨20, 1⟩, line := 25, tgt := { art := ⟨20, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨20, 1⟩, line := 26, tgt := { art := ⟨20, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨21, 0⟩, line := 24, tgt := { art := ⟨20, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨21, 0⟩, line := 24, tgt := { art := ⟨30, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 33, tgt := { art := ⟨48, 0⟩ } },
  { src := ⟨27, 0⟩, line := 7, tgt := { art := ⟨27, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨32, 0⟩, line := 5, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨34, 0⟩, line := 14, tgt := { art := ⟨20, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨37, 0⟩, line := 20, tgt := { art := ⟨37, 0⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨43, 0⟩, line := 4, tgt := { art := ⟨43, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨47, 0⟩, line := 25, tgt := { art := ⟨49, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨47, 0⟩, line := 25, tgt := { art := ⟨49, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨47, 0⟩, line := 35, tgt := { art := ⟨48, 0⟩ } },
  { src := ⟨49, 0⟩, line := 30, tgt := { art := ⟨47, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨49, 0⟩, line := 45, tgt := { art := ⟨49, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 1⟩ } },
  { src := ⟨49, 0⟩, line := 49, tgt := { art := ⟨49, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨49, 0⟩, line := 52, tgt := { art := ⟨48, 0⟩ } },
  { src := ⟨49, 0⟩, line := 53, tgt := { art := ⟨49, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨49, 0⟩, line := 53, tgt := { art := ⟨49, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨49, 0⟩, line := 53, tgt := { art := ⟨49, 0⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨50, 0⟩, line := 10, tgt := { art := ⟨50, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨53, 0⟩, line := 17, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨55, 0⟩, line := 8, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨55, 0⟩, line := 11, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨55, 0⟩, line := 13, tgt := { art := ⟨55, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨58, 0⟩, line := 22, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨61, 0⟩, line := 16, tgt := { art := ⟨61, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨61, 0⟩, line := 18, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨63, 0⟩, line := 7, tgt := { art := ⟨63, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨64, 0⟩, line := 14, tgt := { art := ⟨64, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨64, 0⟩, line := 16, tgt := { art := ⟨52, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨65, 0⟩, line := 11, tgt := { art := ⟨65, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L129603_0_resolve : allResolve L129603.act ok_L129603_0 = true := by decide +kernel

/-- References from L129603 to L129651 that resolve (chunk 0). -/
def ok_L129651_0 : List Ref := [
  { src := ⟨49, 0⟩, line := 42, tgt := { art := ⟨88, 0⟩ } },
  { src := ⟨61, 0⟩, line := 21, tgt := { art := ⟨56, 0⟩ } },
  { src := ⟨62, 0⟩, line := 8, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨62, 0⟩, line := 10, tgt := { art := ⟨29, 0⟩ } },
  { src := ⟨62, 0⟩, line := 10, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨62, 0⟩, line := 12, tgt := { art := ⟨56, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨66, 0⟩, line := 11, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨66, 0⟩, line := 13, tgt := { art := ⟨74, 0⟩ } }
]

theorem ok_L129651_0_resolve : allResolve L129651.act ok_L129651_0 = true := by decide +kernel

/-- References from L129603 to KZpP that resolve (chunk 0). -/
def ok_KZpP_0 : List Ref := [
  { src := ⟨55, 0⟩, line := 13, tgt := { art := ⟨40, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨55, 0⟩, line := 15, tgt := { art := ⟨40, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_KZpP_0_resolve : allResolve KZpP.act ok_KZpP_0 = true := by decide +kernel

end UaLaw.Refs.L129603
