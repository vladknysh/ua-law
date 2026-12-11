import UaLaw.Acts.L53755

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про заборону на проведення суцільних рубок у гірських ялицево-букових лісах Карпатського регіону". -/
namespace UaLaw.Refs.L53755
open UaLaw

/-- References from L53755 to L53755 that resolve (chunk 0). -/
def ok_L53755_0 : List Ref := [
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩ } },
  { src := ⟨8, 0⟩, line := 4, tgt := { art := ⟨6, 0⟩ } }
]

theorem ok_L53755_0_resolve : allResolve L53755.act ok_L53755_0 = true := by decide +kernel

end UaLaw.Refs.L53755
