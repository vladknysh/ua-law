import UaLaw.Acts.L18365
import UaLaw.Acts.KTsZ

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про транспорт". -/
namespace UaLaw.Refs.L18365
open UaLaw

/-- References from L18365 to KTsZ that resolve (chunk 0). -/
def ok_KTsZ_0 : List Ref := [
  { src := ⟨15, 0⟩, line := 7, tgt := { art := ⟨33, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_KTsZ_0_resolve : allResolve KTsZ.act ok_KTsZ_0 = true := by decide +kernel

end UaLaw.Refs.L18365
