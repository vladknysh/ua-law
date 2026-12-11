import UaLaw.Acts.L528961
import UaLaw.Acts.L77675

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державні резерви". -/
namespace UaLaw.Refs.L528961
open UaLaw

/-- References from L528961 to L528961 that resolve (chunk 0). -/
def ok_L528961_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 19, tgt := { art := ⟨15, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 19, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 11, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨16, 0⟩, line := 11, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨17, 0⟩, line := 10, tgt := { art := ⟨17, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 10, tgt := { art := ⟨17, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨17, 0⟩, line := 10, tgt := { art := ⟨17, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨17, 0⟩, line := 17, tgt := { art := ⟨17, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 17, tgt := { art := ⟨17, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨17, 0⟩, line := 17, tgt := { art := ⟨17, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨18, 0⟩, line := 3, tgt := { art := ⟨17, 0⟩ } }
]

theorem ok_L528961_0_resolve : allResolve L528961.act ok_L528961_0 = true := by decide +kernel

/-- References from L528961 to L77675 that resolve (chunk 0). -/
def ok_L77675_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 17, tgt := { art := ⟨6, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 17, tgt := { art := ⟨50, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L77675_0_resolve : allResolve L77675.act ok_L77675_0 = true := by decide +kernel

end UaLaw.Refs.L528961
