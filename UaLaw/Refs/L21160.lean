import UaLaw.Acts.L21160
import UaLaw.Acts.L457901
import UaLaw.Acts.L137543
import UaLaw.Acts.L374963
import UaLaw.Acts.L512022
import UaLaw.Acts.L23314

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про дорожній рух". -/
namespace UaLaw.Refs.L21160
open UaLaw

/-- References from L21160 to L21160 that resolve (chunk 0). -/
def ok_L21160_0 : List Ref := [
  { src := ⟨6, 0⟩, line := 32, tgt := { art := ⟨6, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 1⟩, line := 5, tgt := { art := ⟨26, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 1⟩, line := 7, tgt := { art := ⟨26, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 1⟩, line := 8, tgt := { art := ⟨26, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 1⟩, line := 10, tgt := { art := ⟨26, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨35, 0⟩, line := 19, tgt := { art := ⟨35, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨52, 2⟩, line := 4, tgt := { art := ⟨52, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨53, 1⟩, line := 4, tgt := { art := ⟨53, 1⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L21160_0_resolve : allResolve L21160.act ok_L21160_0 = true := by decide +kernel

/-- References from L21160 to L457901 that resolve (chunk 0). -/
def ok_L457901_0 : List Ref := [
  { src := ⟨34, 0⟩, line := 17, tgt := { art := ⟨61, 0⟩ } }
]

theorem ok_L457901_0_resolve : allResolve L457901.act ok_L457901_0 = true := by decide +kernel

/-- References from L21160 to L137543 that resolve (chunk 0). -/
def ok_L137543_0 : List Ref := [
  { src := ⟨34, 0⟩, line := 18, tgt := { art := ⟨30, 0⟩ } }
]

theorem ok_L137543_0_resolve : allResolve L137543.act ok_L137543_0 = true := by decide +kernel

/-- References from L21160 to L374963 that resolve (chunk 0). -/
def ok_L374963_0 : List Ref := [
  { src := ⟨34, 0⟩, line := 20, tgt := { art := ⟨52, 0⟩, part := ⟨5, 0⟩ } }
]

theorem ok_L374963_0_resolve : allResolve L374963.act ok_L374963_0 = true := by decide +kernel

/-- References from L21160 to L512022 that resolve (chunk 0). -/
def ok_L512022_0 : List Ref := [
  { src := ⟨46, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩ } }
]

theorem ok_L512022_0_resolve : allResolve L512022.act ok_L512022_0 = true := by decide +kernel

/-- References from L21160 to L23314 that resolve (chunk 0). -/
def ok_L23314_0 : List Ref := [
  { src := ⟨52, 2⟩, line := 4, tgt := { art := ⟨30, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨52, 2⟩, line := 4, tgt := { art := ⟨30, 0⟩, part := ⟨7, 0⟩ } }
]

theorem ok_L23314_0_resolve : allResolve L23314.act ok_L23314_0 = true := by decide +kernel

end UaLaw.Refs.L21160
