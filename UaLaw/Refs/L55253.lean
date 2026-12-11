import UaLaw.Acts.L55253
import UaLaw.Acts.L383974
import UaLaw.Acts.L451439
import UaLaw.Acts.L445864
import UaLaw.Acts.L433079
import UaLaw.Acts.L9419
import UaLaw.Acts.L129651

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про загальнообов'язкове державне соціальне страхування на випадок безробіття". -/
namespace UaLaw.Refs.L55253
open UaLaw

/-- References from L55253 to L55253 that resolve (chunk 0). -/
def ok_L55253_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 9, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨6, 0⟩, line := 11, tgt := { art := ⟨7, 1⟩ } },
  { src := ⟨7, 1⟩, line := 10, tgt := { art := ⟨7, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨16, 0⟩, line := 13, tgt := { art := ⟨7, 1⟩ } },
  { src := ⟨16, 0⟩, line := 15, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 22, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨16, 0⟩, line := 22, tgt := { art := ⟨7, 1⟩ } },
  { src := ⟨17, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨17, 0⟩, line := 12, tgt := { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 15, tgt := { art := ⟨7, 1⟩ } },
  { src := ⟨22, 0⟩, line := 17, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 17, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 26, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 37, tgt := { art := ⟨22, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 37, tgt := { art := ⟨22, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 37, tgt := { art := ⟨22, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 44, tgt := { art := ⟨23, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨23, 0⟩, line := 3, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 19, tgt := { art := ⟨22, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨23, 0⟩, line := 21, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 21, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨23, 0⟩, line := 22, tgt := { art := ⟨23, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨23, 0⟩, line := 22, tgt := { art := ⟨23, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨35, 0⟩, line := 17, tgt := { art := ⟨35, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨35, 0⟩, line := 19, tgt := { art := ⟨35, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L55253_0_resolve : allResolve L55253.act ok_L55253_0 = true := by decide +kernel

/-- References from L55253 to L383974 that resolve (chunk 0). -/
def ok_L383974_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 19, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨7, 0⟩, line := 20, tgt := { art := ⟨26, 1⟩ } },
  { src := ⟨7, 0⟩, line := 21, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨7, 0⟩, line := 22, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨7, 0⟩, line := 23, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨7, 0⟩, line := 24, tgt := { art := ⟨24, 1⟩ } },
  { src := ⟨7, 0⟩, line := 25, tgt := { art := ⟨47, 0⟩ } },
  { src := ⟨7, 1⟩, line := 10, tgt := { art := ⟨47, 0⟩ } },
  { src := ⟨16, 0⟩, line := 15, tgt := { art := ⟨49, 0⟩ } },
  { src := ⟨16, 0⟩, line := 22, tgt := { art := ⟨20, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 22, tgt := { art := ⟨20, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 28, tgt := { art := ⟨30, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨31, 0⟩, line := 5, tgt := { art := ⟨45, 0⟩ } }
]

theorem ok_L383974_0_resolve : allResolve L383974.act ok_L383974_0 = true := by decide +kernel

/-- References from L55253 to L451439 that resolve (chunk 0). -/
def ok_L451439_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 1⟩ } },
  { src := ⟨23, 0⟩, line := 18, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨23, 0⟩, line := 18, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨23, 0⟩, line := 18, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 1⟩ } },
  { src := ⟨23, 0⟩, line := 22, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨23, 0⟩, line := 22, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨23, 0⟩, line := 22, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 1⟩ } },
  { src := ⟨31, 0⟩, line := 11, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨31, 0⟩, line := 11, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨31, 0⟩, line := 11, tgt := { art := ⟨84, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 1⟩ } }
]

theorem ok_L451439_0_resolve : allResolve L451439.act ok_L451439_0 = true := by decide +kernel

/-- References from L55253 to L445864 that resolve (chunk 0). -/
def ok_L445864_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨23, 0⟩, line := 18, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨23, 0⟩, line := 18, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨23, 0⟩, line := 22, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨23, 0⟩, line := 22, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨31, 0⟩, line := 11, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨31, 0⟩, line := 11, tgt := { art := ⟨77, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } }
]

theorem ok_L445864_0_resolve : allResolve L445864.act ok_L445864_0 = true := by decide +kernel

/-- References from L55253 to L433079 that resolve (chunk 0). -/
def ok_L433079_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 1⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨23, 0⟩, line := 18, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨23, 0⟩, line := 18, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 1⟩ } },
  { src := ⟨23, 0⟩, line := 18, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨23, 0⟩, line := 22, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨23, 0⟩, line := 22, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 1⟩ } },
  { src := ⟨23, 0⟩, line := 22, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨31, 0⟩, line := 11, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨31, 0⟩, line := 11, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 1⟩ } },
  { src := ⟨31, 0⟩, line := 11, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } }
]

theorem ok_L433079_0_resolve : allResolve L433079.act ok_L433079_0 = true := by decide +kernel

/-- References from L55253 to L9419 that resolve (chunk 0). -/
def ok_L9419_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨79, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨79, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 1⟩ } },
  { src := ⟨10, 0⟩, line := 8, tgt := { art := ⟨79, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 2⟩ } },
  { src := ⟨23, 0⟩, line := 18, tgt := { art := ⟨79, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨23, 0⟩, line := 18, tgt := { art := ⟨79, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 1⟩ } },
  { src := ⟨23, 0⟩, line := 18, tgt := { art := ⟨79, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 2⟩ } },
  { src := ⟨23, 0⟩, line := 22, tgt := { art := ⟨79, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨23, 0⟩, line := 22, tgt := { art := ⟨79, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 1⟩ } },
  { src := ⟨23, 0⟩, line := 22, tgt := { art := ⟨79, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 2⟩ } },
  { src := ⟨31, 0⟩, line := 11, tgt := { art := ⟨79, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨31, 0⟩, line := 11, tgt := { art := ⟨79, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 1⟩ } },
  { src := ⟨31, 0⟩, line := 11, tgt := { art := ⟨79, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 2⟩ } }
]

theorem ok_L9419_0_resolve : allResolve L9419.act ok_L9419_0 = true := by decide +kernel

/-- References from L55253 to L129651 that resolve (chunk 0). -/
def ok_L129651_0 : List Ref := [
  { src := ⟨22, 0⟩, line := 31, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 31, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 31, tgt := { art := ⟨26, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 31, tgt := { art := ⟨26, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 33, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 33, tgt := { art := ⟨26, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 33, tgt := { art := ⟨26, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 33, tgt := { art := ⟨26, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L129651_0_resolve : allResolve L129651.act ok_L129651_0 = true := by decide +kernel

end UaLaw.Refs.L55253
