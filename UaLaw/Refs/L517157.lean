import UaLaw.Acts.L517157
import UaLaw.Acts.L433082
import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.KUpAP

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про засади державної антикорупційної політики на 2021-2025 роки". -/
namespace UaLaw.Refs.L517157
open UaLaw

/-- References from L517157 to L433082 that resolve (chunk 0). -/
def ok_L433082_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 36, tgt := { art := ⟨19, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L433082_0_resolve : allResolve L433082.act ok_L433082_0 = true := by decide +kernel

/-- References from L517157 to Konstytutsiia that resolve (chunk 0). -/
def ok_Konstytutsiia_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 222, tgt := { art := ⟨126, 0⟩ } }
]

theorem ok_Konstytutsiia_0_resolve : allResolve Konstytutsiia.act ok_Konstytutsiia_0 = true := by decide +kernel

/-- References from L517157 to KUpAP that resolve (chunk 0). -/
def ok_KUpAP_0 : List Ref := [
  { src := ⟨5, 0⟩, line := 483, tgt := { art := ⟨172, 4⟩ } },
  { src := ⟨5, 0⟩, line := 483, tgt := { art := ⟨172, 5⟩ } },
  { src := ⟨5, 0⟩, line := 483, tgt := { art := ⟨172, 6⟩ } },
  { src := ⟨5, 0⟩, line := 483, tgt := { art := ⟨172, 7⟩ } },
  { src := ⟨5, 0⟩, line := 483, tgt := { art := ⟨172, 8⟩ } },
  { src := ⟨5, 0⟩, line := 483, tgt := { art := ⟨172, 801⟩ } },
  { src := ⟨5, 0⟩, line := 483, tgt := { art := ⟨172, 9⟩ } },
  { src := ⟨5, 0⟩, line := 483, tgt := { art := ⟨212, 15⟩ } },
  { src := ⟨5, 0⟩, line := 483, tgt := { art := ⟨212, 16⟩ } },
  { src := ⟨5, 0⟩, line := 483, tgt := { art := ⟨212, 17⟩ } },
  { src := ⟨5, 0⟩, line := 483, tgt := { art := ⟨212, 18⟩ } },
  { src := ⟨5, 0⟩, line := 483, tgt := { art := ⟨212, 19⟩ } },
  { src := ⟨5, 0⟩, line := 483, tgt := { art := ⟨212, 20⟩ } },
  { src := ⟨5, 0⟩, line := 483, tgt := { art := ⟨212, 21⟩ } }
]

theorem ok_KUpAP_0_resolve : allResolve KUpAP.act ok_KUpAP_0 = true := by decide +kernel

end UaLaw.Refs.L517157
