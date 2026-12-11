import UaLaw.Acts.L21866

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про основні засади здійснення державного фінансового контролю в Україні". -/
namespace UaLaw.Refs.L21866
open UaLaw

/-- References from L21866 to L21866 that resolve (chunk 0). -/
def ok_L21866_0 : List Ref := [
  { src := ⟨11, 0⟩, line := 22, tgt := { art := ⟨11, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨11, 0⟩, line := 22, tgt := { art := ⟨11, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨11, 0⟩, line := 38, tgt := { art := ⟨11, 0⟩, part := ⟨14, 0⟩ } }
]

theorem ok_L21866_0_resolve : allResolve L21866.act ok_L21866_0 = true := by decide +kernel

end UaLaw.Refs.L21866
