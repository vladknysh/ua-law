import UaLaw.Acts.L23331
import UaLaw.Acts.L345848

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про правовий режим території, що зазнала радіоактивного забруднення внаслідок Чорнобильської катастрофи". -/
namespace UaLaw.Refs.L23331
open UaLaw

/-- References from L23331 to L23331 that resolve (chunk 0). -/
def ok_L23331_0 : List Ref := [
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨3, 0⟩, line := 4, tgt := { art := ⟨2, 0⟩, point := some ⟨2, 0⟩ } }
]

theorem ok_L23331_0_resolve : allResolve L23331.act ok_L23331_0 = true := by decide +kernel

/-- References from L23331 to L345848 that resolve (chunk 0). -/
def ok_L345848_0 : List Ref := [
  { src := ⟨12, 1⟩, line := 9, tgt := { art := ⟨24, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨12, 1⟩, line := 9, tgt := { art := ⟨24, 0⟩, part := ⟨4, 0⟩ } }
]

theorem ok_L345848_0_resolve : allResolve L345848.act ok_L345848_0 = true := by decide +kernel

end UaLaw.Refs.L23331
