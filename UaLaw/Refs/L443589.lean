import UaLaw.Acts.L443589
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про правовий режим воєнного стану". -/
namespace UaLaw.Refs.L443589
open UaLaw

/-- References from L443589 to L443589 that resolve (chunk 0). -/
def ok_L443589_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 19, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 19, tgt := { art := ⟨9, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 21, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 21, tgt := { art := ⟨9, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 23, tgt := { art := ⟨9, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨9, 0⟩, line := 23, tgt := { art := ⟨9, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 18, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 18, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 18, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 18, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 19, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 19, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 20, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 20, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨10, 0⟩, line := 30, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 32, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 34, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 36, tgt := { art := ⟨10, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨10, 0⟩, line := 38, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 38, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 40, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 40, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 46, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 49, tgt := { art := ⟨10, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨10, 0⟩, line := 51, tgt := { art := ⟨10, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨10, 0⟩, line := 54, tgt := { art := ⟨10, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨15, 0⟩, line := 78, tgt := { art := ⟨10, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨24, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L443589_0_resolve : allResolve L443589.act ok_L443589_0 = true := by decide +kernel

/-- References from L443589 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨20, 0⟩, line := 4, tgt := { art := ⟨64, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

end UaLaw.Refs.L443589
