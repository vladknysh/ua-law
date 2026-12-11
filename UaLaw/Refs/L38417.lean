import UaLaw.Acts.L38417

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про символіку Червоного Хреста, Червоного Півмісяця, Червоного Кристала в Україні". -/
namespace UaLaw.Refs.L38417
open UaLaw

/-- References from L38417 to L38417 that resolve (chunk 0). -/
def ok_L38417_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 8, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨6, 0⟩, line := 8, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨14, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨15, 0⟩, line := 10, tgt := { art := ⟨15, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L38417_0_resolve : allResolve L38417.act ok_L38417_0 = true := by decide +kernel

end UaLaw.Refs.L38417
