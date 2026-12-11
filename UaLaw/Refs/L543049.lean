import UaLaw.Acts.L543049

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливості регулювання діяльності юридичних осіб окремих організаційно-правових форм у перехідний період та об'єднань юридичних осіб". -/
namespace UaLaw.Refs.L543049
open UaLaw

/-- References from L543049 to L543049 that resolve (chunk 0). -/
def ok_L543049_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 59, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨60, 3⟩, line := 3, tgt := { art := ⟨60, 3⟩, part := ⟨3, 0⟩ } },
  { src := ⟨60, 3⟩, line := 22, tgt := { art := ⟨60, 3⟩, part := ⟨9, 0⟩ } },
  { src := ⟨60, 3⟩, line := 23, tgt := { art := ⟨60, 3⟩, part := ⟨3, 0⟩ } },
  { src := ⟨60, 3⟩, line := 24, tgt := { art := ⟨60, 3⟩, part := ⟨2, 0⟩ } },
  { src := ⟨60, 3⟩, line := 25, tgt := { art := ⟨60, 3⟩, part := ⟨4, 0⟩ } },
  { src := ⟨60, 3⟩, line := 31, tgt := { art := ⟨60, 3⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨60, 3⟩, line := 37, tgt := { art := ⟨60, 3⟩, part := ⟨3, 0⟩ } },
  { src := ⟨60, 3⟩, line := 41, tgt := { art := ⟨60, 3⟩, part := ⟨4, 0⟩ } },
  { src := ⟨60, 3⟩, line := 42, tgt := { art := ⟨60, 3⟩, part := ⟨4, 0⟩ } },
  { src := ⟨60, 3⟩, line := 58, tgt := { art := ⟨60, 3⟩, part := ⟨1, 0⟩ } },
  { src := ⟨60, 3⟩, line := 58, tgt := { art := ⟨60, 3⟩, part := ⟨2, 0⟩ } },
  { src := ⟨60, 3⟩, line := 59, tgt := { art := ⟨60, 3⟩, part := ⟨1, 0⟩ } },
  { src := ⟨60, 3⟩, line := 61, tgt := { art := ⟨60, 3⟩, part := ⟨7, 0⟩ } },
  { src := ⟨60, 3⟩, line := 62, tgt := { art := ⟨60, 3⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L543049_0_resolve : allResolve L543049.act ok_L543049_0 = true := by decide +kernel

end UaLaw.Refs.L543049
