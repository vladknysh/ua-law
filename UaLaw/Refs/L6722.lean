import UaLaw.Acts.L6722

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про державне регулювання видобутку, виробництва і використання дорогоцінних металів і дорогоцінного каміння та контроль за операціями з ними". -/
namespace UaLaw.Refs.L6722
open UaLaw

/-- References from L6722 to L6722 that resolve (chunk 0). -/
def ok_L6722_0 : List Ref := [
  { src := ⟨22, 0⟩, line := 16, tgt := { art := ⟨22, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L6722_0_resolve : allResolve L6722.act ok_L6722_0 = true := by decide +kernel

end UaLaw.Refs.L6722
