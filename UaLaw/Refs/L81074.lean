import UaLaw.Acts.L81074
import UaLaw.Acts.L433082
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про політичні партії в Україні". -/
namespace UaLaw.Refs.L81074
open UaLaw

/-- References from L81074 to L81074 that resolve (chunk 0). -/
def ok_L81074_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 26, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨6, 0⟩, line := 37, tgt := { art := ⟨6, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 12, tgt := { art := ⟨17, 6⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨17, 3⟩, part := ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨15, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨15, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨15, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨15, 0⟩, line := 21, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 42, tgt := { art := ⟨17, 0⟩, part := ⟨21, 0⟩ } },
  { src := ⟨17, 1⟩, line := 6, tgt := { art := ⟨17, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨17, 3⟩, line := 15, tgt := { art := ⟨17, 8⟩ } },
  { src := ⟨17, 5⟩, line := 4, tgt := { art := ⟨17, 2⟩ } },
  { src := ⟨17, 5⟩, line := 5, tgt := { art := ⟨17, 2⟩ } },
  { src := ⟨17, 5⟩, line := 6, tgt := { art := ⟨17, 5⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨17, 5⟩, line := 6, tgt := { art := ⟨17, 5⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨17, 5⟩, line := 7, tgt := { art := ⟨17, 3⟩ } },
  { src := ⟨17, 5⟩, line := 9, tgt := { art := ⟨17, 3⟩ } },
  { src := ⟨17, 6⟩, line := 3, tgt := { art := ⟨17, 3⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 7⟩, line := 7, tgt := { art := ⟨17, 3⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 7⟩, line := 9, tgt := { art := ⟨17, 3⟩ } },
  { src := ⟨17, 8⟩, line := 14, tgt := { art := ⟨17, 8⟩, part := ⟨3, 0⟩ } },
  { src := ⟨17, 8⟩, line := 15, tgt := { art := ⟨17, 8⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨17, 8⟩, line := 15, tgt := { art := ⟨17, 8⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨17, 8⟩, line := 15, tgt := { art := ⟨17, 8⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨17, 8⟩, line := 15, tgt := { art := ⟨17, 8⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨17, 8⟩, line := 15, tgt := { art := ⟨17, 8⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨17, 8⟩, line := 15, tgt := { art := ⟨17, 8⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨17, 8⟩, line := 15, tgt := { art := ⟨17, 8⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨17, 8⟩, line := 15, tgt := { art := ⟨17, 8⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 7, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, part := ⟨7, 0⟩ } }
]

theorem ok_L81074_0_resolve : allResolve L81074.act ok_L81074_0 = true := by decide +kernel

/-- References from L81074 to L433082 that resolve (chunk 0). -/
def ok_L433082_0 : List Ref := [
  { src := ⟨15, 0⟩, line := 7, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } }
]

theorem ok_L433082_0_resolve : allResolve L433082.act ok_L433082_0 = true := by decide +kernel

/-- References from L81074 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨17, 0⟩, line := 29, tgt := { art := ⟨133, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

end UaLaw.Refs.L81074
