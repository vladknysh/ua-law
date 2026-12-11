import UaLaw.Acts.L478073
import UaLaw.Acts.KpN

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про забезпечення прозорості у видобувних галузях". -/
namespace UaLaw.Refs.L478073
open UaLaw

/-- References from L478073 to L478073 that resolve (chunk 0). -/
def ok_L478073_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 22, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 23, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 18, tgt := { art := ⟨8, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 10, tgt := { art := ⟨10, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 16, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 4, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨14, 0⟩, line := 11, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 14, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L478073_0_resolve : allResolve L478073.act ok_L478073_0 = true := by decide +kernel

/-- References from L478073 to KpN that resolve (chunk 0). -/
def ok_KpN_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 29, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_KpN_0_resolve : allResolve KpN.act ok_KpN_0 = true := by decide +kernel

end UaLaw.Refs.L478073
