import UaLaw.Acts.L491166

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про регулювання господарської діяльності з озоноруйнівними речовинами та фторованими парниковими газами". -/
namespace UaLaw.Refs.L491166
open UaLaw

/-- References from L491166 to L491166 that resolve (chunk 0). -/
def ok_L491166_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 18, tgt := { art := ⟨8, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨1, 0⟩, line := 18, tgt := { art := ⟨8, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨2, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨2, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨2, 0⟩, line := 6, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨3, 0⟩, line := 39, tgt := { art := ⟨8, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨3, 0⟩, line := 39, tgt := { art := ⟨8, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨3, 0⟩, line := 40, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨4, 0⟩, line := 16, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨4, 0⟩, line := 22, tgt := { art := ⟨4, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 13, tgt := { art := ⟨7, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 15, tgt := { art := ⟨7, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨7, 0⟩, line := 16, tgt := { art := ⟨7, 0⟩, part := ⟨5, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨8, 0⟩, line := 17, tgt := { art := ⟨11, 0⟩ } },
  { src := ⟨10, 0⟩, line := 7, tgt := { art := ⟨10, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 3, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 4, tgt := { art := ⟨11, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 6, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 8, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨11, 0⟩, line := 9, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 10, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 19, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 20, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 20, tgt := { art := ⟨11, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨11, 0⟩, line := 21, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨11, 0⟩, line := 22, tgt := { art := ⟨10, 0⟩, part := ⟨1, 0⟩ } }
]

theorem ok_L491166_0_resolve : allResolve L491166.act ok_L491166_0 = true := by decide +kernel

end UaLaw.Refs.L491166
