import UaLaw.Acts.L126872

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про захист прав покупців сільськогосподарських машин". -/
namespace UaLaw.Refs.L126872
open UaLaw

/-- References from L126872 to L126872 that resolve (chunk 0). -/
def ok_L126872_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 18, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 10, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 5, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨15, 0⟩, line := 22, tgt := { art := ⟨15, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨15, 0⟩, line := 24, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L126872_0_resolve : allResolve L126872.act ok_L126872_0 = true := by decide +kernel

end UaLaw.Refs.L126872
