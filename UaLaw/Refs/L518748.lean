import UaLaw.Acts.L518748

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про офіційну статистику". -/
namespace UaLaw.Refs.L518748
open UaLaw

/-- References from L518748 to L518748 that resolve (chunk 0). -/
def ok_L518748_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨1, 0⟩, line := 25, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 9, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨15, 0⟩, line := 18, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨16, 0⟩, line := 14, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨20, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨24, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨29, 0⟩, line := 7, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨31, 0⟩, line := 5, tgt := { art := ⟨31, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨31, 0⟩, line := 9, tgt := { art := ⟨31, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨31, 0⟩, line := 11, tgt := { art := ⟨31, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨35, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨37, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L518748_0_resolve : allResolve L518748.act ok_L518748_0 = true := by decide +kernel

end UaLaw.Refs.L518748
