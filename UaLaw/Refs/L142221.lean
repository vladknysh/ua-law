import UaLaw.Acts.L142221
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про ратифікацію Конвенції Організації Об'єднаних Націй проти транснаціональної організованої злочинності та протоколів, що її доповнюють (Протоколу про попередження і припинення торгівлі людьми, особливо жінками і дітьми, і покарання за неї і Протоколу проти незаконного ввозу мігрантів по суші, морю і повітрю)". -/
namespace UaLaw.Refs.L142221
open UaLaw

/-- References from L142221 to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨1, 0⟩, line := 7, tgt := { art := ⟨12, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨1, 0⟩, line := 7, tgt := { art := ⟨12, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨1, 0⟩, line := 15, tgt := { art := ⟨255, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.L142221
