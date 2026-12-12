import UaLaw.Acts.L345848
import UaLaw.Acts.L34451
import UaLaw.Acts.L126400
import UaLaw.Acts.L307557
import UaLaw.Acts.L467435
import UaLaw.Acts.ZK
import UaLaw.Acts.L27212
import UaLaw.Acts.L386260
import UaLaw.Acts.L23331
import UaLaw.Acts.KTsZ

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про регулювання містобудівної діяльності". -/
namespace UaLaw.Refs.L345848
open UaLaw

/-- References from L345848 to L34451 that resolve (chunk 0). -/
def ok_L34451_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩ } }
]

theorem ok_L34451_0_resolve : allResolve L34451.act ok_L34451_0 = true := by decide +kernel

/-- References from L345848 to L345848 that resolve (chunk 0). -/
def ok_L345848_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 17, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨16, 1⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨16, 1⟩ } },
  { src := ⟨21, 0⟩, line := 6, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 1⟩, line := 23, tgt := { art := ⟨22, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 2⟩, line := 29, tgt := { art := ⟨39, 2⟩ } },
  { src := ⟨22, 2⟩, line := 33, tgt := { art := ⟨39, 2⟩ } },
  { src := ⟨22, 2⟩, line := 75, tgt := { art := ⟨39, 2⟩ } },
  { src := ⟨22, 2⟩, line := 104, tgt := { art := ⟨22, 2⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 2⟩, line := 104, tgt := { art := ⟨26, 1⟩ } },
  { src := ⟨22, 2⟩, line := 106, tgt := { art := ⟨22, 2⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨22, 2⟩, line := 106, tgt := { art := ⟨22, 2⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨22, 2⟩, line := 106, tgt := { art := ⟨22, 2⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨22, 2⟩, line := 107, tgt := { art := ⟨22, 2⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨22, 3⟩, line := 23, tgt := { art := ⟨39, 2⟩ } },
  { src := ⟨22, 3⟩, line := 56, tgt := { art := ⟨29, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 4⟩, line := 15, tgt := { art := ⟨22, 1⟩, part := ⟨10, 0⟩ } },
  { src := ⟨26, 0⟩, line := 9, tgt := { art := ⟨31, 0⟩ } },
  { src := ⟨26, 2⟩, line := 13, tgt := { art := ⟨22, 2⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨26, 3⟩, line := 26, tgt := { art := ⟨26, 3⟩, part := ⟨4, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨26, 3⟩, line := 26, tgt := { art := ⟨26, 3⟩, part := ⟨4, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨26, 3⟩, line := 27, tgt := { art := ⟨26, 3⟩, part := ⟨4, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨26, 3⟩, line := 28, tgt := { art := ⟨26, 3⟩, part := ⟨4, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨26, 3⟩, line := 37, tgt := { art := ⟨36, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨26, 3⟩, line := 37, tgt := { art := ⟨37, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨26, 3⟩, line := 42, tgt := { art := ⟨26, 1⟩ } },
  { src := ⟨26, 3⟩, line := 43, tgt := { art := ⟨36, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨26, 3⟩, line := 43, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨26, 3⟩, line := 45, tgt := { art := ⟨36, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨26, 3⟩, line := 45, tgt := { art := ⟨37, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨26, 3⟩, line := 51, tgt := { art := ⟨26, 1⟩ } },
  { src := ⟨26, 3⟩, line := 57, tgt := { art := ⟨26, 3⟩, part := ⟨3, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨26, 3⟩, line := 70, tgt := { art := ⟨26, 1⟩ } },
  { src := ⟨26, 3⟩, line := 77, tgt := { art := ⟨26, 1⟩ } },
  { src := ⟨26, 3⟩, line := 85, tgt := { art := ⟨26, 5⟩, part := ⟨4, 0⟩ } },
  { src := ⟨26, 3⟩, line := 85, tgt := { art := ⟨26, 5⟩, part := ⟨5, 0⟩ } },
  { src := ⟨26, 3⟩, line := 85, tgt := { art := ⟨26, 5⟩, part := ⟨7, 0⟩ } },
  { src := ⟨26, 3⟩, line := 85, tgt := { art := ⟨26, 5⟩, part := ⟨8, 0⟩ } },
  { src := ⟨26, 3⟩, line := 85, tgt := { art := ⟨26, 5⟩, part := ⟨9, 0⟩ } },
  { src := ⟨26, 3⟩, line := 85, tgt := { art := ⟨26, 5⟩, part := ⟨10, 0⟩ } },
  { src := ⟨26, 3⟩, line := 86, tgt := { art := ⟨26, 1⟩ } },
  { src := ⟨26, 3⟩, line := 95, tgt := { art := ⟨26, 1⟩ } },
  { src := ⟨26, 3⟩, line := 100, tgt := { art := ⟨26, 3⟩, part := ⟨15, 0⟩ } },
  { src := ⟨26, 4⟩, line := 4, tgt := { art := ⟨26, 3⟩ } },
  { src := ⟨26, 4⟩, line := 6, tgt := { art := ⟨26, 1⟩ } },
  { src := ⟨26, 4⟩, line := 37, tgt := { art := ⟨26, 4⟩, part := ⟨5, 0⟩ } },
  { src := ⟨26, 4⟩, line := 37, tgt := { art := ⟨26, 4⟩, part := ⟨6, 0⟩ } },
  { src := ⟨26, 4⟩, line := 38, tgt := { art := ⟨26, 4⟩, part := ⟨8, 0⟩ } },
  { src := ⟨26, 5⟩, line := 4, tgt := { art := ⟨26, 3⟩ } },
  { src := ⟨26, 5⟩, line := 40, tgt := { art := ⟨26, 5⟩, part := ⟨7, 0⟩ } },
  { src := ⟨26, 5⟩, line := 41, tgt := { art := ⟨26, 5⟩, part := ⟨8, 0⟩ } },
  { src := ⟨27, 0⟩, line := 8, tgt := { art := ⟨27, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨29, 0⟩, line := 18, tgt := { art := ⟨34, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨29, 0⟩, line := 29, tgt := { art := ⟨29, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨29, 0⟩, line := 49, tgt := { art := ⟨31, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨31, 0⟩, line := 14, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨31, 0⟩, line := 16, tgt := { art := ⟨31, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨31, 0⟩, line := 70, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨31, 1⟩, line := 18, tgt := { art := ⟨31, 1⟩, part := ⟨10, 0⟩ } },
  { src := ⟨31, 1⟩, line := 21, tgt := { art := ⟨31, 1⟩, part := ⟨9, 0⟩ } },
  { src := ⟨32, 0⟩, line := 32, tgt := { art := ⟨32, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨33, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨34, 0⟩, line := 9, tgt := { art := ⟨34, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨35, 0⟩, line := 27, tgt := { art := ⟨35, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨35, 0⟩, line := 30, tgt := { art := ⟨34, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨36, 0⟩, line := 9, tgt := { art := ⟨36, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨36, 0⟩, line := 18, tgt := { art := ⟨31, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨36, 0⟩, line := 39, tgt := { art := ⟨36, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨36, 0⟩, line := 42, tgt := { art := ⟨34, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨37, 0⟩, line := 18, tgt := { art := ⟨34, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨37, 0⟩, line := 44, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨37, 0⟩, line := 71, tgt := { art := ⟨31, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨39, 3⟩, line := 15, tgt := { art := ⟨39, 3⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨39, 3⟩, line := 15, tgt := { art := ⟨39, 3⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨39, 3⟩, line := 15, tgt := { art := ⟨39, 3⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨39, 3⟩, line := 15, tgt := { art := ⟨39, 3⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨39, 3⟩, line := 15, tgt := { art := ⟨39, 3⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨39, 3⟩, line := 15, tgt := { art := ⟨39, 3⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L345848_0_resolve : allResolve L345848.act ok_L345848_0 = true := by decide +kernel

/-- References from L345848 to L126400 that resolve (chunk 0). -/
def ok_L126400_0 : List Ref := [
  { src := ⟨16, 1⟩, line := 100, tgt := { art := ⟨45, 1⟩ } },
  { src := ⟨19, 0⟩, line := 19, tgt := { art := ⟨45, 1⟩ } }
]

theorem ok_L126400_0_resolve : allResolve L126400.act ok_L126400_0 = true := by decide +kernel

/-- References from L345848 to L307557 that resolve (chunk 0). -/
def ok_L307557_0 : List Ref := [
  { src := ⟨22, 2⟩, line := 18, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨22, 3⟩, line := 18, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨26, 1⟩, line := 13, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L307557_0_resolve : allResolve L307557.act ok_L307557_0 = true := by decide +kernel

/-- References from L345848 to L467435 that resolve (chunk 0). -/
def ok_L467435_0 : List Ref := [
  { src := ⟨22, 2⟩, line := 40, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨22, 2⟩, line := 86, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨26, 1⟩, line := 25, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨31, 1⟩, line := 5, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨31, 1⟩, line := 16, tgt := { art := ⟨21, 0⟩ } }
]

theorem ok_L467435_0_resolve : allResolve L467435.act ok_L467435_0 = true := by decide +kernel

/-- References from L345848 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨24, 0⟩, line := 33, tgt := { art := ⟨20, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

/-- References from L345848 to L27212 that resolve (chunk 0). -/
def ok_L27212_0 : List Ref := [
  { src := ⟨26, 3⟩, line := 35, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L27212_0_resolve : allResolve L27212.act ok_L27212_0 = true := by decide +kernel

/-- References from L345848 to L386260 that resolve (chunk 0). -/
def ok_L386260_0 : List Ref := [
  { src := ⟨26, 3⟩, line := 102, tgt := { art := ⟨9, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨26, 5⟩, line := 6, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨29, 0⟩, line := 20, tgt := { art := ⟨9, 0⟩, part := ⟨8, 0⟩ } }
]

theorem ok_L386260_0_resolve : allResolve L386260.act ok_L386260_0 = true := by decide +kernel

/-- References from L345848 to L23331 that resolve (chunk 0). -/
def ok_L23331_0 : List Ref := [
  { src := ⟨29, 0⟩, line := 18, tgt := { art := ⟨12, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨35, 0⟩, line := 30, tgt := { art := ⟨12, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨36, 0⟩, line := 42, tgt := { art := ⟨12, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨37, 0⟩, line := 18, tgt := { art := ⟨12, 1⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L23331_0_resolve : allResolve L23331.act ok_L23331_0 = true := by decide +kernel

/-- References from L345848 to KTsZ that resolve (chunk 0). -/
def ok_KTsZ_0 : List Ref := [
  { src := ⟨31, 0⟩, line := 55, tgt := { art := ⟨32, 0⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_KTsZ_0_resolve : allResolve KTsZ.act ok_KTsZ_0 = true := by decide +kernel

end UaLaw.Refs.L345848
