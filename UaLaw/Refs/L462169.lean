import UaLaw.Acts.L462169

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про Національну комісію, що здійснює державне регулювання у сферах енергетики та комунальних послуг". -/
namespace UaLaw.Refs.L462169
open UaLaw

/-- References from L462169 to L462169 that resolve (chunk 0). -/
def ok_L462169_0 : List Ref := [
  { src := ⟨2, 0⟩, line := 15, tgt := { art := ⟨2, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨8, 0⟩, line := 77, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨12, 0⟩, line := 18, tgt := { art := ⟨14, 0⟩ } },
  { src := ⟨13, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 10, tgt := { art := ⟨16, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨20, 1⟩, line := 16, tgt := { art := ⟨20, 2⟩ } },
  { src := ⟨22, 0⟩, line := 19, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨22, 0⟩, line := 25, tgt := { art := ⟨13, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L462169_0_resolve : allResolve L462169.act ok_L462169_0 = true := by decide +kernel

end UaLaw.Refs.L462169
