import UaLaw.Acts.L51919
import UaLaw.Acts.L77675
import UaLaw.Acts.L23101

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про дозвільну діяльність у сфері використання ядерної енергії". -/
namespace UaLaw.Refs.L51919
open UaLaw

/-- References from L51919 to L51919 that resolve (chunk 0). -/
def ok_L51919_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 19, tgt := { art := ⟨12, 0⟩, part := ⟨13, 0⟩ } },
  { src := ⟨14, 0⟩, line := 43, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨14, 0⟩, line := 43, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨16, 1⟩, line := 5, tgt := { art := ⟨16, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 1⟩, line := 6, tgt := { art := ⟨17, 1⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L51919_0_resolve : allResolve L51919.act ok_L51919_0 = true := by decide +kernel

/-- References from L51919 to L77675 that resolve (chunk 0). -/
def ok_L77675_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 21, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L77675_0_resolve : allResolve L77675.act ok_L77675_0 = true := by decide +kernel

/-- References from L51919 to L23101 that resolve (chunk 0). -/
def ok_L23101_0 : List Ref := [
  { src := ⟨12, 0⟩, line := 21, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L23101_0_resolve : allResolve L23101.act ok_L23101_0 = true := by decide +kernel

end UaLaw.Refs.L51919
