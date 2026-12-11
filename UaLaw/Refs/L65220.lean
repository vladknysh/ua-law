import UaLaw.Acts.L65220
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про участь громадян в охороні громадського порядку і державного кордону". -/
namespace UaLaw.Refs.L65220
open UaLaw

/-- References from L65220 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

/-- References from L65220 to L65220 that resolve (chunk 0). -/
def ok_L65220_0 : List Ref := [
  { src := ⟨17, 0⟩, line := 10, tgt := { art := ⟨17, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 10, tgt := { art := ⟨17, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L65220_0_resolve : allResolve L65220.act ok_L65220_0 = true := by decide +kernel

end UaLaw.Refs.L65220
