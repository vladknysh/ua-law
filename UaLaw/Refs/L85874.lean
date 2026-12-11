import UaLaw.Acts.L85874

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про пріоритетні напрями розвитку науки і техніки". -/
namespace UaLaw.Refs.L85874
open UaLaw

/-- References from L85874 to L85874 that resolve (chunk 0). -/
def ok_L85874_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 11, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L85874_0_resolve : allResolve L85874.act ok_L85874_0 = true := by decide +kernel

end UaLaw.Refs.L85874
