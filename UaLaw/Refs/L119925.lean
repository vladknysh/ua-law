import UaLaw.Acts.L119925

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про реструктуризацію заборгованості з квартирної плати, плати за житлово-комунальні послуги, спожиті газ та електроенергію". -/
namespace UaLaw.Refs.L119925
open UaLaw

/-- References from L119925 to L119925 that resolve (chunk 0). -/
def ok_L119925_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 2, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L119925_0_resolve : allResolve L119925.act ok_L119925_0 = true := by decide +kernel

end UaLaw.Refs.L119925
