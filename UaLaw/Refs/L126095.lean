import UaLaw.Acts.L126095
import UaLaw.Acts.L23176

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про реконструкцію та експлуатацію на платній основі автомобільної дороги Київ - Одеса". -/
namespace UaLaw.Refs.L126095
open UaLaw

/-- References from L126095 to L23176 that resolve (chunk 0). -/
def ok_L23176_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L23176_0_resolve : allResolve L23176.act ok_L23176_0 = true := by decide +kernel

end UaLaw.Refs.L126095
