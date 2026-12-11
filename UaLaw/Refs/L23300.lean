import UaLaw.Acts.L23300
import UaLaw.Acts.L20722
import UaLaw.Acts.L23134
import UaLaw.Acts.L22774
import UaLaw.Acts.L442577
import UaLaw.Acts.L63401

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про реабілітацію жертв репресій комуністичного тоталітарного режиму 1917-1991 років". -/
namespace UaLaw.Refs.L23300
open UaLaw

/-- References from L23300 to L23300 that resolve (chunk 0). -/
def ok_L23300_0 : List Ref := [
  { src := ⟨1, 2⟩, line := 5, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨1, 2⟩, line := 7, tgt := { art := ⟨3, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨1, 2⟩, line := 7, tgt := { art := ⟨3, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨1, 2⟩, line := 7, tgt := { art := ⟨3, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨1, 2⟩, line := 7, tgt := { art := ⟨3, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨1, 2⟩, line := 7, tgt := { art := ⟨3, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨1, 2⟩, line := 7, tgt := { art := ⟨3, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨1, 2⟩, line := 7, tgt := { art := ⟨3, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨1, 2⟩, line := 7, tgt := { art := ⟨3, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨1, 2⟩, line := 8, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨1, 4⟩, line := 4, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨1, 4⟩, line := 4, tgt := { art := ⟨1, 3⟩ } },
  { src := ⟨1, 4⟩, line := 5, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨1, 4⟩, line := 5, tgt := { art := ⟨1, 3⟩ } },
  { src := ⟨1, 4⟩, line := 6, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨1, 4⟩, line := 6, tgt := { art := ⟨1, 3⟩ } },
  { src := ⟨1, 4⟩, line := 7, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨1, 4⟩, line := 7, tgt := { art := ⟨1, 3⟩ } },
  { src := ⟨1, 4⟩, line := 8, tgt := { art := ⟨6, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨3, 0⟩, line := 26, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 13, tgt := { art := ⟨8, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 13, tgt := { art := ⟨7, 1⟩, part := ⟨3, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 15, tgt := { art := ⟨1, 2⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L23300_0_resolve : allResolve L23300.act ok_L23300_0 = true := by decide +kernel

/-- References from L23300 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 19, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨6, 0⟩, line := 19, tgt := { art := ⟨13, 0⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

/-- References from L23300 to L23134 that resolve (chunk 0). -/
def ok_L23134_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 19, tgt := { art := ⟨77, 0⟩ } }
]

theorem ok_L23134_0_resolve : allResolve L23134.act ok_L23134_0 = true := by decide +kernel

/-- References from L23300 to L22774 that resolve (chunk 0). -/
def ok_L22774_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 19, tgt := { art := ⟨47, 0⟩ } }
]

theorem ok_L22774_0_resolve : allResolve L22774.act ok_L22774_0 = true := by decide +kernel

/-- References from L23300 to L442577 that resolve (chunk 0). -/
def ok_L442577_0 : List Ref := [
  { src := ⟨7, 2⟩, line := 10, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L442577_0_resolve : allResolve L442577.act ok_L442577_0 = true := by decide +kernel

/-- References from L23300 to L63401 that resolve (chunk 0). -/
def ok_L63401_0 : List Ref := [
  { src := ⟨7, 2⟩, line := 10, tgt := { art := ⟨1, 0⟩, point := some ⟨7, 0⟩ } }
]

theorem ok_L63401_0_resolve : allResolve L63401.act ok_L63401_0 = true := by decide +kernel

end UaLaw.Refs.L23300
