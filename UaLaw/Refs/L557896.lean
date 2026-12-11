import UaLaw.Acts.L557896
import UaLaw.Acts.VK
import UaLaw.Acts.L467549

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про стимулювання економічного розвитку галузі рибного господарства". -/
namespace UaLaw.Refs.L557896
open UaLaw

/-- References from L557896 to L557896 that resolve (chunk 0). -/
def ok_L557896_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 11, tgt := { art := ⟨6, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨7, 0⟩, line := 14, tgt := { art := ⟨6, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 29, tgt := { art := ⟨5, 0⟩ } },
  { src := ⟨9, 0⟩, line := 29, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨9, 0⟩, line := 30, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨16, 0⟩, line := 6, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨16, 0⟩, line := 7, tgt := { art := ⟨17, 0⟩ } },
  { src := ⟨16, 0⟩, line := 9, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 10, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨16, 0⟩, line := 15, tgt := { art := ⟨16, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L557896_0_resolve : allResolve L557896.act ok_L557896_0 = true := by decide +kernel

/-- References from L557896 to VK that resolve (chunk 0). -/
def ok_VK_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 11, tgt := { art := ⟨51, 0⟩ } },
  { src := ⟨6, 0⟩, line := 19, tgt := { art := ⟨51, 0⟩ } }
]

theorem ok_VK_0_resolve : allResolve VK.act ok_VK_0 = true := by decide +kernel

/-- References from L557896 to L467549 that resolve (chunk 0). -/
def ok_L467549_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 5, tgt := { art := ⟨3, 0⟩ } }
]

theorem ok_L467549_0_resolve : allResolve L467549.act ok_L467549_0 = true := by decide +kernel

end UaLaw.Refs.L557896
