import UaLaw.Acts.L38637

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про спеціальний режим інноваційної діяльності технологічних парків". -/
namespace UaLaw.Refs.L38637
open UaLaw

/-- References from L38637 to L38637 that resolve (chunk 0). -/
def ok_L38637_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨13, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩ } }
]

theorem ok_L38637_0_resolve : allResolve L38637.act ok_L38637_0 = true := by decide +kernel

end UaLaw.Refs.L38637
