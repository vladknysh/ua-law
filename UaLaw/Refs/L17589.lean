import UaLaw.Acts.L17589

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про заходи протидії незаконному обігу наркотичних засобів, психотропних речовин і прекурсорів та зловживанню ними". -/
namespace UaLaw.Refs.L17589
open UaLaw

/-- References from L17589 to L17589 that resolve (chunk 0). -/
def ok_L17589_0 : List Ref := [
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨7, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L17589_0_resolve : allResolve L17589.act ok_L17589_0 = true := by decide +kernel

end UaLaw.Refs.L17589
