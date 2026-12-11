import UaLaw.Acts.L348931

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про мораторій на зміну цільового призначення окремих земельних ділянок рекреаційного призначення в містах та інших населених пунктах". -/
namespace UaLaw.Refs.L348931
open UaLaw

/-- References from L348931 to L348931 that resolve (chunk 0). -/
def ok_L348931_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 11, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L348931_0_resolve : allResolve L348931.act ok_L348931_0 = true := by decide +kernel

end UaLaw.Refs.L348931
