import UaLaw.Acts.L21161
import UaLaw.Acts.KPK
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про попереднє ув'язнення". -/
namespace UaLaw.Refs.L21161
open UaLaw

/-- References from L21161 to KPK that resolve (chunk 0). -/
def ok_KPK_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨615, 0⟩ } },
  { src := ⟨12, 0⟩, line := 24, tgt := { art := ⟨50, 0⟩ } },
  { src := ⟨20, 0⟩, line := 7, tgt := { art := ⟨615, 0⟩ } },
  { src := ⟨20, 0⟩, line := 13, tgt := { art := ⟨615, 0⟩ } },
  { src := ⟨20, 0⟩, line := 15, tgt := { art := ⟨583, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 18, tgt := { art := ⟨586, 0⟩ } }
]

theorem ok_KPK_0_resolve : allResolve KPK.act ok_KPK_0 = true := by decide +kernel

/-- References from L21161 to L21161 that resolve (chunk 0). -/
def ok_L21161_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨9, 0⟩, line := 23, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨11, 0⟩, line := 5, tgt := { art := ⟨11, 1⟩ } },
  { src := ⟨11, 2⟩, line := 24, tgt := { art := ⟨11, 2⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 9, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 9, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 9, tgt := { art := ⟨12, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 16, tgt := { art := ⟨12, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 18, tgt := { art := ⟨12, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 20, tgt := { art := ⟨12, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 22, tgt := { art := ⟨12, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 24, tgt := { art := ⟨12, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 26, tgt := { art := ⟨12, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 28, tgt := { art := ⟨12, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨12, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨21, 0⟩, line := 12, tgt := { art := ⟨9, 0⟩ } }
]

theorem ok_L21161_0_resolve : allResolve L21161.act ok_L21161_0 = true := by decide +kernel

/-- References from L21161 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 15, tgt := { art := ⟨255, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 15, tgt := { art := ⟨255, 1⟩ } },
  { src := ⟨8, 0⟩, line := 15, tgt := { art := ⟨255, 2⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨111, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨111, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨111, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨111, 1⟩, part := ⟨6, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨111, 1⟩, part := ⟨7, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨111, 1⟩, part := ⟨8, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨111, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨111, 2⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨113, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨114, 0⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨114, 1⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨114, 2⟩ } },
  { src := ⟨8, 0⟩, line := 16, tgt := { art := ⟨436, 2⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.L21161
