import UaLaw.Acts.L391682

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про формування та розміщення державного замовлення на підготовку фахівців, наукових, науково-педагогічних та робітничих кадрів, підвищення кваліфікації та перепідготовку кадрів". -/
namespace UaLaw.Refs.L391682
open UaLaw

/-- References from L391682 to L391682 that resolve (chunk 0). -/
def ok_L391682_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L391682_0_resolve : allResolve L391682.act ok_L391682_0 = true := by decide +kernel

end UaLaw.Refs.L391682
