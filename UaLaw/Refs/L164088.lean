import UaLaw.Acts.L164088

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про забезпечення організаційно-правових умов соціального захисту дітей-сиріт та дітей, позбавлених батьківського піклування". -/
namespace UaLaw.Refs.L164088
open UaLaw

/-- References from L164088 to L164088 that resolve (chunk 0). -/
def ok_L164088_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 11, tgt := { art := ⟨8, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨32, 0⟩, line := 6, tgt := { art := ⟨32, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨39, 9⟩, line := 3, tgt := { art := ⟨8, 0⟩ } },
  { src := ⟨39, 12⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨39, 12⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L164088_0_resolve : allResolve L164088.act ok_L164088_0 = true := by decide +kernel

end UaLaw.Refs.L164088
