import UaLaw.Acts.L383341

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості забезпечення відкритості, прозорості та демократичності виборів народних депутатів України 28 жовтня 2012 року". -/
namespace UaLaw.Refs.L383341
open UaLaw

/-- References from L383341 to L383341 that resolve (chunk 0). -/
def ok_L383341_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L383341_0_resolve : allResolve L383341.act ok_L383341_0 = true := by decide +kernel

end UaLaw.Refs.L383341
