import UaLaw.Acts.L52860

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про усунення дискримінації в оподаткуванні суб'єктів господарювання, створених з використанням майна та коштів вітчизняного походження". -/
namespace UaLaw.Refs.L52860
open UaLaw

/-- References from L52860 to L52860 that resolve (chunk 0). -/
def ok_L52860_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L52860_0_resolve : allResolve L52860.act ok_L52860_0 = true := by decide +kernel

end UaLaw.Refs.L52860
