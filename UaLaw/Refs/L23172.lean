import UaLaw.Acts.L23172

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про господарські товариства". -/
namespace UaLaw.Refs.L23172
open UaLaw

/-- References from L23172 to L23172 that resolve (chunk 0). -/
def ok_L23172_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 8, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨4, 0⟩, line := 8, tgt := { art := ⟨51, 0⟩ } },
  { src := ⟨4, 0⟩, line := 8, tgt := { art := ⟨65, 0⟩ } },
  { src := ⟨4, 0⟩, line := 8, tgt := { art := ⟨67, 0⟩ } },
  { src := ⟨4, 0⟩, line := 8, tgt := { art := ⟨76, 0⟩ } },
  { src := ⟨27, 0⟩, line := 4, tgt := { art := ⟨30, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨30, 0⟩, line := 11, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨37, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨38, 0⟩, line := 8, tgt := { art := ⟨30, 0⟩ } },
  { src := ⟨43, 0⟩, line := 4, tgt := { art := ⟨40, 0⟩ } },
  { src := ⟨45, 0⟩, line := 8, tgt := { art := ⟨43, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨51, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨51, 1⟩, line := 6, tgt := { art := ⟨51, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨53, 0⟩, line := 7, tgt := { art := ⟨52, 0⟩ } },
  { src := ⟨59, 0⟩, line := 3, tgt := { art := ⟨41, 0⟩ } },
  { src := ⟨59, 0⟩, line := 10, tgt := { art := ⟨41, 0⟩ } },
  { src := ⟨64, 0⟩, line := 5, tgt := { art := ⟨54, 0⟩ } },
  { src := ⟨64, 0⟩, line := 5, tgt := { art := ⟨55, 0⟩ } },
  { src := ⟨67, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨67, 0⟩, line := 3, tgt := { art := ⟨66, 0⟩ } },
  { src := ⟨72, 0⟩, line := 4, tgt := { art := ⟨71, 0⟩ } },
  { src := ⟨76, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨77, 0⟩, line := 3, tgt := { art := ⟨78, 0⟩ } },
  { src := ⟨77, 0⟩, line := 3, tgt := { art := ⟨79, 0⟩ } },
  { src := ⟨77, 0⟩, line := 3, tgt := { art := ⟨80, 0⟩ } },
  { src := ⟨77, 0⟩, line := 3, tgt := { art := ⟨81, 0⟩ } },
  { src := ⟨77, 0⟩, line := 3, tgt := { art := ⟨82, 0⟩ } },
  { src := ⟨77, 0⟩, line := 3, tgt := { art := ⟨83, 0⟩ } },
  { src := ⟨83, 0⟩, line := 3, tgt := { art := ⟨19, 0⟩ } }
]

theorem ok_L23172_0_resolve : allResolve L23172.act ok_L23172_0 = true := by decide +kernel

end UaLaw.Refs.L23172
