import UaLaw.Acts.L537160
import UaLaw.Acts.L20487
import UaLaw.Acts.L77675
import UaLaw.Acts.L23101
import UaLaw.Acts.L430842
import UaLaw.Acts.L450665
import UaLaw.Acts.L521759
import UaLaw.Acts.L481085
import UaLaw.Acts.MK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державне регулювання виробництва і обігу спирту етилового, спиртових дистилятів, біоетанолу, алкогольних напоїв, тютюнових виробів, тютюнової сировини, рідин, що використовуються в електронних сигаретах, та пального". -/
namespace UaLaw.Refs.L537160
open UaLaw

/-- References from L537160 to L20487 that resolve (chunk 0). -/
def ok_L20487_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 93, tgt := { art := ⟨6, 0⟩, point := some ⟨4, 0⟩ } }
]

theorem ok_L20487_0_resolve : allResolve L20487.act ok_L20487_0 = true := by decide +kernel

/-- References from L537160 to L537160 that resolve (chunk 0). -/
def ok_L537160_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 43, tgt := { art := ⟨3, 0⟩, part := ⟨19, 0⟩ } },
  { src := ⟨3, 0⟩, line := 43, tgt := { art := ⟨3, 0⟩, part := ⟨20, 0⟩ } },
  { src := ⟨3, 0⟩, line := 43, tgt := { art := ⟨3, 0⟩, part := ⟨21, 0⟩ } },
  { src := ⟨3, 0⟩, line := 44, tgt := { art := ⟨3, 0⟩, part := ⟨20, 0⟩ } },
  { src := ⟨3, 0⟩, line := 44, tgt := { art := ⟨3, 0⟩, part := ⟨21, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 18, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 18, tgt := { art := ⟨15, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 18, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 19, tgt := { art := ⟨15, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨15, 0⟩, line := 19, tgt := { art := ⟨15, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨15, 0⟩, line := 19, tgt := { art := ⟨15, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨16, 0⟩, line := 10, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨18, 0⟩, line := 10, tgt := { art := ⟨18, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨18, 0⟩, line := 10, tgt := { art := ⟨18, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 9, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨21, 0⟩, line := 3, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨21, 0⟩, line := 16, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨24, 0⟩, line := 11, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 11, tgt := { art := ⟨24, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨24, 0⟩, line := 11, tgt := { art := ⟨24, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 12, tgt := { art := ⟨24, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨24, 0⟩, line := 12, tgt := { art := ⟨24, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨24, 0⟩, line := 13, tgt := { art := ⟨24, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨25, 0⟩, line := 4, tgt := { art := ⟨25, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨30, 0⟩, line := 5, tgt := { art := ⟨30, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨32, 0⟩, line := 4, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 0⟩, line := 4, tgt := { art := ⟨33, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 0⟩, line := 7, tgt := { art := ⟨33, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨33, 0⟩, line := 7, tgt := { art := ⟨33, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨34, 0⟩, line := 53, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨34, 0⟩, line := 58, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨35, 0⟩, line := 58, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨35, 0⟩, line := 63, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨35, 0⟩, line := 104, tgt := { art := ⟨43, 0⟩, part := ⟨5, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨35, 0⟩, line := 104, tgt := { art := ⟨43, 0⟩, part := ⟨5, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨35, 0⟩, line := 115, tgt := { art := ⟨35, 0⟩, part := ⟨9, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨35, 0⟩, line := 115, tgt := { art := ⟨35, 0⟩, part := ⟨9, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨38, 0⟩, line := 64, tgt := { art := ⟨38, 0⟩, part := ⟨19, 0⟩ } },
  { src := ⟨39, 0⟩, line := 55, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨39, 0⟩, line := 90, tgt := { art := ⟨20, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨39, 0⟩, line := 90, tgt := { art := ⟨20, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨39, 0⟩, line := 91, tgt := { art := ⟨21, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨39, 0⟩, line := 91, tgt := { art := ⟨21, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨39, 0⟩, line := 139, tgt := { art := ⟨39, 0⟩, part := ⟨10, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 171, tgt := { art := ⟨39, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨40, 0⟩, line := 43, tgt := { art := ⟨40, 0⟩, part := ⟨19, 0⟩ } },
  { src := ⟨40, 0⟩, line := 112, tgt := { art := ⟨40, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨40, 0⟩, line := 131, tgt := { art := ⟨40, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨45, 0⟩, line := 13, tgt := { art := ⟨46, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨45, 0⟩, line := 27, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨45, 0⟩, line := 41, tgt := { art := ⟨45, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨45, 0⟩, line := 41, tgt := { art := ⟨46, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨46, 0⟩, line := 25, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨46, 0⟩, line := 27, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨41, 0⟩ } },
  { src := ⟨46, 0⟩, line := 29, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨42, 0⟩ } },
  { src := ⟨46, 0⟩, line := 30, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨43, 0⟩ } },
  { src := ⟨46, 0⟩, line := 62, tgt := { art := ⟨43, 0⟩, part := ⟨5, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨46, 0⟩, line := 62, tgt := { art := ⟨43, 0⟩, part := ⟨5, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨46, 0⟩, line := 62, tgt := { art := ⟨43, 0⟩, part := ⟨5, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨46, 0⟩, line := 62, tgt := { art := ⟨43, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨46, 0⟩, line := 66, tgt := { art := ⟨20, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨46, 0⟩, line := 66, tgt := { art := ⟨21, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨46, 0⟩, line := 79, tgt := { art := ⟨42, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨46, 0⟩, line := 81, tgt := { art := ⟨42, 0⟩, part := ⟨14, 0⟩ } },
  { src := ⟨46, 0⟩, line := 93, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨46, 0⟩, line := 98, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨46, 0⟩, line := 111, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨46, 0⟩, line := 111, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨46, 0⟩, line := 111, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨35, 0⟩ } },
  { src := ⟨46, 0⟩, line := 111, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨36, 0⟩ } },
  { src := ⟨46, 0⟩, line := 112, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨47, 0⟩ } },
  { src := ⟨46, 0⟩, line := 112, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨48, 0⟩ } },
  { src := ⟨47, 0⟩, line := 10, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨47, 0⟩, line := 10, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨47, 0⟩, line := 10, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨47, 0⟩, line := 10, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨47, 0⟩, line := 10, tgt := { art := ⟨46, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨47, 0⟩, line := 37, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨47, 0⟩, line := 40, tgt := { art := ⟨47, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨47, 0⟩, line := 49, tgt := { art := ⟨47, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨47, 0⟩, line := 68, tgt := { art := ⟨47, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨53, 0⟩, line := 10, tgt := { art := ⟨53, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨60, 0⟩, line := 11, tgt := { art := ⟨56, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨61, 0⟩, line := 20, tgt := { art := ⟨61, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨62, 0⟩, line := 3, tgt := { art := ⟨63, 0⟩ } },
  { src := ⟨62, 0⟩, line := 34, tgt := { art := ⟨61, 0⟩, part := ⟨9, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨71, 0⟩, line := 16, tgt := { art := ⟨71, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨71, 0⟩, line := 20, tgt := { art := ⟨71, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨71, 0⟩, line := 26, tgt := { art := ⟨71, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨71, 0⟩, line := 26, tgt := { art := ⟨71, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨72, 0⟩, line := 11, tgt := { art := ⟨73, 0⟩, part := ⟨2, 0⟩, point := some ⟨30, 0⟩ } },
  { src := ⟨72, 0⟩, line := 13, tgt := { art := ⟨73, 0⟩, part := ⟨2, 0⟩, point := some ⟨31, 0⟩ } },
  { src := ⟨72, 0⟩, line := 14, tgt := { art := ⟨73, 0⟩, part := ⟨2, 0⟩, point := some ⟨32, 0⟩ } },
  { src := ⟨72, 0⟩, line := 15, tgt := { art := ⟨73, 0⟩, part := ⟨2, 0⟩, point := some ⟨33, 0⟩ } },
  { src := ⟨72, 1⟩, line := 5, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨73, 0⟩, line := 11, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨73, 0⟩, line := 15, tgt := { art := ⟨56, 0⟩ } },
  { src := ⟨73, 0⟩, line := 30, tgt := { art := ⟨71, 0⟩ } },
  { src := ⟨73, 0⟩, line := 31, tgt := { art := ⟨71, 0⟩ } },
  { src := ⟨73, 0⟩, line := 37, tgt := { art := ⟨24, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨73, 0⟩, line := 38, tgt := { art := ⟨24, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨73, 0⟩, line := 44, tgt := { art := ⟨38, 0⟩ } },
  { src := ⟨73, 0⟩, line := 52, tgt := { art := ⟨56, 0⟩ } },
  { src := ⟨73, 0⟩, line := 52, tgt := { art := ⟨60, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨73, 0⟩, line := 64, tgt := { art := ⟨73, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨73, 0⟩, line := 65, tgt := { art := ⟨73, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨73, 0⟩, line := 65, tgt := { art := ⟨73, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨73, 0⟩, line := 65, tgt := { art := ⟨73, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨73, 0⟩, line := 65, tgt := { art := ⟨73, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨73, 0⟩, line := 65, tgt := { art := ⟨73, 0⟩, part := ⟨2, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨73, 0⟩, line := 65, tgt := { art := ⟨71, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨73, 0⟩, line := 65, tgt := { art := ⟨71, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨73, 0⟩, line := 65, tgt := { art := ⟨71, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨73, 0⟩, line := 65, tgt := { art := ⟨71, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨73, 0⟩, line := 65, tgt := { art := ⟨71, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨73, 0⟩, line := 65, tgt := { art := ⟨71, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨73, 0⟩, line := 65, tgt := { art := ⟨71, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨73, 0⟩, line := 65, tgt := { art := ⟨71, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨73, 0⟩, line := 67, tgt := { art := ⟨73, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L537160_0_resolve : allResolve L537160.act ok_L537160_0 = true := by decide +kernel

/-- References from L537160 to L77675 that resolve (chunk 0). -/
def ok_L77675_0 : List Ref := [
  { src := ⟨40, 0⟩, line := 113, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨40, 0⟩, line := 137, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨45, 0⟩, line := 11, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨46, 0⟩, line := 59, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨47, 0⟩, line := 6, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨47, 0⟩, line := 54, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L77675_0_resolve : allResolve L77675.act ok_L77675_0 = true := by decide +kernel

/-- References from L537160 to L23101 that resolve (chunk 0). -/
def ok_L23101_0 : List Ref := [
  { src := ⟨40, 0⟩, line := 113, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨40, 0⟩, line := 137, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨45, 0⟩, line := 11, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨46, 0⟩, line := 59, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨47, 0⟩, line := 6, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨47, 0⟩, line := 54, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L23101_0_resolve : allResolve L23101.act ok_L23101_0 = true := by decide +kernel

/-- References from L537160 to L430842 that resolve (chunk 0). -/
def ok_L430842_0 : List Ref := [
  { src := ⟨40, 0⟩, line := 114, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨40, 0⟩, line := 136, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨45, 0⟩, line := 12, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨46, 0⟩, line := 58, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨47, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨47, 0⟩, line := 55, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } }
]

theorem ok_L430842_0_resolve : allResolve L430842.act ok_L430842_0 = true := by decide +kernel

/-- References from L537160 to L450665 that resolve (chunk 0). -/
def ok_L450665_0 : List Ref := [
  { src := ⟨43, 0⟩, line := 76, tgt := { art := ⟨21, 1⟩ } },
  { src := ⟨46, 0⟩, line := 64, tgt := { art := ⟨21, 0⟩ } }
]

theorem ok_L450665_0_resolve : allResolve L450665.act ok_L450665_0 = true := by decide +kernel

/-- References from L537160 to L521759 that resolve (chunk 0). -/
def ok_L521759_0 : List Ref := [
  { src := ⟨61, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨61, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨61, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨61, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨61, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨61, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨61, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨61, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨61, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨61, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨61, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨61, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨61, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨61, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨61, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨61, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨26, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨27, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨28, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨29, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨30, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨31, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨32, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨33, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨34, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨35, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨36, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨37, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨38, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨39, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨40, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨41, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨42, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨43, 0⟩ } },
  { src := ⟨61, 0⟩, line := 12, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨44, 0⟩ } },
  { src := ⟨61, 0⟩, line := 13, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨61, 0⟩, line := 14, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨61, 0⟩, line := 15, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨61, 0⟩, line := 18, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨33, 0⟩ } },
  { src := ⟨61, 0⟩, line := 25, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨61, 0⟩, line := 25, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨61, 0⟩, line := 25, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨61, 0⟩, line := 25, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨61, 0⟩, line := 26, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨33, 0⟩ } },
  { src := ⟨61, 0⟩, line := 29, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨33, 0⟩ } },
  { src := ⟨61, 0⟩, line := 29, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨34, 0⟩ } },
  { src := ⟨61, 0⟩, line := 29, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨35, 0⟩ } },
  { src := ⟨61, 0⟩, line := 29, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨36, 0⟩ } },
  { src := ⟨61, 0⟩, line := 29, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨37, 0⟩ } },
  { src := ⟨61, 0⟩, line := 29, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨38, 0⟩ } },
  { src := ⟨61, 0⟩, line := 29, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨39, 0⟩ } },
  { src := ⟨61, 0⟩, line := 29, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨40, 0⟩ } },
  { src := ⟨61, 0⟩, line := 32, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨33, 0⟩ } },
  { src := ⟨61, 0⟩, line := 32, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨34, 0⟩ } },
  { src := ⟨61, 0⟩, line := 32, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨35, 0⟩ } },
  { src := ⟨61, 0⟩, line := 32, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨36, 0⟩ } },
  { src := ⟨61, 0⟩, line := 32, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨37, 0⟩ } },
  { src := ⟨61, 0⟩, line := 32, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨38, 0⟩ } },
  { src := ⟨61, 0⟩, line := 32, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨39, 0⟩ } },
  { src := ⟨61, 0⟩, line := 32, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩, point := some ⟨40, 0⟩ } }
]

theorem ok_L521759_0_resolve : allResolve L521759.act ok_L521759_0 = true := by decide +kernel

/-- References from L537160 to L481085 that resolve (chunk 0). -/
def ok_L481085_0 : List Ref := [
  { src := ⟨61, 0⟩, line := 22, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } }
]

theorem ok_L481085_0_resolve : allResolve L481085.act ok_L481085_0 = true := by decide +kernel

/-- References from L537160 to MK that resolve (chunk 0). -/
def ok_MK_0 : List Ref := [
  { src := ⟨69, 0⟩, line := 14, tgt := { art := ⟨376, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_MK_0_resolve : allResolve MK.act ok_MK_0 = true := by decide +kernel

end UaLaw.Refs.L537160
