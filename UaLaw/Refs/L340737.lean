import UaLaw.Acts.L340737

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про мораторій на видалення зелених насаджень на окремих об'єктах благоустрою зеленого господарства м. Києва". -/
namespace UaLaw.Refs.L340737
open UaLaw

/-- References from L340737 to L340737 that resolve (chunk 0). -/
def ok_L340737_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L340737_0_resolve : allResolve L340737.act ok_L340737_0 = true := by decide +kernel

end UaLaw.Refs.L340737
