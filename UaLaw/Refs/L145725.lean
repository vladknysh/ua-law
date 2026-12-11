import UaLaw.Acts.L145725

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості приватизації підприємств Державної акціонерної компанії "Укррудпром"". -/
namespace UaLaw.Refs.L145725
open UaLaw

/-- References from L145725 to L145725 that resolve (chunk 0). -/
def ok_L145725_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨10, 0⟩, line := 11, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 11, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L145725_0_resolve : allResolve L145725.act ok_L145725_0 = true := by decide +kernel

end UaLaw.Refs.L145725
