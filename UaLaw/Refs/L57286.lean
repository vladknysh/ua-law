import UaLaw.Acts.L57286
import UaLaw.Acts.L512022

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про перевезення небезпечних вантажів". -/
namespace UaLaw.Refs.L57286
open UaLaw

/-- References from L57286 to L57286 that resolve (chunk 0). -/
def ok_L57286_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 15, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨7, 0⟩, line := 15, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨7, 0⟩, line := 15, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨8, 0⟩, line := 18, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨8, 0⟩, line := 18, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨8, 0⟩, line := 18, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨9, 0⟩, line := 10, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨9, 0⟩, line := 10, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨9, 0⟩, line := 10, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨13, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨18, 0⟩, line := 3, tgt := { art := ⟨13, 0⟩ } },
  { src := ⟨18, 0⟩, line := 3, tgt := { art := ⟨15, 0⟩ } },
  { src := ⟨18, 0⟩, line := 3, tgt := { art := ⟨16, 0⟩ } }
]

theorem ok_L57286_0_resolve : allResolve L57286.act ok_L57286_0 = true := by decide +kernel

/-- References from L57286 to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨22, 0⟩, line := 3, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

end UaLaw.Refs.L57286
