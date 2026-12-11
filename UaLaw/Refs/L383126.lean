import UaLaw.Acts.L383126
import UaLaw.Acts.Konstytutsiia

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про організації роботодавців, їх об'єднання, права і гарантії їх діяльності". -/
namespace UaLaw.Refs.L383126
open UaLaw

/-- References from L383126 to L383126 that resolve (chunk 0). -/
def ok_L383126_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L383126_0_resolve : allResolve L383126.act ok_L383126_0 = true := by decide +kernel

/-- References from L383126 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 7, tgt := { art := ⟨133, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

end UaLaw.Refs.L383126
