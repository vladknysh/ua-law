import UaLaw.Acts.L513640
import UaLaw.Acts.TsPK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Національну комісію, що здійснює державне регулювання у сферах електронних комунікацій, радіочастотного спектра та надання послуг поштового зв'язку". -/
namespace UaLaw.Refs.L513640
open UaLaw

/-- References from L513640 to L513640 that resolve (chunk 0). -/
def ok_L513640_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 153, tgt := { art := ⟨21, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨6, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨8, 0⟩, line := 31, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨8, 0⟩, line := 40, tgt := { art := ⟨8, 0⟩, part := ⟨17, 0⟩ } },
  { src := ⟨8, 0⟩, line := 43, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩ } },
  { src := ⟨9, 0⟩, line := 15, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨9, 0⟩, line := 15, tgt := { art := ⟨12, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 16, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 21, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 21, tgt := { art := ⟨9, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 7, tgt := { art := ⟨15, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨21, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨21, 0⟩, line := 6, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L513640_0_resolve : allResolve L513640.act ok_L513640_0 = true := by decide +kernel

/-- References from L513640 to TsPK that resolve (chunk 0). -/
def ok_TsPK_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 14, tgt := { art := ⟨291, 0⟩ } }
]

theorem ok_TsPK_0_resolve : allResolve TsPK.act ok_TsPK_0 = true := by decide +kernel

end UaLaw.Refs.L513640
