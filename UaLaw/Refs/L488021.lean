import UaLaw.Acts.L488021
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про особливу процедуру усунення Президента України з поста (імпічмент)". -/
namespace UaLaw.Refs.L488021
open UaLaw

/-- References from L488021 to L488021 that resolve (chunk 0). -/
def ok_L488021_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 16, tgt := { art := ⟨4, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 19, tgt := { art := ⟨5, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨12, 0⟩, line := 3, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 10, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨12, 0⟩, line := 10, tgt := { art := ⟨12, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨12, 0⟩, line := 10, tgt := { art := ⟨12, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 9, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 7, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 8, tgt := { art := ⟨14, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 5, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 6, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨15, 0⟩, line := 7, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨15, 0⟩, line := 7, tgt := { art := ⟨13, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 4, tgt := { art := ⟨12, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨17, 0⟩, line := 5, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨18, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨18, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨19, 0⟩, line := 8, tgt := { art := ⟨22, 0⟩ } }
]

theorem ok_L488021_0_resolve : allResolve L488021.act ok_L488021_0 = true := by decide +kernel

/-- References from L488021 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨111, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨21, 0⟩, line := 10, tgt := { art := ⟨112, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

end UaLaw.Refs.L488021
