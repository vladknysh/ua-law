import UaLaw.Acts.L18215
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про адміністративний нагляд за особами, звільненими з місць позбавлення волі". -/
namespace UaLaw.Refs.L18215
open UaLaw

/-- References from L18215 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 15, tgt := { art := ⟨81, 1⟩ } },
  { src := ⟨7, 1⟩, line := 3, tgt := { art := ⟨81, 1⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

/-- References from L18215 to L18215 that resolve (chunk 0). -/
def ok_L18215_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 15, tgt := { art := ⟨7, 1⟩ } },
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 8, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨5, 0⟩, line := 17, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 7, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 13, tgt := { art := ⟨5, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 12, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩ } }
]

theorem ok_L18215_0_resolve : allResolve L18215.act ok_L18215_0 = true := by decide +kernel

end UaLaw.Refs.L18215
