import UaLaw.Acts.Konstytutsiia
import UaLaw.Acts.L21160
import UaLaw.Acts.MK
import UaLaw.Acts.L327584
import UaLaw.Acts.L467549

/-!
# Fees in Cabinet resolutions: who the law lets set the amount (found 12 Dec 2026)

Lexifina C2 (reserved-law breach) and C4 (delegated legislation outside its delegation). Constitution art. 92 part 2
point 1 reserves "податки і збори" to laws; a law may hand the size of a fee to the Cabinet of Ministers, and then the
Cabinet, not a ministry, sets it. Hand-written from tools/reserved.ts output and the hand review in
tools/reserved-review.json (method and rejected patterns: docs/reserved-notes.md).

Every `Fee` row carries two verbatim quotes with their anchors: the resolution paragraph that imposes the fee and the
law text that decides who sets its size. `node tools/reserved.ts` fails unless each quote is found word for word in the
paragraph with that anchor (zakon.rada.gov.ua/laws/show/<nreg>#<anchor>), so a row cannot drift from the official text.
The theorems below that use `check` rest on the generated act models, so a later edition that drops a cited provision
breaks the proof at the next regeneration.
-/
namespace UaLaw.Cases.Reserved
open UaLaw

/-- Who sets a fee's amount. -/
inductive Setter
  /-- the law states the amount itself -/
  | law
  | cabinet
  /-- a ministry or another body below the Cabinet -/
  | ministry
  deriving DecidableEq, Repr

/-- A fee a Cabinet resolution imposes, with the law text that decides who may set its size. -/
structure Fee where
  /-- resolution register number and paragraph anchor -/
  doc : String
  anchor : String
  quote : String
  /-- the deciding law text -/
  lawNreg : String
  lawAnchor : String
  lawQuote : String
  /-- who the law lets set the amount, and who the resolution has set it -/
  granted : Setter
  used : Setter
  deriving Repr

/-- Outside the delegation: the amount is set by someone the law did not name. -/
def Fee.outside (f : Fee) : Bool := f.used != f.granted

/-- The kept findings (C4). Resolution 490-2009-п (Порядок державної акредитації закладів, що проводять підготовку …
водіїв), point 19: the accreditation fee's size is left to the MVS. Law "Про дорожній рух" (3353-XII) art. 4 lists the
Cabinet's competence and gives it "визначення розміру плати"; no article gives fee powers to the MVS. -/
def kept : List Fee := [
  { doc := "490-2009-п", anchor := "n80",
    quote := "За проведення державної акредитації закладу справляється плата в розмірі, встановленому МВС за погодженням з Мінфіном.",
    lawNreg := "3353-12", lawAnchor := "n42",
    lawQuote := "а також визначення розміру плати за оформлення і видачу таких погоджень та дозволів, надання відповідних послуг",
    granted := .cabinet, used := .ministry },
  -- One reading. Resolution 1026-2017-п (Порядок передачі документації для надання висновку з оцінки впливу на
  -- довкілля та фінансування оцінки впливу на довкілля), points 14 and 15: a fee for the public discussion whose size a
  -- ministry sets. Law "Про оцінку впливу на довкілля" (2059-VIII) makes the conclusion free (art. 9 part 6) and gives
  -- the Cabinet only "порядок фінансування" (art. 9 part 11); no article mentions a fee. `granted := .cabinet` is the
  -- reading most favourable to the resolution (financing covers charging the developer); even then the size is set
  -- below the Cabinet. On the other reading no law provides for the fee at all (C2).
  { doc := "1026-2017-п", anchor := "n33",
    quote := "За проведення громадського обговорення в процесі оцінки впливу на довкілля справляється плата",
    lawNreg := "2059-19", lawAnchor := "n282",
    lawQuote := "Висновок з оцінки впливу на довкілля надається суб’єкту господарювання безоплатно",
    granted := .cabinet, used := .ministry },
  { doc := "1026-2017-п", anchor := "n34",
    quote := "Розмір плати за проведення громадського обговорення в процесі здійснення оцінки впливу на довкілля затверджується уповноваженим центральним органом за погодженням з Мінекономіки.",
    lawNreg := "2059-19", lawAnchor := "n286",
    lawQuote := "порядок фінансування оцінки впливу на довкілля затверджуються Кабінетом Міністрів України",
    granted := .cabinet, used := .ministry }
]

/-- Contrast: fees the same check passes. The customs fee and the civil-status extract fee are sized by the Cabinet as
their laws say; the residence registration fee restates the amounts the law itself sets. -/
def contrast : List Fee := [
  { doc := "93-2003-п", anchor := "n6",
    quote := "1. Затвердити розмір плати за виконання митних формальностей митними органами поза місцем розташування митних органів або поза робочим часом, установленим для митних органів (додається).",
    lawNreg := "4495-17", lawAnchor := "n2049",
    lawQuote := "справляється плата у розмірах, установлених Кабінетом Міністрів України",
    granted := .cabinet, used := .cabinet },
  { doc := "1064-2007-п", anchor := "n8",
    quote := "плата за видачу витягу з Реєстру становить 73 гривні;",
    lawNreg := "2398-17", lawAnchor := "n178",
    lawQuote := "За видачу витягів з Державного реєстру актів цивільного стану громадян справляється плата в розмірі та порядку, встановлених Кабінетом Міністрів України.",
    granted := .cabinet, used := .cabinet },
  { doc := "265-2022-п", anchor := "n201",
    quote := "1,5 відсотка прожиткового мінімуму, встановленого для працездатних осіб на 1 січня календарного року, - за декларування/реєстрацію місця проживання у разі звернення особи протягом встановленого Законом строку;",
    lawNreg := "1871-20", lawAnchor := "n52",
    lawQuote := "1) 1,5 відсотка прожиткового мінімуму, встановленого для працездатних осіб на 1 січня календарного року, - за декларування/реєстрацію місця проживання у разі звернення особи протягом встановленого цим Законом строку;",
    granted := .law, used := .law }
]

theorem kept_outside : kept.all Fee.outside = true := by decide
theorem contrast_inside : contrast.all (fun f => !f.outside) = true := by decide

/-- The provisions the rows rest on exist in the official text: Constitution art. 92 part 2 (the reserve), the road
traffic law's art. 4 (the Cabinet's fee power) and art. 15 (the resolution's cited basis, accreditation procedure
only), the Customs Code art. 247 part 8, Law 2398-VI art. 20 part 2, and the environmental impact assessment law's
art. 9 parts 6 (the free conclusion) and 11 (the Cabinet's financing procedure). -/
theorem const_92_2 : check Konstytutsiia.act { art := ⟨92, 0⟩, part := ⟨2, 0⟩ } = none := by decide +kernel
theorem road_art4 : check L21160.act { art := ⟨4, 0⟩ } = none := by decide +kernel
theorem road_art15 : check L21160.act { art := ⟨15, 0⟩ } = none := by decide +kernel
theorem customs_247_8 : check MK.act { art := ⟨247, 0⟩, part := ⟨8, 0⟩ } = none := by decide +kernel
theorem civil_status_20_2 : check L327584.act { art := ⟨20, 0⟩, part := ⟨2, 0⟩ } = none := by decide +kernel
theorem eia_9_6 : check L467549.act { art := ⟨9, 0⟩, part := ⟨6, 0⟩ } = none := by decide +kernel
theorem eia_9_11 : check L467549.act { art := ⟨9, 0⟩, part := ⟨11, 0⟩ } = none := by decide +kernel

end UaLaw.Cases.Reserved
