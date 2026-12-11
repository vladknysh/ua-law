import UaLaw.Acts.L387872

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про деякі питання заборгованості підприємств оборонно-промислового комплексу - учасників Державного концерну "Укроборонпром" та забезпечення їх стабільного розвитку". -/
namespace UaLaw.Refs.L387872
open UaLaw

/-- References from L387872 to L387872 that resolve (chunk 0). -/
def ok_L387872_0 : List Ref := [
  { src := ⟨2, 1⟩, line := 10, tgt := { art := ⟨2, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨2, 1⟩, line := 10, tgt := { art := ⟨2, 1⟩, part := ⟨2, 0⟩ } },
  { src := ⟨2, 1⟩, line := 10, tgt := { art := ⟨2, 1⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L387872_0_resolve : allResolve L387872.act ok_L387872_0 = true := by decide +kernel

end UaLaw.Refs.L387872
