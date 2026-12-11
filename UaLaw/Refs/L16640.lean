import UaLaw.Acts.L16640

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про визначення розміру збитків, завданих підприємству, установі, організації розкраданням, знищенням (псуванням), недостачею або втратою дорогоцінних металів, дорогоцінного каміння та валютних цінностей". -/
namespace UaLaw.Refs.L16640
open UaLaw

/-- References from L16640 to L16640 that resolve (chunk 0). -/
def ok_L16640_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 2, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 2, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 2, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 2, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L16640_0_resolve : allResolve L16640.act ok_L16640_0 = true := by decide +kernel

end UaLaw.Refs.L16640
