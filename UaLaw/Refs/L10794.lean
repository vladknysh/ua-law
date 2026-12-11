import UaLaw.Acts.L10794

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про надання пільг щодо обкладання податком на додану вартість продукції (робіт, послуг), що виробляється за контрактом N 1346/38". -/
namespace UaLaw.Refs.L10794
open UaLaw

/-- References from L10794 to L10794 that resolve (chunk 0). -/
def ok_L10794_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 2, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 2, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L10794_0_resolve : allResolve L10794.act ok_L10794_0 = true := by decide +kernel

end UaLaw.Refs.L10794
