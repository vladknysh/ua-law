import UaLaw.Acts.L56434
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про правовий режим надзвичайного стану". -/
namespace UaLaw.Refs.L56434
open UaLaw

/-- References from L56434 to L56434 that resolve (chunk 0). -/
def ok_L56434_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨6, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨14, 0⟩, line := 6, tgt := { art := ⟨14, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨14, 0⟩, line := 8, tgt := { art := ⟨14, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨18, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨18, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨18, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨18, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨18, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨18, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨20, 0⟩, line := 5, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨20, 0⟩, line := 7, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩, point := some ⟨6, 0⟩ } }
]

theorem ok_L56434_0_resolve : allResolve L56434.act ok_L56434_0 = true := by decide +kernel

/-- References from L56434 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨64, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

end UaLaw.Refs.L56434
