import UaLaw.Acts.L348630

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про центральні органи виконавчої влади". -/
namespace UaLaw.Refs.L348630
open UaLaw

/-- References from L348630 to L348630 that resolve (chunk 0). -/
def ok_L348630_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 33, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 40, tgt := { art := ⟨10, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨17, 0⟩, line := 10, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 8, tgt := { art := ⟨21, 1⟩ } },
  { src := ⟨21, 0⟩, line := 19, tgt := { art := ⟨21, 1⟩ } },
  { src := ⟨21, 1⟩, line := 4, tgt := { art := ⟨21, 1⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L348630_0_resolve : allResolve L348630.act ok_L348630_0 = true := by decide +kernel

end UaLaw.Refs.L348630
