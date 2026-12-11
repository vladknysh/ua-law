import UaLaw.Acts.L4644
import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.KZpP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про порядок вирішення колективних трудових спорів (конфліктів)". -/
namespace UaLaw.Refs.L4644
open UaLaw

/-- References from L4644 to L4644 that resolve (chunk 0). -/
def ok_L4644_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 5, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨12, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨12, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨22, 0⟩, line := 5, tgt := { art := ⟨19, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨22, 0⟩, line := 6, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨22, 0⟩, line := 6, tgt := { art := ⟨24, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨22, 0⟩, line := 6, tgt := { art := ⟨24, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨25, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨31, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨31, 0⟩, line := 4, tgt := { art := ⟨16, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L4644_0_resolve : allResolve L4644.act ok_L4644_0 = true := by decide +kernel

/-- References from L4644 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨18, 0⟩, line := 3, tgt := { art := ⟨44, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L4644 to KZpP that resolve (chunk 0). -/
def ok_KZpP_0 : List Ref := [
  { src := ⟨32, 0⟩, line := 3, tgt := { art := ⟨43, 0⟩ } },
  { src := ⟨32, 0⟩, line := 3, tgt := { art := ⟨252, 0⟩ } }
]

theorem ok_KZpP_0_resolve : allResolve KZpP.act ok_KZpP_0 = true := by decide +kernel

end UaLaw.Refs.L4644
