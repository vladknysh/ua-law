import UaLaw.Acts.L475534

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про застосування трансплантації анатомічних матеріалів людині". -/
namespace UaLaw.Refs.L475534
open UaLaw

/-- References from L475534 to L475534 that resolve (chunk 0). -/
def ok_L475534_0 : List Ref := [
  { src := ⟨13, 1⟩, line := 5, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨13, 1⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 11, tgt := { art := ⟨14, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨14, 0⟩, line := 27, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 38, tgt := { art := ⟨14, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨15, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨16, 0⟩, line := 25, tgt := { art := ⟨16, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨16, 0⟩, line := 27, tgt := { art := ⟨16, 0⟩, part := ⟨12, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨17, 0⟩, line := 9, tgt := { art := ⟨16, 0⟩, part := ⟨11, 0⟩ } },
  { src := ⟨17, 0⟩, line := 11, tgt := { art := ⟨16, 0⟩, part := ⟨11, 0⟩ } }
]

theorem ok_L475534_0_resolve : allResolve L475534.act ok_L475534_0 = true := by decide +kernel

end UaLaw.Refs.L475534
