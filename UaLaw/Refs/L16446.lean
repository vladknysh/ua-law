import UaLaw.Acts.L16446

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про поводження з радіоактивними відходами". -/
namespace UaLaw.Refs.L16446
open UaLaw

/-- References from L16446 to L16446 that resolve (chunk 0). -/
def ok_L16446_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 19, tgt := { art := ⟨8, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L16446_0_resolve : allResolve L16446.act ok_L16446_0 = true := by decide +kernel

end UaLaw.Refs.L16446
