import UaLaw.Acts.KVK
import UaLaw.Acts.KK
import UaLaw.Acts.KPK
import UaLaw.Acts.L129651
import UaLaw.Acts.L18215

set_option maxRecDepth 100000

/-! Cross-references found in Кримінально-виконавчий кодекс України. -/
namespace UaLaw.Refs.KVK
open UaLaw

/-- References from KVK to KVK that resolve (chunk 0). -/
def ok_KVK_0 : List Ref := [
  { src := ⟨6, 1⟩, line := 10, tgt := { art := ⟨6, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨8, 0⟩, line := 27, tgt := { art := ⟨134, 0⟩, part := ⟨15, 0⟩ } },
  { src := ⟨8, 0⟩, line := 46, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨13, 0⟩, line := 11, tgt := { art := ⟨57, 0⟩ } },
  { src := ⟨18, 0⟩, line := 7, tgt := { art := ⟨147, 0⟩ } },
  { src := ⟨20, 1⟩, line := 3, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨21, 0⟩, line := 6, tgt := { art := ⟨21, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨22, 0⟩, line := 4, tgt := { art := ⟨22, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 22, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨24, 0⟩, line := 24, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 25, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 27, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 28, tgt := { art := ⟨24, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨24, 0⟩, line := 29, tgt := { art := ⟨24, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 7, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨26, 0⟩, line := 14, tgt := { art := ⟨26, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨35, 0⟩, line := 4, tgt := { art := ⟨34, 0⟩ } },
  { src := ⟨49, 3⟩, line := 3, tgt := { art := ⟨49, 1⟩ } },
  { src := ⟨49, 3⟩, line := 5, tgt := { art := ⟨49, 1⟩ } },
  { src := ⟨49, 3⟩, line := 5, tgt := { art := ⟨49, 1⟩ } },
  { src := ⟨55, 0⟩, line := 10, tgt := { art := ⟨55, 0⟩, part := ⟨8, 0⟩ } },
  { src := ⟨57, 0⟩, line := 9, tgt := { art := ⟨57, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨57, 0⟩, line := 9, tgt := { art := ⟨57, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨59, 0⟩, line := 9, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨59, 0⟩, line := 40, tgt := { art := ⟨59, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨60, 1⟩, line := 5, tgt := { art := ⟨60, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨69, 0⟩, line := 16, tgt := { art := ⟨134, 0⟩ } },
  { src := ⟨69, 0⟩, line := 16, tgt := { art := ⟨135, 0⟩ } },
  { src := ⟨70, 0⟩, line := 3, tgt := { art := ⟨67, 0⟩ } },
  { src := ⟨70, 0⟩, line := 3, tgt := { art := ⟨68, 0⟩ } },
  { src := ⟨70, 0⟩, line := 3, tgt := { art := ⟨70, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨70, 0⟩, line := 3, tgt := { art := ⟨70, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨73, 0⟩, line := 9, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨73, 0⟩, line := 10, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨73, 0⟩, line := 17, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨73, 0⟩, line := 18, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨73, 0⟩, line := 19, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨73, 0⟩, line := 20, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨73, 0⟩, line := 21, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨73, 0⟩, line := 22, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨87, 0⟩, line := 3, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨87, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨93, 0⟩, line := 4, tgt := { art := ⟨86, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨95, 0⟩, line := 5, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨101, 0⟩, line := 13, tgt := { art := ⟨132, 0⟩ } },
  { src := ⟨101, 0⟩, line := 13, tgt := { art := ⟨134, 0⟩ } },
  { src := ⟨109, 0⟩, line := 7, tgt := { art := ⟨109, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨110, 0⟩, line := 6, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨110, 0⟩, line := 7, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨110, 0⟩, line := 8, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨110, 0⟩, line := 13, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨110, 0⟩, line := 14, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨110, 0⟩, line := 15, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨110, 0⟩, line := 16, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨110, 0⟩, line := 17, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨110, 0⟩, line := 18, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨115, 1⟩, line := 26, tgt := { art := ⟨115, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨121, 0⟩, line := 5, tgt := { art := ⟨121, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨122, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨134, 0⟩, line := 10, tgt := { art := ⟨133, 0⟩ } },
  { src := ⟨134, 0⟩, line := 15, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨135, 0⟩, line := 16, tgt := { art := ⟨135, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨138, 0⟩, line := 10, tgt := { art := ⟨99, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨143, 0⟩, line := 11, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨144, 0⟩, line := 3, tgt := { art := ⟨130, 0⟩ } },
  { src := ⟨145, 0⟩, line := 9, tgt := { art := ⟨143, 0⟩ } },
  { src := ⟨145, 0⟩, line := 12, tgt := { art := ⟨134, 0⟩ } },
  { src := ⟨145, 0⟩, line := 12, tgt := { art := ⟨135, 0⟩ } },
  { src := ⟨146, 0⟩, line := 3, tgt := { art := ⟨135, 0⟩ } },
  { src := ⟨151, 0⟩, line := 4, tgt := { art := ⟨107, 0⟩ } },
  { src := ⟨151, 0⟩, line := 13, tgt := { art := ⟨8, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨151, 1⟩, line := 3, tgt := { art := ⟨100, 0⟩ } }
]

theorem ok_KVK_0_resolve : allResolve KVK.act ok_KVK_0 = true := by decide +kernel

/-- References from KVK to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨18, 0⟩, line := 7, tgt := { art := ⟨82, 0⟩ } },
  { src := ⟨18, 0⟩, line := 9, tgt := { art := ⟨82, 0⟩ } },
  { src := ⟨18, 0⟩, line := 11, tgt := { art := ⟨82, 0⟩ } },
  { src := ⟨18, 0⟩, line := 11, tgt := { art := ⟨255, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨18, 0⟩, line := 11, tgt := { art := ⟨255, 1⟩ } },
  { src := ⟨18, 0⟩, line := 11, tgt := { art := ⟨255, 2⟩ } },
  { src := ⟨26, 0⟩, line := 16, tgt := { art := ⟨53, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨40, 0⟩, line := 5, tgt := { art := ⟨389, 0⟩ } },
  { src := ⟨46, 0⟩, line := 13, tgt := { art := ⟨389, 0⟩ } },
  { src := ⟨49, 2⟩, line := 4, tgt := { art := ⟨72, 0⟩ } },
  { src := ⟨49, 3⟩, line := 4, tgt := { art := ⟨389, 0⟩ } },
  { src := ⟨58, 0⟩, line := 4, tgt := { art := ⟨72, 0⟩ } },
  { src := ⟨60, 1⟩, line := 4, tgt := { art := ⟨109, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨60, 1⟩, line := 4, tgt := { art := ⟨109, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨60, 1⟩, line := 4, tgt := { art := ⟨258, 2⟩ } },
  { src := ⟨60, 1⟩, line := 5, tgt := { art := ⟨109, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨60, 1⟩, line := 5, tgt := { art := ⟨109, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨60, 1⟩, line := 5, tgt := { art := ⟨258, 2⟩ } },
  { src := ⟨68, 0⟩, line := 12, tgt := { art := ⟨390, 0⟩ } },
  { src := ⟨71, 0⟩, line := 6, tgt := { art := ⟨72, 0⟩ } },
  { src := ⟨92, 0⟩, line := 10, tgt := { art := ⟨255, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨92, 0⟩, line := 10, tgt := { art := ⟨255, 1⟩ } },
  { src := ⟨92, 0⟩, line := 10, tgt := { art := ⟨255, 2⟩ } },
  { src := ⟨92, 0⟩, line := 12, tgt := { art := ⟨111, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨92, 0⟩, line := 12, tgt := { art := ⟨111, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨92, 0⟩, line := 12, tgt := { art := ⟨111, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨92, 0⟩, line := 12, tgt := { art := ⟨111, 1⟩, part := ⟨6, 0⟩ } },
  { src := ⟨92, 0⟩, line := 12, tgt := { art := ⟨111, 1⟩, part := ⟨7, 0⟩ } },
  { src := ⟨92, 0⟩, line := 12, tgt := { art := ⟨111, 1⟩, part := ⟨8, 0⟩ } },
  { src := ⟨92, 0⟩, line := 12, tgt := { art := ⟨111, 0⟩ } },
  { src := ⟨92, 0⟩, line := 12, tgt := { art := ⟨111, 2⟩ } },
  { src := ⟨92, 0⟩, line := 12, tgt := { art := ⟨113, 0⟩ } },
  { src := ⟨92, 0⟩, line := 12, tgt := { art := ⟨114, 0⟩ } },
  { src := ⟨92, 0⟩, line := 12, tgt := { art := ⟨114, 1⟩ } },
  { src := ⟨92, 0⟩, line := 12, tgt := { art := ⟨114, 2⟩ } },
  { src := ⟨92, 0⟩, line := 12, tgt := { art := ⟨436, 2⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨6, 0⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨7, 0⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨111, 1⟩, part := ⟨8, 0⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨109, 0⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨110, 0⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨110, 2⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨111, 0⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨111, 2⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨113, 0⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨114, 0⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨114, 1⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨258, 0⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨258, 2⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨258, 3⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨258, 5⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨260, 0⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨437, 0⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨438, 0⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨441, 0⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨442, 0⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨442, 1⟩ } },
  { src := ⟨122, 0⟩, line := 4, tgt := { art := ⟨447, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨111, 1⟩, part := ⟨3, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨111, 1⟩, part := ⟨4, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨111, 1⟩, part := ⟨5, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨111, 1⟩, part := ⟨6, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨111, 1⟩, part := ⟨7, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨111, 1⟩, part := ⟨8, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨109, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨110, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨110, 2⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨111, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨111, 2⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨113, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨114, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨114, 1⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨258, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨258, 2⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨258, 3⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨258, 5⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨260, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨437, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨438, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨441, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨442, 0⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨442, 1⟩ } },
  { src := ⟨122, 0⟩, line := 5, tgt := { art := ⟨447, 0⟩ } },
  { src := ⟨140, 0⟩, line := 7, tgt := { art := ⟨82, 0⟩ } },
  { src := ⟨140, 0⟩, line := 15, tgt := { art := ⟨255, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨140, 0⟩, line := 15, tgt := { art := ⟨255, 1⟩ } },
  { src := ⟨140, 0⟩, line := 15, tgt := { art := ⟨255, 2⟩ } },
  { src := ⟨141, 0⟩, line := 9, tgt := { art := ⟨83, 0⟩ } },
  { src := ⟨154, 1⟩, line := 3, tgt := { art := ⟨81, 1⟩ } },
  { src := ⟨154, 1⟩, line := 10, tgt := { art := ⟨81, 1⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

/-- References from KVK to KPK that resolve (chunk 0). -/
def ok_KPK_0 : List Ref := [
  { src := ⟨73, 0⟩, line := 17, tgt := { art := ⟨50, 0⟩ } },
  { src := ⟨110, 0⟩, line := 6, tgt := { art := ⟨50, 0⟩ } },
  { src := ⟨110, 0⟩, line := 13, tgt := { art := ⟨50, 0⟩ } }
]

theorem ok_KPK_0_resolve : allResolve KPK.act ok_KPK_0 = true := by decide +kernel

/-- References from KVK to L129651 that resolve (chunk 0). -/
def ok_L129651_0 : List Ref := [
  { src := ⟨118, 0⟩, line := 8, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨156, 0⟩, line := 6, tgt := { art := ⟨26, 0⟩ } }
]

theorem ok_L129651_0_resolve : allResolve L129651.act ok_L129651_0 = true := by decide +kernel

/-- References from KVK to L18215 that resolve (chunk 0). -/
def ok_L18215_0 : List Ref := [
  { src := ⟨158, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨159, 0⟩, line := 3, tgt := { art := ⟨3, 0⟩ } },
  { src := ⟨159, 0⟩, line := 7, tgt := { art := ⟨9, 0⟩ } },
  { src := ⟨159, 0⟩, line := 7, tgt := { art := ⟨10, 0⟩ } },
  { src := ⟨159, 0⟩, line := 7, tgt := { art := ⟨11, 0⟩ } }
]

theorem ok_L18215_0_resolve : allResolve L18215.act ok_L18215_0 = true := by decide +kernel

end UaLaw.Refs.KVK
