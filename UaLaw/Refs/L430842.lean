import UaLaw.Acts.L430842
import UaLaw.Acts.L126099
import UaLaw.Acts.L433082

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про санкції". -/
namespace UaLaw.Refs.L430842
open UaLaw

/-- References from L430842 to L430842 that resolve (chunk 0). -/
def ok_L430842_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 4, tgt := { art := ⟨3, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨3, 0⟩, line := 10, tgt := { art := ⟨3, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨4, 0⟩, line := 48, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨5, 0⟩, line := 4, tgt := { art := ⟨5, 1⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 1⟩ } },
  { src := ⟨5, 0⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨6, 1⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨12, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨13, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨14, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨15, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨16, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨17, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨18, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨19, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨20, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨21, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨23, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 1⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 2⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 3⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 4⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 5⟩ } },
  { src := ⟨5, 0⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨25, 0⟩ } },
  { src := ⟨5, 0⟩, line := 10, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨5, 0⟩, line := 10, tgt := { art := ⟨5, 1⟩ } },
  { src := ⟨5, 0⟩, line := 14, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨24, 0⟩ } },
  { src := ⟨5, 0⟩, line := 16, tgt := { art := ⟨5, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 1⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨5, 1⟩, line := 6, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨5, 1⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨5, 1⟩, line := 28, tgt := { art := ⟨5, 1⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨5, 1⟩, line := 37, tgt := { art := ⟨5, 1⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 1⟩, line := 37, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨5, 1⟩, line := 39, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨5, 1⟩, line := 47, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨5, 2⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨5, 2⟩, line := 3, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨5, 2⟩, line := 4, tgt := { art := ⟨5, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 2⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨5, 2⟩, line := 4, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨5, 2⟩, line := 5, tgt := { art := ⟨5, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 2⟩, line := 6, tgt := { art := ⟨5, 2⟩, part := ⟨1, 0⟩ } },
  { src := ⟨5, 2⟩, line := 7, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨5, 2⟩, line := 7, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨5, 2⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨5, 2⟩, line := 8, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨5, 4⟩, line := 9, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨5, 4⟩, line := 11, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨5, 4⟩, line := 17, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨5, 4⟩, line := 17, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨5, 4⟩, line := 46, tgt := { art := ⟨5, 4⟩, part := ⟨4, 0⟩ } },
  { src := ⟨5, 4⟩, line := 49, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 1⟩ } },
  { src := ⟨5, 4⟩, line := 58, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨5, 4⟩, line := 58, tgt := { art := ⟨4, 0⟩, part := ⟨1, 0⟩, point := some ⟨11, 0⟩ } }
]

theorem ok_L430842_0_resolve : allResolve L430842.act ok_L430842_0 = true := by decide +kernel

/-- References from L430842 to L126099 that resolve (chunk 0). -/
def ok_L126099_0 : List Ref := [
  { src := ⟨5, 1⟩, line := 6, tgt := { art := ⟨17, 0⟩ } }
]

theorem ok_L126099_0_resolve : allResolve L126099.act ok_L126099_0 = true := by decide +kernel

/-- References from L430842 to L433082 that resolve (chunk 0). -/
def ok_L433082_0 : List Ref := [
  { src := ⟨5, 2⟩, line := 10, tgt := { art := ⟨1, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L433082_0_resolve : allResolve L433082.act ok_L433082_0 = true := by decide +kernel

end UaLaw.Refs.L430842
