import UaLaw.Acts.L380822
import UaLaw.Acts.L457901

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про гарантії держави щодо виконання судових рішень". -/
namespace UaLaw.Refs.L380822
open UaLaw

/-- References from L380822 to L380822 that resolve (chunk 0). -/
def ok_L380822_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 9, tgt := { art := ⟨3, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 7, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L380822_0_resolve : allResolve L380822.act ok_L380822_0 = true := by decide +kernel

/-- References from L380822 to L457901 that resolve (chunk 0). -/
def ok_L457901_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 5, tgt := { art := ⟨37, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 5, tgt := { art := ⟨37, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 5, tgt := { art := ⟨37, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨4, 0⟩, line := 5, tgt := { art := ⟨37, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } }
]

theorem ok_L457901_0_resolve : allResolve L457901.act ok_L457901_0 = true := by decide +kernel

end UaLaw.Refs.L380822
