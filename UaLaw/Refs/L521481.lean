import UaLaw.Acts.L521481
import UaLaw.Acts.KAS

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про ліквідацію Окружного адміністративного суду міста Києва та утворення Київського міського окружного адміністративного суду". -/
namespace UaLaw.Refs.L521481
open UaLaw

/-- References from L521481 to KAS that resolve (chunk 0). -/
def ok_KAS_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 8, tgt := { art := ⟨289, 1⟩ } },
  { src := ⟨3, 0⟩, line := 8, tgt := { art := ⟨289, 4⟩ } },
  { src := ⟨3, 0⟩, line := 8, tgt := { art := ⟨289, 1⟩ } },
  { src := ⟨3, 0⟩, line := 8, tgt := { art := ⟨289, 4⟩ } }
]

theorem ok_KAS_0_resolve : allResolve KAS.act ok_KAS_0 = true := by decide +kernel

end UaLaw.Refs.L521481
