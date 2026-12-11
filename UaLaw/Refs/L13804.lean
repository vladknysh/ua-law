import UaLaw.Acts.L13804
import UaLaw.Acts.L512022

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про лікарські засоби". -/
namespace UaLaw.Refs.L13804
open UaLaw

/-- References from L13804 to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 20, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

/-- References from L13804 to L13804 that resolve (chunk 0). -/
def ok_L13804_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 16, tgt := { art := ⟨9, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 26, tgt := { art := ⟨9, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨9, 0⟩, line := 26, tgt := { art := ⟨9, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨9, 0⟩, line := 30, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 43, tgt := { art := ⟨9, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 50, tgt := { art := ⟨20, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 1⟩, line := 3, tgt := { art := ⟨9, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 1⟩, line := 3, tgt := { art := ⟨9, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 1⟩, line := 3, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨14, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨16, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨18, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨19, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨20, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨21, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨22, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨26, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩, part := ⟨28, 0⟩ } },
  { src := ⟨9, 1⟩, line := 4, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨9, 1⟩, line := 8, tgt := { art := ⟨9, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 1⟩, line := 36, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 1⟩, line := 36, tgt := { art := ⟨12, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 1⟩, line := 37, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 1⟩, line := 37, tgt := { art := ⟨12, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 1⟩, line := 49, tgt := { art := ⟨9, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨9, 1⟩, line := 49, tgt := { art := ⟨9, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 1⟩, line := 51, tgt := { art := ⟨9, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 1⟩, line := 54, tgt := { art := ⟨9, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 1⟩, line := 56, tgt := { art := ⟨9, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 1⟩, line := 56, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 1⟩, line := 56, tgt := { art := ⟨12, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 1⟩, line := 63, tgt := { art := ⟨9, 1⟩, part := ⟨12, 0⟩ } },
  { src := ⟨9, 1⟩, line := 81, tgt := { art := ⟨9, 1⟩, part := ⟨13, 0⟩ } },
  { src := ⟨9, 1⟩, line := 83, tgt := { art := ⟨9, 1⟩, part := ⟨13, 0⟩ } },
  { src := ⟨9, 1⟩, line := 85, tgt := { art := ⟨9, 1⟩, part := ⟨13, 0⟩ } },
  { src := ⟨9, 1⟩, line := 85, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨9, 1⟩, line := 85, tgt := { art := ⟨9, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 1⟩, line := 85, tgt := { art := ⟨9, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 2⟩, line := 10, tgt := { art := ⟨9, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 2⟩, line := 16, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 2⟩, line := 16, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 2⟩, line := 16, tgt := { art := ⟨12, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨9, 2⟩, line := 16, tgt := { art := ⟨12, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨12, 0⟩, line := 11, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 11, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 11, tgt := { art := ⟨12, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 11, tgt := { art := ⟨12, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨12, 0⟩, line := 13, tgt := { art := ⟨9, 1⟩ } },
  { src := ⟨12, 0⟩, line := 15, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨12, 0⟩, line := 17, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 17, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 17, tgt := { art := ⟨12, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 17, tgt := { art := ⟨12, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨12, 0⟩, line := 17, tgt := { art := ⟨12, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨12, 0⟩, line := 17, tgt := { art := ⟨12, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨12, 0⟩, line := 19, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨17, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 9, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 13, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 34, tgt := { art := ⟨17, 0⟩ } }
]

theorem ok_L13804_0_resolve : allResolve L13804.act ok_L13804_0 = true := by decide +kernel

end UaLaw.Refs.L13804
