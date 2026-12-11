import UaLaw.Acts.L74506

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про звільнення від оподаткування грошових коштів, які спрямовуються на проведення новорічно-різдвяних свят для дітей та на придбання дитячих святкових подарунків". -/
namespace UaLaw.Refs.L74506
open UaLaw

/-- References from L74506 to L74506 that resolve (chunk 0). -/
def ok_L74506_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 3, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L74506_0_resolve : allResolve L74506.act ok_L74506_0 = true := by decide +kernel

end UaLaw.Refs.L74506
