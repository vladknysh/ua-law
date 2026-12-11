import UaLaw.Acts.L152043
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державну реєстрацію речових прав на нерухоме майно та їх обтяжень". -/
namespace UaLaw.Refs.L152043
open UaLaw

/-- References from L152043 to L152043 that resolve (chunk 0). -/
def ok_L152043_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 16, tgt := { art := ⟨3, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨3, 0⟩, line := 16, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨3, 0⟩, line := 21, tgt := { art := ⟨31, 2⟩ } },
  { src := ⟨4, 0⟩, line := 44, tgt := { art := ⟨27, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 46, tgt := { art := ⟨27, 3⟩, part := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 9, tgt := { art := ⟨31, 0⟩ } },
  { src := ⟨10, 0⟩, line := 22, tgt := { art := ⟨27, 2⟩ } },
  { src := ⟨10, 0⟩, line := 54, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨14, 0⟩, line := 12, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨18, 0⟩, line := 82, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨27, 2⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨27, 3⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨31, 2⟩ } },
  { src := ⟨19, 0⟩, line := 8, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 6, tgt := { art := ⟨27, 2⟩ } },
  { src := ⟨20, 0⟩, line := 30, tgt := { art := ⟨27, 2⟩ } },
  { src := ⟨20, 0⟩, line := 30, tgt := { art := ⟨27, 3⟩ } },
  { src := ⟨20, 0⟩, line := 30, tgt := { art := ⟨31, 2⟩ } },
  { src := ⟨21, 0⟩, line := 8, tgt := { art := ⟨34, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 8, tgt := { art := ⟨34, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨23, 0⟩, line := 20, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 15, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 42, tgt := { art := ⟨27, 2⟩ } },
  { src := ⟨24, 0⟩, line := 49, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 59, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨24, 0⟩, line := 83, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨24, 0⟩, line := 97, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 98, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨25, 0⟩, line := 15, tgt := { art := ⟨25, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨25, 0⟩, line := 16, tgt := { art := ⟨31, 1⟩ } },
  { src := ⟨25, 0⟩, line := 21, tgt := { art := ⟨25, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨26, 0⟩, line := 13, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨26, 0⟩, line := 17, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 18, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 19, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 19, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 20, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨26, 0⟩, line := 22, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 22, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 26, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨27, 2⟩, line := 12, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨27, 2⟩, line := 12, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨27, 2⟩, line := 12, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨27, 2⟩, line := 12, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨27, 2⟩, line := 12, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨27, 2⟩, line := 12, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨27, 2⟩, line := 20, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨27, 2⟩, line := 20, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨27, 2⟩, line := 20, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨27, 2⟩, line := 20, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨27, 2⟩, line := 20, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨27, 2⟩, line := 22, tgt := { art := ⟨27, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨27, 2⟩, line := 28, tgt := { art := ⟨27, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨27, 2⟩, line := 28, tgt := { art := ⟨27, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨27, 2⟩, line := 28, tgt := { art := ⟨27, 2⟩, part := ⟨3, 0⟩ } },
  { src := ⟨27, 2⟩, line := 28, tgt := { art := ⟨27, 2⟩, part := ⟨4, 0⟩ } },
  { src := ⟨27, 2⟩, line := 28, tgt := { art := ⟨27, 2⟩, part := ⟨5, 0⟩ } },
  { src := ⟨27, 2⟩, line := 28, tgt := { art := ⟨27, 2⟩, part := ⟨6, 0⟩ } },
  { src := ⟨27, 2⟩, line := 29, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨27, 3⟩, line := 12, tgt := { art := ⟨27, 3⟩, part := ⟨3, 0⟩ } },
  { src := ⟨27, 3⟩, line := 18, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨31, 2⟩, line := 9, tgt := { art := ⟨3, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨31, 2⟩, line := 13, tgt := { art := ⟨31, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨31, 2⟩, line := 14, tgt := { art := ⟨31, 2⟩, part := ⟨7, 0⟩ } },
  { src := ⟨31, 2⟩, line := 14, tgt := { art := ⟨31, 2⟩, part := ⟨8, 0⟩ } },
  { src := ⟨31, 3⟩, line := 4, tgt := { art := ⟨31, 3⟩, part := ⟨1, 0⟩ } },
  { src := ⟨34, 0⟩, line := 6, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨34, 0⟩, line := 20, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨34, 0⟩, line := 36, tgt := { art := ⟨32, 0⟩ } },
  { src := ⟨34, 0⟩, line := 66, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨37, 0⟩, line := 24, tgt := { art := ⟨37, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨37, 0⟩, line := 65, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨37, 0⟩, line := 65, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 1⟩ } },
  { src := ⟨37, 0⟩, line := 65, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨37, 0⟩, line := 82, tgt := { art := ⟨26, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨37, 0⟩, line := 84, tgt := { art := ⟨26, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨37, 0⟩, line := 86, tgt := { art := ⟨38, 0⟩ } },
  { src := ⟨37, 0⟩, line := 88, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨37, 0⟩, line := 88, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨37, 0⟩, line := 89, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨37, 0⟩, line := 90, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨37, 0⟩, line := 91, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨37, 0⟩, line := 91, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨37, 1⟩, line := 14, tgt := { art := ⟨37, 1⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨37, 1⟩, line := 14, tgt := { art := ⟨37, 1⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨37, 1⟩, line := 15, tgt := { art := ⟨37, 1⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨37, 1⟩, line := 15, tgt := { art := ⟨37, 1⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨37, 1⟩, line := 15, tgt := { art := ⟨37, 1⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } }
]

theorem ok_L152043_0_resolve : allResolve L152043.act ok_L152043_0 = true := by decide +kernel

/-- References from L152043 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨28, 0⟩, line := 4, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨29, 1⟩, line := 4, tgt := { art := ⟨122, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

end UaLaw.Refs.L152043
