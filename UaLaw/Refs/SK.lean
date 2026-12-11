import UaLaw.Acts.SK
import UaLaw.Acts.TsK
import UaLaw.Acts.L457901
import UaLaw.Acts.KK

set_option maxRecDepth 100000

/-! Cross-references found in Сімейний кодекс України. -/
namespace UaLaw.Refs.SK
open UaLaw

/-- References from SK to SK that resolve (chunk 0). -/
def ok_SK_0 : List Ref := [
  { src := ⟨4, 0⟩, line := 4, tgt := { art := ⟨23, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨19, 0⟩, line := 4, tgt := { art := ⟨170, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 3, tgt := { art := ⟨72, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 3, tgt := { art := ⟨129, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨20, 0⟩, line := 3, tgt := { art := ⟨138, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨20, 0⟩, line := 3, tgt := { art := ⟨139, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨20, 0⟩, line := 4, tgt := { art := ⟨20, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨38, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨39, 0⟩ } },
  { src := ⟨24, 0⟩, line := 5, tgt := { art := ⟨40, 0⟩ } },
  { src := ⟨37, 0⟩, line := 3, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨37, 0⟩, line := 3, tgt := { art := ⟨39, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨37, 0⟩, line := 3, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨38, 0⟩, line := 3, tgt := { art := ⟨22, 0⟩ } },
  { src := ⟨38, 0⟩, line := 3, tgt := { art := ⟨24, 0⟩ } },
  { src := ⟨38, 0⟩, line := 3, tgt := { art := ⟨25, 0⟩ } },
  { src := ⟨38, 0⟩, line := 3, tgt := { art := ⟨26, 0⟩ } },
  { src := ⟨39, 0⟩, line := 6, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨39, 0⟩, line := 6, tgt := { art := ⟨39, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 6, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨39, 0⟩, line := 10, tgt := { art := ⟨39, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨39, 0⟩, line := 10, tgt := { art := ⟨39, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨39, 0⟩, line := 10, tgt := { art := ⟨39, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨41, 0⟩, line := 4, tgt := { art := ⟨26, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨41, 0⟩, line := 10, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨41, 0⟩, line := 10, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨41, 0⟩, line := 10, tgt := { art := ⟨41, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨44, 0⟩, line := 3, tgt := { art := ⟨39, 0⟩ } },
  { src := ⟨44, 0⟩, line := 3, tgt := { art := ⟨40, 0⟩ } },
  { src := ⟨44, 0⟩, line := 3, tgt := { art := ⟨41, 0⟩ } },
  { src := ⟨45, 0⟩, line := 3, tgt := { art := ⟨39, 0⟩ } },
  { src := ⟨45, 0⟩, line := 9, tgt := { art := ⟨45, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨45, 0⟩, line := 9, tgt := { art := ⟨45, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨45, 0⟩, line := 9, tgt := { art := ⟨45, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨45, 0⟩, line := 9, tgt := { art := ⟨45, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨82, 0⟩, line := 9, tgt := { art := ⟨83, 0⟩ } },
  { src := ⟨82, 0⟩, line := 9, tgt := { art := ⟨85, 0⟩ } },
  { src := ⟨82, 0⟩, line := 9, tgt := { art := ⟨87, 0⟩ } },
  { src := ⟨82, 0⟩, line := 9, tgt := { art := ⟨89, 0⟩ } },
  { src := ⟨85, 0⟩, line := 3, tgt := { art := ⟨84, 0⟩ } },
  { src := ⟨87, 0⟩, line := 3, tgt := { art := ⟨86, 0⟩ } },
  { src := ⟨88, 0⟩, line := 5, tgt := { art := ⟨80, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨91, 0⟩, line := 3, tgt := { art := ⟨76, 0⟩ } },
  { src := ⟨91, 0⟩, line := 4, tgt := { art := ⟨84, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨91, 0⟩, line := 4, tgt := { art := ⟨84, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨91, 0⟩, line := 4, tgt := { art := ⟨84, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨91, 0⟩, line := 5, tgt := { art := ⟨83, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨91, 0⟩, line := 5, tgt := { art := ⟨83, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨91, 0⟩, line := 5, tgt := { art := ⟨85, 0⟩ } },
  { src := ⟨91, 0⟩, line := 5, tgt := { art := ⟨87, 0⟩ } },
  { src := ⟨91, 0⟩, line := 5, tgt := { art := ⟨89, 0⟩ } },
  { src := ⟨97, 0⟩, line := 4, tgt := { art := ⟨60, 0⟩ } },
  { src := ⟨105, 0⟩, line := 3, tgt := { art := ⟨106, 0⟩ } },
  { src := ⟨105, 0⟩, line := 3, tgt := { art := ⟨107, 0⟩ } },
  { src := ⟨105, 0⟩, line := 5, tgt := { art := ⟨109, 0⟩ } },
  { src := ⟨105, 0⟩, line := 6, tgt := { art := ⟨110, 0⟩ } },
  { src := ⟨108, 0⟩, line := 3, tgt := { art := ⟨106, 0⟩ } },
  { src := ⟨115, 0⟩, line := 3, tgt := { art := ⟨106, 0⟩ } },
  { src := ⟨115, 0⟩, line := 3, tgt := { art := ⟨107, 0⟩ } },
  { src := ⟨118, 0⟩, line := 6, tgt := { art := ⟨118, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨121, 0⟩, line := 3, tgt := { art := ⟨122, 0⟩ } },
  { src := ⟨121, 0⟩, line := 3, tgt := { art := ⟨125, 0⟩ } },
  { src := ⟨128, 0⟩, line := 3, tgt := { art := ⟨126, 0⟩ } },
  { src := ⟨128, 0⟩, line := 8, tgt := { art := ⟨135, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨130, 0⟩, line := 4, tgt := { art := ⟨135, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨130, 0⟩, line := 5, tgt := { art := ⟨128, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨131, 0⟩, line := 3, tgt := { art := ⟨135, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨132, 0⟩, line := 4, tgt := { art := ⟨135, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨134, 0⟩, line := 3, tgt := { art := ⟨126, 0⟩ } },
  { src := ⟨136, 0⟩, line := 7, tgt := { art := ⟨123, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨139, 0⟩, line := 4, tgt := { art := ⟨123, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨139, 0⟩, line := 4, tgt := { art := ⟨123, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨141, 0⟩, line := 4, tgt := { art := ⟨157, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨157, 0⟩, line := 3, tgt := { art := ⟨157, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨164, 0⟩, line := 12, tgt := { art := ⟨164, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨164, 0⟩, line := 12, tgt := { art := ⟨164, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨164, 0⟩, line := 12, tgt := { art := ⟨164, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨170, 0⟩, line := 3, tgt := { art := ⟨164, 0⟩, part := ⟨1, 0⟩, point := some ⟨2, 0⟩ } },
  { src := ⟨170, 0⟩, line := 3, tgt := { art := ⟨164, 0⟩, part := ⟨1, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨170, 0⟩, line := 3, tgt := { art := ⟨164, 0⟩, part := ⟨1, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨170, 0⟩, line := 3, tgt := { art := ⟨164, 0⟩, part := ⟨1, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨170, 0⟩, line := 12, tgt := { art := ⟨170, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨170, 0⟩, line := 12, tgt := { art := ⟨170, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨170, 0⟩, line := 12, tgt := { art := ⟨170, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨177, 0⟩, line := 18, tgt := { art := ⟨177, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨177, 0⟩, line := 25, tgt := { art := ⟨164, 0⟩ } },
  { src := ⟨177, 0⟩, line := 26, tgt := { art := ⟨170, 0⟩ } },
  { src := ⟨177, 0⟩, line := 27, tgt := { art := ⟨165, 0⟩ } },
  { src := ⟨177, 0⟩, line := 34, tgt := { art := ⟨177, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨177, 0⟩, line := 35, tgt := { art := ⟨177, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨181, 0⟩, line := 9, tgt := { art := ⟨181, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨187, 0⟩, line := 9, tgt := { art := ⟨187, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨190, 0⟩, line := 10, tgt := { art := ⟨190, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨190, 0⟩, line := 12, tgt := { art := ⟨190, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨190, 0⟩, line := 14, tgt := { art := ⟨190, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨194, 0⟩, line := 6, tgt := { art := ⟨187, 0⟩ } },
  { src := ⟨194, 0⟩, line := 7, tgt := { art := ⟨199, 0⟩ } },
  { src := ⟨194, 0⟩, line := 8, tgt := { art := ⟨194, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨194, 0⟩, line := 8, tgt := { art := ⟨194, 0⟩, part := ⟨2, 0⟩ } },
  { src := ⟨194, 0⟩, line := 8, tgt := { art := ⟨194, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨200, 0⟩, line := 3, tgt := { art := ⟨182, 0⟩ } },
  { src := ⟨206, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨207, 0⟩, line := 3, tgt := { art := ⟨282, 0⟩ } },
  { src := ⟨208, 0⟩, line := 3, tgt := { art := ⟨6, 0⟩ } },
  { src := ⟨211, 0⟩, line := 8, tgt := { art := ⟨211, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨211, 0⟩, line := 8, tgt := { art := ⟨211, 0⟩, part := ⟨6, 0⟩ } },
  { src := ⟨212, 0⟩, line := 21, tgt := { art := ⟨212, 0⟩, point := some ⟨3, 0⟩ } },
  { src := ⟨212, 0⟩, line := 21, tgt := { art := ⟨212, 0⟩, point := some ⟨4, 0⟩ } },
  { src := ⟨212, 0⟩, line := 21, tgt := { art := ⟨212, 0⟩, point := some ⟨5, 0⟩ } },
  { src := ⟨212, 0⟩, line := 21, tgt := { art := ⟨212, 0⟩, point := some ⟨6, 0⟩ } },
  { src := ⟨212, 0⟩, line := 21, tgt := { art := ⟨212, 0⟩, point := some ⟨8, 0⟩ } },
  { src := ⟨212, 0⟩, line := 21, tgt := { art := ⟨212, 0⟩, point := some ⟨10, 0⟩ } },
  { src := ⟨212, 0⟩, line := 30, tgt := { art := ⟨212, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨213, 0⟩, line := 8, tgt := { art := ⟨213, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨219, 0⟩, line := 8, tgt := { art := ⟨135, 0⟩ } },
  { src := ⟨229, 0⟩, line := 4, tgt := { art := ⟨218, 0⟩, part := ⟨4, 0⟩ } },
  { src := ⟨236, 0⟩, line := 6, tgt := { art := ⟨220, 0⟩ } },
  { src := ⟨236, 0⟩, line := 6, tgt := { art := ⟨221, 0⟩ } },
  { src := ⟨236, 0⟩, line := 6, tgt := { art := ⟨222, 0⟩ } },
  { src := ⟨239, 0⟩, line := 6, tgt := { art := ⟨238, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨239, 0⟩, line := 8, tgt := { art := ⟨238, 0⟩, part := ⟨1, 0⟩, point := some ⟨1, 0⟩ } },
  { src := ⟨242, 0⟩, line := 3, tgt := { art := ⟨164, 0⟩ } },
  { src := ⟨242, 0⟩, line := 4, tgt := { art := ⟨166, 0⟩ } },
  { src := ⟨242, 0⟩, line := 5, tgt := { art := ⟨169, 0⟩ } },
  { src := ⟨244, 0⟩, line := 5, tgt := { art := ⟨212, 0⟩ } },
  { src := ⟨246, 0⟩, line := 9, tgt := { art := ⟨246, 0⟩, part := ⟨3, 0⟩ } },
  { src := ⟨246, 0⟩, line := 11, tgt := { art := ⟨177, 0⟩, part := ⟨5, 0⟩ } },
  { src := ⟨248, 0⟩, line := 11, tgt := { art := ⟨248, 0⟩, part := ⟨1, 0⟩ } },
  { src := ⟨252, 0⟩, line := 6, tgt := { art := ⟨212, 0⟩ } },
  { src := ⟨256, 2⟩, line := 4, tgt := { art := ⟨150, 0⟩ } },
  { src := ⟨256, 2⟩, line := 5, tgt := { art := ⟨212, 0⟩ } },
  { src := ⟨256, 6⟩, line := 4, tgt := { art := ⟨150, 0⟩ } },
  { src := ⟨256, 6⟩, line := 5, tgt := { art := ⟨212, 0⟩ } },
  { src := ⟨263, 0⟩, line := 3, tgt := { art := ⟨159, 0⟩ } },
  { src := ⟨273, 0⟩, line := 4, tgt := { art := ⟨267, 0⟩ } },
  { src := ⟨273, 0⟩, line := 4, tgt := { art := ⟨268, 0⟩ } },
  { src := ⟨273, 0⟩, line := 4, tgt := { art := ⟨269, 0⟩ } },
  { src := ⟨273, 0⟩, line := 4, tgt := { art := ⟨270, 0⟩ } },
  { src := ⟨273, 0⟩, line := 4, tgt := { art := ⟨271, 0⟩ } },
  { src := ⟨274, 0⟩, line := 3, tgt := { art := ⟨194, 0⟩ } },
  { src := ⟨274, 0⟩, line := 3, tgt := { art := ⟨195, 0⟩ } },
  { src := ⟨274, 0⟩, line := 3, tgt := { art := ⟨196, 0⟩ } },
  { src := ⟨274, 0⟩, line := 3, tgt := { art := ⟨197, 0⟩ } }
]

theorem ok_SK_0_resolve : allResolve SK.act ok_SK_0 = true := by decide +kernel

/-- References from SK to TsK that resolve (chunk 0). -/
def ok_TsK_0 : List Ref := [
  { src := ⟨175, 0⟩, line := 6, tgt := { art := ⟨183, 0⟩, part := ⟨2, 0⟩ } }
]

theorem ok_TsK_0_resolve : allResolve TsK.act ok_TsK_0 = true := by decide +kernel

/-- References from SK to L457901 that resolve (chunk 0). -/
def ok_L457901_0 : List Ref := [
  { src := ⟨196, 0⟩, line := 5, tgt := { art := ⟨71, 0⟩, part := ⟨14, 0⟩ } },
  { src := ⟨196, 0⟩, line := 5, tgt := { art := ⟨71, 0⟩, part := ⟨14, 0⟩ } }
]

theorem ok_L457901_0_resolve : allResolve L457901.act ok_L457901_0 = true := by decide +kernel

/-- References from SK to KK that resolve (chunk 0). -/
def ok_KK_0 : List Ref := [
  { src := ⟨212, 0⟩, line := 15, tgt := { art := ⟨164, 0⟩ } },
  { src := ⟨212, 0⟩, line := 15, tgt := { art := ⟨166, 0⟩ } },
  { src := ⟨212, 0⟩, line := 15, tgt := { art := ⟨167, 0⟩ } },
  { src := ⟨212, 0⟩, line := 15, tgt := { art := ⟨169, 0⟩ } },
  { src := ⟨212, 0⟩, line := 15, tgt := { art := ⟨181, 0⟩ } },
  { src := ⟨212, 0⟩, line := 15, tgt := { art := ⟨187, 0⟩ } }
]

theorem ok_KK_0_resolve : allResolve KK.act ok_KK_0 = true := by decide +kernel

end UaLaw.Refs.SK
