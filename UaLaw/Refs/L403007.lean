import UaLaw.Acts.L403007

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про погашення заборгованості державних підприємств вугільної галузі із сплати страхових внесків та штрафних санкцій (пені) до Фонду соціального страхування України". -/
namespace UaLaw.Refs.L403007
open UaLaw

/-- References from L403007 to L403007 that resolve (chunk 0). -/
def ok_L403007_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 9, tgt := { art := ⟨2, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L403007_0_resolve : allResolve L403007.act ok_L403007_0 = true := by decide +kernel

end UaLaw.Refs.L403007
