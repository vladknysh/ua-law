import UaLaw.Acts.L151977

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про впорядкування питань, пов'язаних із забезпеченням ядерної безпеки". -/
namespace UaLaw.Refs.L151977
open UaLaw

/-- References from L151977 to L151977 that resolve (chunk 0). -/
def ok_L151977_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩ } }
]

theorem ok_L151977_0_resolve : allResolve L151977.act ok_L151977_0 = true := by decide +kernel

end UaLaw.Refs.L151977
