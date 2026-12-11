import UaLaw.Acts.L97183
import UaLaw.Acts.ZK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості правового режиму діяльності Національної академії наук України, національних галузевих академій наук та статусу їх майнового комплексу". -/
namespace UaLaw.Refs.L97183
open UaLaw

/-- References from L97183 to ZK that resolve (chunk 0). -/
def ok_ZK_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 5, tgt := { art := ⟨149, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_ZK_0_resolve : allResolve ZK.act ok_ZK_0 = true := by decide +kernel

end UaLaw.Refs.L97183
