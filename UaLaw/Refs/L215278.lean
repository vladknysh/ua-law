import UaLaw.Acts.L215278

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про систему інженерно-технічного забезпечення агропромислового комплексу України". -/
namespace UaLaw.Refs.L215278
open UaLaw

/-- References from L215278 to L215278 that resolve (chunk 0). -/
def ok_L215278_0 : List Ref := [
  { src := ⟨21, 0⟩, line := 23, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L215278_0_resolve : allResolve L215278.act ok_L215278_0 = true := by decide +kernel

end UaLaw.Refs.L215278
