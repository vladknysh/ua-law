import UaLaw.Acts.L451287
import UaLaw.Acts.ZK
import UaLaw.Acts.L432363
import UaLaw.Acts.KZpP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про наукову і науково-технічну діяльність". -/
namespace UaLaw.Refs.L451287
open UaLaw

/-- References from L451287 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 16, tgt := { art := ⟨149, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

/-- References from L451287 to L451287 that resolve (chunk 0). -/
def ok_L451287_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 39, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 39, tgt := { art := ⟨9, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨9, 0⟩, line := 39, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 39, tgt := { art := ⟨9, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 39, tgt := { art := ⟨9, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 39, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨12, 0⟩, line := 12, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 12, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨21, 0⟩, line := 41, tgt := { art := ⟨21, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨35, 0⟩, line := 4, tgt := { art := ⟨31, 0⟩ } },
  { src := ⟨49, 0⟩, line := 11, tgt := { art := ⟨51, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨49, 0⟩, line := 29, tgt := { art := ⟨51, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨54, 0⟩, line := 31, tgt := { art := ⟨51, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨66, 0⟩, line := 28, tgt := { art := ⟨66, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨66, 0⟩, line := 28, tgt := { art := ⟨66, 0⟩, part := ⟨6, 0⟩ } }
]

theorem ok_L451287_0_resolve : allResolve L451287.act ok_L451287_0 = true := by decide +kernel

/-- References from L451287 to L432363 that resolve (chunk 0). -/
def ok_L432363_0 : List Ref := [
  { src := ⟨21, 0⟩, line := 20, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨21, 0⟩, line := 20, tgt := { art := ⟨1, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨22, 0⟩, line := 14, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 14, tgt := { art := ⟨1, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L432363_0_resolve : allResolve L432363.act ok_L432363_0 = true := by decide +kernel

/-- References from L451287 to KZpP that resolve (chunk 0). -/
def ok_KZpP_0 : List Ref := [
  { src := ⟨35, 0⟩, line := 9, tgt := { art := ⟨118, 0⟩ } }
]

theorem ok_KZpP_0_resolve : allResolve KZpP.act ok_KZpP_0 = true := by decide +kernel

end UaLaw.Refs.L451287
