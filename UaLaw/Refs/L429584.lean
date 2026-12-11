import UaLaw.Acts.L429584
import UaLaw.Acts.L525291
import UaLaw.Acts.L432363
import UaLaw.Acts.L433082
import UaLaw.Acts.L20722
import UaLaw.Acts.BK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про вищу освіту". -/
namespace UaLaw.Refs.L429584
open UaLaw

/-- References from L429584 to L429584 that resolve (chunk 0). -/
def ok_L429584_0 : List Ref := [
  { src := ⟨9, 1⟩, line := 10, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨13, 0⟩, line := 30, tgt := { art := ⟨6, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨19, 0⟩, line := 14, tgt := { art := ⟨19, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨24, 0⟩, line := 38, tgt := { art := ⟨24, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨36, 0⟩, line := 30, tgt := { art := ⟨36, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨36, 0⟩, line := 30, tgt := { art := ⟨36, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨44, 0⟩, line := 19, tgt := { art := ⟨44, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨44, 0⟩, line := 21, tgt := { art := ⟨44, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L429584_0_resolve : allResolve L429584.act ok_L429584_0 = true := by decide +kernel

/-- References from L429584 to L525291 that resolve (chunk 0). -/
def ok_L525291_0 : List Ref := [
  { src := ⟨13, 0⟩, line := 56, tgt := { art := ⟨4, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_L525291_0_resolve : allResolve L525291.act ok_L525291_0 = true := by decide +kernel

/-- References from L429584 to L432363 that resolve (chunk 0). -/
def ok_L432363_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 24, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨19, 0⟩, line := 24, tgt := { art := ⟨1, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨42, 0⟩, line := 13, tgt := { art := ⟨1, 0⟩, part := ⟨3, 0⟩ } }
]

theorem ok_L432363_0_resolve : allResolve L432363.act ok_L432363_0 = true := by decide +kernel

/-- References from L429584 to L433082 that resolve (chunk 0). -/
def ok_L433082_0 : List Ref := [
  { src := ⟨19, 0⟩, line := 28, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } }
]

theorem ok_L433082_0_resolve : allResolve L433082.act ok_L433082_0 = true := by decide +kernel

/-- References from L429584 to L20722 that resolve (chunk 0). -/
def ok_L20722_0 : List Ref := [
  { src := ⟨44, 0⟩, line := 50, tgt := { art := ⟨10, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨72, 2⟩, line := 11, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨72, 2⟩, line := 11, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨72, 2⟩, line := 11, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨72, 2⟩, line := 11, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨72, 2⟩, line := 11, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨72, 2⟩, line := 11, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨72, 2⟩, line := 11, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨72, 2⟩, line := 11, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨72, 2⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨72, 2⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨72, 2⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨72, 2⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨72, 2⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨72, 2⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨72, 2⟩, line := 12, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨72, 2⟩, line := 13, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨72, 2⟩, line := 14, tgt := { art := ⟨16, 1⟩ } },
  { src := ⟨72, 2⟩, line := 16, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨72, 2⟩, line := 16, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨72, 2⟩, line := 16, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨72, 2⟩, line := 16, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨72, 2⟩, line := 16, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨22, 0⟩ } },
  { src := ⟨72, 2⟩, line := 16, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨72, 2⟩, line := 16, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨72, 2⟩, line := 16, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨72, 2⟩, line := 17, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨72, 2⟩, line := 17, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨72, 2⟩, line := 17, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨72, 2⟩, line := 17, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨72, 2⟩, line := 17, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨72, 2⟩, line := 17, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨72, 2⟩, line := 17, tgt := { art := ⟨7, 0⟩, part := ⟨2, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨72, 2⟩, line := 18, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨72, 2⟩, line := 19, tgt := { art := ⟨16, 1⟩ } },
  { src := ⟨72, 2⟩, line := 20, tgt := { art := ⟨10, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨72, 2⟩, line := 43, tgt := { art := ⟨11, 0⟩ } }
]

theorem ok_L20722_0_resolve : allResolve L20722.act ok_L20722_0 = true := by decide +kernel

/-- References from L429584 to BK that resolve (chunk 0). -/
def ok_BK_0 : List Ref := [
  { src := ⟨70, 0⟩, line := 28, tgt := { art := ⟨16, 0⟩ } },
  { src := ⟨70, 0⟩, line := 28, tgt := { art := ⟨116, 0⟩, part := ⟨1, 0⟩, point := some ⟨27, 0⟩ } }
]

theorem ok_BK_0_resolve : allResolve BK.act ok_BK_0 = true := by decide +kernel

end UaLaw.Refs.L429584
