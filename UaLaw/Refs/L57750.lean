import UaLaw.Acts.L57750

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про списання та реструктуризацію податкової заборгованості платників податків - підприємств тракторобудування та комбайнобудування". -/
namespace UaLaw.Refs.L57750
open UaLaw

/-- References from L57750 to L57750 that resolve (chunk 0). -/
def ok_L57750_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨2, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 3, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨4, 0⟩, line := 6, tgt := { art := ⟨2, 0⟩ } }
]

theorem ok_L57750_0_resolve : allResolve L57750.act ok_L57750_0 = true := by decide +kernel

end UaLaw.Refs.L57750
