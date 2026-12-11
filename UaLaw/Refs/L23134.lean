import UaLaw.Acts.L23134
import UaLaw.Acts.L129651
import UaLaw.Acts.L20722

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про пенсійне забезпечення". -/
namespace UaLaw.Refs.L23134
open UaLaw

/-- References from L23134 to L129651 that resolve (chunk 0). -/
def ok_L129651_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 28, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 54, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 5, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨37, 0⟩, line := 7, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨47, 0⟩, line := 3, tgt := { art := ⟨26, 0⟩ } }
]

theorem ok_L129651_0_resolve : allResolve L129651.act ok_L129651_0 = true := by decide +kernel

/-- References from L23134 to L23134 that resolve (chunk 0). -/
def ok_L23134_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 79, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 82, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 84, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 86, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 91, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 92, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 93, tgt := { art := ⟨100, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨19, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨19, 0⟩, line := 9, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨19, 0⟩, line := 10, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨19, 0⟩, line := 10, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨21, 0⟩, line := 9, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨21, 0⟩, line := 11, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨21, 0⟩, line := 13, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨28, 0⟩, line := 5, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨29, 0⟩, line := 12, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨29, 0⟩, line := 12, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨31, 0⟩, line := 3, tgt := { art := ⟨29, 0⟩ } },
  { src := ⟨32, 0⟩, line := 3, tgt := { art := ⟨29, 0⟩ } },
  { src := ⟨46, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨47, 0⟩, line := 3, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨50, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨50, 0⟩, line := 3, tgt := { art := ⟨34, 0⟩ } },
  { src := ⟨50, 0⟩, line := 3, tgt := { art := ⟨35, 0⟩ } },
  { src := ⟨50, 0⟩, line := 3, tgt := { art := ⟨36, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨50, 0⟩, line := 3, tgt := { art := ⟨36, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨53, 0⟩, line := 3, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨53, 0⟩, line := 3, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨53, 0⟩, line := 7, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨53, 0⟩, line := 7, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨53, 0⟩, line := 7, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨53, 0⟩, line := 7, tgt := { art := ⟨19, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨53, 0⟩, line := 7, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨54, 0⟩, line := 51, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨54, 0⟩, line := 71, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨54, 0⟩, line := 72, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨54, 0⟩, line := 77, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨54, 0⟩, line := 78, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨55, 0⟩, line := 8, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨55, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨55, 0⟩, line := 13, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨55, 0⟩, line := 14, tgt := { art := ⟨61, 0⟩ } },
  { src := ⟨55, 0⟩, line := 15, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨55, 0⟩, line := 19, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨55, 0⟩, line := 20, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨55, 0⟩, line := 24, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨55, 0⟩, line := 25, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨55, 0⟩, line := 29, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨55, 0⟩, line := 30, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨56, 0⟩, line := 8, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨56, 0⟩, line := 17, tgt := { art := ⟨57, 0⟩ } },
  { src := ⟨56, 0⟩, line := 17, tgt := { art := ⟨58, 0⟩ } },
  { src := ⟨56, 0⟩, line := 17, tgt := { art := ⟨59, 0⟩ } },
  { src := ⟨56, 0⟩, line := 17, tgt := { art := ⟨60, 0⟩ } },
  { src := ⟨56, 0⟩, line := 17, tgt := { art := ⟨61, 0⟩ } },
  { src := ⟨56, 0⟩, line := 20, tgt := { art := ⟨55, 0⟩ } },
  { src := ⟨59, 0⟩, line := 4, tgt := { art := ⟨57, 0⟩ } },
  { src := ⟨65, 0⟩, line := 5, tgt := { art := ⟨65, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨67, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨67, 0⟩, line := 4, tgt := { art := ⟨67, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨70, 0⟩, line := 5, tgt := { art := ⟨69, 0⟩ } },
  { src := ⟨72, 0⟩, line := 3, tgt := { art := ⟨73, 0⟩ } },
  { src := ⟨74, 0⟩, line := 4, tgt := { art := ⟨69, 0⟩ } },
  { src := ⟨76, 0⟩, line := 3, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨76, 0⟩, line := 3, tgt := { art := ⟨38, 0⟩ } },
  { src := ⟨76, 0⟩, line := 3, tgt := { art := ⟨40, 0⟩ } },
  { src := ⟨76, 0⟩, line := 3, tgt := { art := ⟨41, 0⟩ } },
  { src := ⟨80, 0⟩, line := 3, tgt := { art := ⟨81, 0⟩ } },
  { src := ⟨84, 0⟩, line := 6, tgt := { art := ⟨35, 0⟩ } },
  { src := ⟨84, 0⟩, line := 6, tgt := { art := ⟨47, 0⟩ } },
  { src := ⟨88, 0⟩, line := 5, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨88, 0⟩, line := 5, tgt := { art := ⟨38, 0⟩ } },
  { src := ⟨88, 0⟩, line := 5, tgt := { art := ⟨40, 0⟩ } },
  { src := ⟨88, 0⟩, line := 5, tgt := { art := ⟨41, 0⟩ } },
  { src := ⟨88, 0⟩, line := 6, tgt := { art := ⟨88, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨88, 0⟩, line := 6, tgt := { art := ⟨88, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨88, 0⟩, line := 6, tgt := { art := ⟨88, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨96, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨96, 0⟩, line := 3, tgt := { art := ⟨80, 0⟩ } },
  { src := ⟨96, 0⟩, line := 3, tgt := { art := ⟨81, 0⟩ } },
  { src := ⟨96, 0⟩, line := 3, tgt := { art := ⟨82, 0⟩ } },
  { src := ⟨96, 0⟩, line := 3, tgt := { art := ⟨83, 0⟩ } },
  { src := ⟨96, 0⟩, line := 3, tgt := { art := ⟨84, 0⟩ } },
  { src := ⟨96, 0⟩, line := 3, tgt := { art := ⟨85, 0⟩ } },
  { src := ⟨96, 0⟩, line := 3, tgt := { art := ⟨86, 0⟩ } },
  { src := ⟨96, 0⟩, line := 3, tgt := { art := ⟨87, 0⟩ } },
  { src := ⟨96, 0⟩, line := 3, tgt := { art := ⟨88, 0⟩ } },
  { src := ⟨96, 0⟩, line := 3, tgt := { art := ⟨89, 0⟩ } },
  { src := ⟨96, 0⟩, line := 3, tgt := { art := ⟨90, 0⟩ } },
  { src := ⟨96, 0⟩, line := 3, tgt := { art := ⟨91, 0⟩ } },
  { src := ⟨96, 0⟩, line := 3, tgt := { art := ⟨102, 0⟩ } },
  { src := ⟨96, 0⟩, line := 3, tgt := { art := ⟨103, 0⟩ } },
  { src := ⟨96, 0⟩, line := 3, tgt := { art := ⟨104, 0⟩ } },
  { src := ⟨100, 0⟩, line := 5, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨100, 0⟩, line := 5, tgt := { art := ⟨14, 0⟩ } }
]

theorem ok_L23134_0_resolve : allResolve L23134.act ok_L23134_0 = true := by decide +kernel

/-- References from L23134 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨85, 0⟩, line := 11, tgt := { art := ⟨10, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨85, 0⟩, line := 13, tgt := { art := ⟨10, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

end UaLaw.Refs.L23134
