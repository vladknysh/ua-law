import UaLaw.Acts.L70344

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державну підтримку підприємств, науково-дослідних інститутів і організацій, які розробляють та виготовляють боєприпаси, їх елементи та вироби спецхімії". -/
namespace UaLaw.Refs.L70344
open UaLaw

/-- References from L70344 to L70344 that resolve (chunk 0). -/
def ok_L70344_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨1, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L70344_0_resolve : allResolve L70344.act ok_L70344_0 = true := by decide +kernel

end UaLaw.Refs.L70344
