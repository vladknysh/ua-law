import UaLaw.Acts.L97180

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про стимулювання розвитку вітчизняного машинобудування для агропромислового комплексу". -/
namespace UaLaw.Refs.L97180
open UaLaw

/-- References from L97180 to L97180 that resolve (chunk 0). -/
def ok_L97180_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 7, tgt := { art := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 9, tgt := { art := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨1, 0⟩, line := 13, tgt := { art := ⟨1, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L97180_0_resolve : allResolve L97180.act ok_L97180_0 = true := by decide +kernel

end UaLaw.Refs.L97180
