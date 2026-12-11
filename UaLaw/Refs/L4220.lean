import UaLaw.Acts.L4220

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про статус ветеранів військової служби, ветеранів органів внутрішніх справ, ветеранів Національної поліції і деяких інших осіб та їх соціальний захист". -/
namespace UaLaw.Refs.L4220
open UaLaw

/-- References from L4220 to L4220 that resolve (chunk 0). -/
def ok_L4220_0 : List Ref := [
  { src := ⟨4, 1⟩, line := 4, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, point := some ⟨7, 0⟩ } },
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨7, 0⟩, line := 5, tgt := { art := ⟨6, 0⟩, point := some ⟨9, 0⟩ } },
  { src := ⟨7, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨7, 0⟩, line := 6, tgt := { art := ⟨6, 0⟩, point := some ⟨11, 0⟩ } }
]

theorem ok_L4220_0_resolve : allResolve L4220.act ok_L4220_0 = true := by decide +kernel

end UaLaw.Refs.L4220
