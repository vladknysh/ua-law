import UaLaw.Acts.L465044

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про доступ до об'єктів будівництва, транспорту, електроенергетики з метою розвитку електронних комунікаційних мереж". -/
namespace UaLaw.Refs.L465044
open UaLaw

/-- References from L465044 to L465044 that resolve (chunk 0). -/
def ok_L465044_0 : List Ref := [
  { src := ⟨14, 0⟩, line := 9, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 9, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨16, 0⟩, line := 15, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L465044_0_resolve : allResolve L465044.act ok_L465044_0 = true := by decide +kernel

end UaLaw.Refs.L465044
