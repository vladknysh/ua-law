import UaLaw.Acts.L22614

set_option maxRecDepth 100000

/-! Cross-references found in Закон України "Про вступ України до Міжнародного валютного фонду, Міжнародного банку реконструкції та розвитку, Міжнародної фінансової корпорації, Міжнародної асоціації розвитку та Багатостороннього агентства по гарантіях інвестицій". -/
namespace UaLaw.Refs.L22614
open UaLaw

/-- References from L22614 to L22614 that resolve (chunk 0). -/
def ok_L22614_0 : List Ref := [
  { src := ⟨9, 0⟩, line := 2, tgt := { art := ⟨1, 0⟩ } }
]

theorem ok_L22614_0_resolve : allResolve L22614.act ok_L22614_0 = true := by decide +kernel

end UaLaw.Refs.L22614
