import UaLaw.Acts.L32720
import UaLaw.Acts.KPK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Статут гарнізонної та вартової служб Збройних Сил України". -/
namespace UaLaw.Refs.L32720
open UaLaw

/-- References from L32720 to KPK that resolve (chunk 0). -/
def ok_KPK_0 : List Ref := [
  { src := ⟨307, 0⟩, line := 268, tgt := { art := ⟨191, 0⟩ } },
  { src := ⟨307, 0⟩, line := 268, tgt := { art := ⟨211, 0⟩ } }
]

theorem ok_KPK_0_resolve : allResolve KPK.act ok_KPK_0 = true := by decide +kernel

end UaLaw.Refs.L32720
