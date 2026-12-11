import UaLaw.Acts.L23295
import UaLaw.Acts.L537867
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про свободу совісті та релігійні організації". -/
namespace UaLaw.Refs.L23295
open UaLaw

/-- References from L23295 to L537867 that resolve (chunk 0). -/
def ok_L537867_0 : List Ref := [
  { src := ⟨5, 1⟩, line := 6, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨5, 1⟩, line := 8, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨5, 1⟩, line := 9, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨5, 1⟩, line := 10, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨5, 1⟩, line := 11, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨5, 1⟩, line := 12, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨5, 1⟩, line := 13, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 18, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 19, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 21, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 23, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 26, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 29, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 30, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 31, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 31, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 32, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 34, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 8, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 8, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 10, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 12, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 16, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L537867_0_resolve : allResolve L537867.act ok_L537867_0 = true := by decide +kernel

/-- References from L23295 to L23295 that resolve (chunk 0). -/
def ok_L23295_0 : List Ref := [
  { src := ⟨5, 1⟩, line := 14, tgt := { art := ⟨5, 1⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨5, 1⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨8, 0⟩, line := 10, tgt := { art := ⟨18, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨9, 0⟩, line := 6, tgt := { art := ⟨5, 1⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨5, 1⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨14, 0⟩, line := 27, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨14, 0⟩, line := 31, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨14, 0⟩, line := 43, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨14, 0⟩, line := 63, tgt := { art := ⟨12, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 7, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨16, 0⟩, line := 7, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨16, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨16, 0⟩, line := 12, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨16, 0⟩, line := 18, tgt := { art := ⟨5, 1⟩ } },
  { src := ⟨16, 0⟩, line := 19, tgt := { art := ⟨5, 1⟩ } },
  { src := ⟨16, 0⟩, line := 20, tgt := { art := ⟨5, 1⟩ } },
  { src := ⟨16, 0⟩, line := 22, tgt := { art := ⟨5, 1⟩ } },
  { src := ⟨16, 0⟩, line := 33, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨16, 0⟩, line := 34, tgt := { art := ⟨5, 1⟩ } },
  { src := ⟨17, 0⟩, line := 6, tgt := { art := ⟨5, 1⟩ } },
  { src := ⟨17, 0⟩, line := 8, tgt := { art := ⟨5, 1⟩ } },
  { src := ⟨17, 0⟩, line := 10, tgt := { art := ⟨17, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨30, 0⟩, line := 4, tgt := { art := ⟨14, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L23295_0_resolve : allResolve L23295.act ok_L23295_0 = true := by decide +kernel

/-- References from L23295 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨161, 0⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨190, 0⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨209, 0⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨258, 0⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨258, 1⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨258, 2⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨258, 3⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨258, 4⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨258, 5⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨258, 6⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨436, 0⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨436, 1⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨436, 2⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨437, 0⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨438, 0⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨442, 0⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨447, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.L23295
