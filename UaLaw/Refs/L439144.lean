import UaLaw.Acts.L439144

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про засади державної регіональної політики". -/
namespace UaLaw.Refs.L439144
open UaLaw

/-- References from L439144 to L439144 that resolve (chunk 0). -/
def ok_L439144_0 : List Ref := [
  { src := ⟨10, 0⟩, line := 15, tgt := { art := ⟨8, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨10, 0⟩, line := 24, tgt := { art := ⟨10, 0⟩, part := ⟨6, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨10, 0⟩, line := 26, tgt := { art := ⟨10, 0⟩, part := ⟨6, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨19, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨19, 0⟩, line := 18, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨19, 0⟩, line := 19, tgt := { art := ⟨21, 0⟩ } },
  { src := ⟨22, 1⟩, line := 7, tgt := { art := ⟨22, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨24, 0⟩, line := 10, tgt := { art := ⟨21, 0⟩ } }
]

theorem ok_L439144_0_resolve : allResolve L439144.act ok_L439144_0 = true := by decide +kernel

end UaLaw.Refs.L439144
