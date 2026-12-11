import UaLaw.Acts.L552601
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про статус Засновника сучасної держави Україна - народного депутата". -/
namespace UaLaw.Refs.L552601
open UaLaw

/-- References from L552601 to L552601 that resolve (chunk 0). -/
def ok_L552601_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨2, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨2, 0⟩, line := 9, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 11, tgt := { art := ⟨2, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L552601_0_resolve : allResolve L552601.act ok_L552601_0 = true := by decide +kernel

/-- References from L552601 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨258, 0⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨258, 1⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨258, 2⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨258, 3⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨258, 4⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨258, 5⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨260, 0⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨261, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.L552601
