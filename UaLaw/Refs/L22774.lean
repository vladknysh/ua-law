import UaLaw.Acts.L22774
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про пенсійне забезпечення осіб, звільнених з військової служби, та деяких інших осіб". -/
namespace UaLaw.Refs.L22774
open UaLaw

/-- References from L22774 to L22774 that resolve (chunk 0). -/
def ok_L22774_0 : List Ref := [
  { src := ⟨1, 2⟩, line := 3, tgt := { art := ⟨30, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨1, 2⟩, line := 12, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨1, 2⟩, line := 12, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨2, 0⟩, line := 8, tgt := { art := ⟨2, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨58, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 9, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨9, 0⟩, line := 11, tgt := { art := ⟨9, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨9, 0⟩, line := 11, tgt := { art := ⟨9, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨10, 0⟩, line := 3, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨12, 0⟩, line := 4, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 17, tgt := { art := ⟨17, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨12, 0⟩, line := 19, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨12, 0⟩, line := 19, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 0⟩, line := 25, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨12, 0⟩, line := 25, tgt := { art := ⟨5, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨15, 0⟩, line := 3, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨16, 0⟩, line := 5, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨17, 0⟩, line := 3, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨17, 0⟩, line := 32, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨17, 1⟩, line := 4, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨25, 0⟩, line := 3, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨30, 0⟩, line := 17, tgt := { art := ⟨20, 0⟩ } },
  { src := ⟨30, 0⟩, line := 17, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨30, 0⟩, line := 21, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨30, 0⟩, line := 21, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨42, 0⟩, line := 3, tgt := { art := ⟨19, 0⟩ } },
  { src := ⟨42, 0⟩, line := 3, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨42, 0⟩, line := 3, tgt := { art := ⟨27, 0⟩ } },
  { src := ⟨42, 0⟩, line := 3, tgt := { art := ⟨28, 0⟩ } },
  { src := ⟨43, 0⟩, line := 4, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨43, 0⟩, line := 4, tgt := { art := ⟨37, 0⟩ } },
  { src := ⟨43, 0⟩, line := 17, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨43, 0⟩, line := 27, tgt := { art := ⟨43, 0⟩, part := ⟨7, 0⟩ } },
  { src := ⟨43, 0⟩, line := 27, tgt := { art := ⟨43, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨43, 0⟩, line := 27, tgt := { art := ⟨43, 0⟩, part := ⟨9, 0⟩ } },
  { src := ⟨43, 0⟩, line := 27, tgt := { art := ⟨43, 0⟩, part := ⟨10, 0⟩ } },
  { src := ⟨43, 0⟩, line := 30, tgt := { art := ⟨43, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨45, 0⟩, line := 4, tgt := { art := ⟨44, 0⟩ } },
  { src := ⟨48, 0⟩, line := 5, tgt := { art := ⟨48, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨50, 0⟩, line := 5, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨50, 0⟩, line := 6, tgt := { art := ⟨12, 0⟩ } },
  { src := ⟨56, 0⟩, line := 4, tgt := { art := ⟨30, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨56, 0⟩, line := 5, tgt := { art := ⟨56, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨56, 0⟩, line := 5, tgt := { art := ⟨56, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨58, 0⟩, line := 3, tgt := { art := ⟨5, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨58, 0⟩, line := 3, tgt := { art := ⟨58, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨62, 0⟩, line := 3, tgt := { art := ⟨1, 2⟩ } },
  { src := ⟨64, 0⟩, line := 3, tgt := { art := ⟨63, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨64, 0⟩, line := 3, tgt := { art := ⟨63, 0⟩ } }
]

theorem ok_L22774_0_resolve : allResolve L22774.act ok_L22774_0 = true := by decide +kernel

/-- References from L22774 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨6, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨7, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨8, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨109, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨110, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨110, 2⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨111, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨111, 2⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨113, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨114, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨114, 1⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨258, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨258, 2⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨258, 3⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨258, 5⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨260, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨437, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨438, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨441, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨442, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨442, 1⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨447, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨6, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨7, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨8, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨109, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨110, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨110, 2⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨111, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨111, 2⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨113, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨114, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨114, 1⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨258, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨258, 2⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨258, 3⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨258, 5⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨260, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨437, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨438, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨441, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨442, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨442, 1⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨447, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.L22774
