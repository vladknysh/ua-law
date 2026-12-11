import UaLaw.Acts.L418449
import UaLaw.Acts.L430842
import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.TsPK
import UaLaw.Acts.L20722

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Кабінет Міністрів України". -/
namespace UaLaw.Refs.L418449
open UaLaw

/-- References from L418449 to L418449 that resolve (chunk 0). -/
def ok_L418449_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨8, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 22, tgt := { art := ⟨8, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 23, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨8, 0⟩, line := 23, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 5, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 24, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 24, tgt := { art := ⟨9, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 24, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 24, tgt := { art := ⟨9, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 24, tgt := { art := ⟨9, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 24, tgt := { art := ⟨9, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨9, 0⟩, line := 24, tgt := { art := ⟨9, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨9, 0⟩, line := 24, tgt := { art := ⟨9, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨9, 0⟩, line := 24, tgt := { art := ⟨9, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨9, 0⟩, line := 25, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨9, 0⟩, line := 26, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨18, 0⟩, line := 13, tgt := { art := ⟨10, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨18, 0⟩, line := 14, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨34, 0⟩, line := 4, tgt := { art := ⟨34, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨41, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨45, 0⟩, line := 9, tgt := { art := ⟨18, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨45, 1⟩, line := 6, tgt := { art := ⟨45, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨51, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨51, 0⟩, line := 4, tgt := { art := ⟨51, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L418449_0_resolve : allResolve L418449.act ok_L418449_0 = true := by decide +kernel

/-- References from L418449 to L430842 that resolve (chunk 0). -/
def ok_L430842_0 : List Ref := [
  { src := ⟨20, 0⟩, line := 91, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } }
]

theorem ok_L430842_0_resolve : allResolve L430842.act ok_L430842_0 = true := by decide +kernel

/-- References from L418449 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨25, 0⟩, line := 4, tgt := { art := ⟨87, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨25, 0⟩, line := 6, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨25, 0⟩, line := 6, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨25, 0⟩, line := 6, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨42, 0⟩, line := 19, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨42, 0⟩, line := 19, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨42, 0⟩, line := 19, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨44, 0⟩, line := 12, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨44, 0⟩, line := 12, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨44, 0⟩, line := 12, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨49, 0⟩, line := 10, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨49, 0⟩, line := 12, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L418449 to Konstytutsiia that provably fail, each with its fault. -/
def broken_Konstytutsiia : List (Ref × Fault) := [
  ({ src := ⟨25, 0⟩, line := 6, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨23, 0⟩ } }, .pointRepealed),
  ({ src := ⟨42, 0⟩, line := 19, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨23, 0⟩ } }, .pointRepealed),
  ({ src := ⟨44, 0⟩, line := 12, tgt := { art := ⟨106, 0⟩, part := ⟨1, 0⟩, point := some ⟨23, 0⟩ } }, .pointRepealed)
]

theorem broken_Konstytutsiia_fail : allFail Konstytutsiia.act broken_Konstytutsiia = true := by decide +kernel

/-- References from L418449 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨45, 0⟩, line := 9, tgt := { art := ⟨290, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

/-- References from L418449 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨57, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

end UaLaw.Refs.L418449
