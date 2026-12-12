/-!
# Who gets each hryvnia: the Budget Code's percentage splits of taxes and fees

Hand-encoded from the Budget Code (Бюджетний кодекс, 2456-17, archive edition 01.01.2026): the state budget's
revenues (ст. 29: загальний фонд ч. 2, спеціальний фонд ч. 3), the general funds of hromada budgets (ст. 64, with the
City of Kyiv) and of oblast budgets (ст. 66), the special funds of local budgets (ст. 69^1) and their development
budgets (ст. 71), and two temporary overrides in розділ VI (пункти 22^7 and 60). Notes in plain words:
docs/budgetshares-notes.md.

Every percentage sits in one row of `table`, next to the article, the paragraph anchor and a verbatim quote.
tools/rules-budgetshares.ts reads the rows from this file and fails unless each quote is found word for word in the
paragraph with that anchor, under that article, and the quote states exactly one percentage equal to the row's
(`.pct`), or no percentage and "у/в повному обсязі" (`.full`, the whole of it), or no percentage and "крім" (`.rest`:
the whole of what the other rows leave, so its number is fixed only by the sum theorem below).

Shares are in basis points: 13,44 відсотка is 1344, 100% is 10000.

## Assumptions (not in the text)

* Two territory types: a hromada inside an oblast (`.oblast`) and the City of Kyiv (`.kyiv`). Kyiv has no oblast
  above it; its budget takes the hromada revenues of ст. 64 and 69^1 (ст. 67 ч. 1 п. 1^1 #n3885), so Kyiv's rows
  have level `.hromada`. Crimea and Sevastopol are left out: ст. 67^1 ч. 2 п. 1 #n2001 sends every state revenue paid
  there to the budget of the Autonomous Republic of Crimea in full.
* A row that names no territory (`.all`) applies to both types.
* Where the Code says only "до місцевих бюджетів" (land sales, ст. 71 п. 6), the row is put on the hromada level.
* Martial law is in force for the whole of 2026 (the overrides of пункти 22^7 and 60 run while it lasts).
* The split between the state's general and special funds is the Code's. The annual budget law may move a state
  revenue between them (ст. 29 ч. 5 #n649); the State Budget Law for 2026 is not read here.
-/
namespace UaLaw.Rules.BudgetShares

/-- Revenue sources. Each is one tax or fee as the Code slices it: a slice with its own exclusions is its own source
(water rent for hydropower, subsoil rent for oil and gas, for amber, for "Активи природних ресурсів", …). -/
inductive Src
  /-- ПДФО, except on deposit interest (ст. 29 ч. 2 п. 1^1, all to the state). -/
  | pit
  /-- Податок на прибуток of private enterprises; of state-owned ones; (communal ones go to their owner, not split). -/
  | profitTax | profitTaxStateOwned
  /-- Rent for timber from main felling. -/
  | forestRent
  /-- Rent for water (not of local water bodies): ordinary use, and use for hydropower without abstraction. -/
  | waterRent | waterRentHydro
  /-- Subsoil rent: minerals of national significance (not oil, gas, condensate, amber, Assets); amber; Assets. -/
  | subsoil | amber | subsoilAssets
  /-- Subsoil rent for oil, gas, condensate: onshore; onshore Assets; shelf; shelf Assets. -/
  | oilGas | oilGasAssets | oilGasShelf | oilGasShelfAssets
  /-- Special subsoil permits for Assets (the fee, and the proceeds of selling them). -/
  | permitsAssets
  /-- The state's share of production under production sharing agreements: onshore; onshore Assets; shelf; shelf Assets. -/
  | psa | psaAssets | psaShelf | psaShelfAssets
  /-- Environmental tax: general; on CO2 from stationary sources; on radioactive waste. -/
  | envTax | envTaxCO2 | envTaxRadioactive
  /-- Money recovered for environmental damage; compensation of agricultural and forestry losses. -/
  | envDamages | agriLosses
  /-- Excise on fuel, made in Ukraine and imported. -/
  | fuelExciseDomestic | fuelExciseImport
  /-- Rent for state agricultural land leased under ЗК 120^1; sale of state non-agricultural land before
  delimitation; buyout of agricultural land under ЗК розділ X п. 6^1. -/
  | agriLandRent | landSales | landBuyout
  /-- Executive fee (виконавчий збір) of the state enforcement service. -/
  | execFee
  /-- Fees for extracts from the state registers of the Ministry of Justice. -/
  | registryInfo
  /-- The state aviation fund. -/
  | aviationFund
  /-- Concession payments for state property. -/
  | concession
  /-- Fees for Interior Ministry services under the laws on road traffic and dangerous goods. -/
  | mvsServices
  /-- Licences for casinos and slot-machine halls. -/
  | gamblingLicences
  /-- Fines for road-safety offences recorded automatically. -/
  | autoFixedFines
  /-- Fines under the Law on Road Transport, ст. 60 ч. 1 абзаци 14 to 17. -/
  | autoTransportFines
  /-- Fines under КУпАП 122^2 ч. 2 and 132^1 ч. 2. -/
  | offenceFines
  /-- The service part of the fee for passports and other identity documents. -/
  | idDocServices
  /-- PIT on military, police and similar pay under розділ VI п. 60 (only in `in2026`; in the base Code it is `pit`). -/
  | pitMilitary
  deriving DecidableEq, Repr

/-- Where the revenue arises. -/
inductive Terr | oblast | kyiv
  deriving DecidableEq, Repr

/-- Which territories a row covers. -/
inductive Applies | all | oblast | kyiv
  deriving DecidableEq, Repr

inductive Level | state | hromada | oblast
  deriving DecidableEq, Repr

inductive Fund | general | special
  deriving DecidableEq, Repr

/-- How the quote states the share: a percentage, "the whole" ("у повному обсязі"), or "what is left" ("крім"). -/
inductive How | pct | full | rest
  deriving DecidableEq, Repr

structure Row where
  src : Src
  scope : Applies
  level : Level
  fund : Fund
  bp : Nat
  how : How
  art : String
  anchor : String
  quote : String

/-- One row: source, territories, level, fund, basis points, how stated, article, anchor, verbatim quote. Keep each
row on one line: tools/rules-budgetshares.ts parses them. -/
def r (src : Src) (scope : Applies) (level : Level) (fund : Fund) (bp : Nat) (how : How) (art anchor quote : String) : Row :=
  { src, scope, level, fund, bp, how, art, anchor, quote }

def table : List Row := [
  -- ПДФО
  r .pit .oblast .state .general 2500 .pct "29" "n574" "у розмірі 25 відсотків на відповідній території України (крім території міст Києва та Севастополя)",
  r .pit .kyiv .state .general 6000 .pct "29" "n574" "та у розмірі 60 відсотків - на території міста Києва",
  r .pit .oblast .hromada .general 6000 .pct "64" "n1017" "1) 60 відсотків податку на доходи фізичних осіб (крім податку на доходи фізичних осіб, визначеного пунктом 1^1 частини другої статті 29 цього Кодексу), що сплачується (перераховується) згідно з Податковим кодексом України на відповідній території (крім території міст Києва та Севастополя)",
  r .pit .kyiv .hromada .general 4000 .pct "64" "n2145" "1^1) 40 відсотків податку на доходи фізичних осіб (крім податку на доходи фізичних осіб, визначеного пунктом 1^1 частини другої статті 29 цього Кодексу), що сплачується (перераховується) згідно з Податковим кодексом України на території міста Києва та зараховується до бюджету міста Києва",
  r .pit .oblast .oblast .general 1500 .pct "66" "n1053" "1) 15 відсотків податку на доходи фізичних осіб",
  -- Податок на прибуток
  r .profitTax .all .state .general 9000 .pct "29" "n575" "2) 90 відсотків податку на прибуток підприємств",
  r .profitTax .kyiv .hromada .general 1000 .pct "64" "n2148" "17) 10 відсотків податку на прибуток підприємств (крім податку на прибуток підприємств державної власності та податку, визначеного пунктом 18 цієї частини статті, пунктом 1 частини першої статті 64^1 та пунктом 1^2 частини першої статті 66 цього Кодексу), який зараховується до бюджету міста Києва",
  r .profitTax .oblast .oblast .general 1000 .pct "66" "n2208" "1^1) 10 відсотків податку на прибуток підприємств",
  r .profitTaxStateOwned .all .state .general 10000 .full "29" "n575" "крім податку на прибуток підприємств державної власності, що зараховується до загального фонду державного бюджету в повному обсязі",
  -- Рентна плата: ліс, вода
  r .forestRent .all .state .general 3700 .pct "29" "n576" "3) 37 відсотків рентної плати за спеціальне використання лісових ресурсів у частині деревини, заготовленої в порядку рубок головного користування",
  r .forestRent .all .state .special 2600 .pct "29" "n3252" "13^4) 26 відсотків рентної плати за спеціальне використання лісових ресурсів у частині деревини, заготовленої в порядку рубок головного користування",
  r .forestRent .all .hromada .general 3700 .pct "64" "n1019" "2) 37 відсотків рентної плати за спеціальне використання лісових ресурсів у частині деревини, заготовленої в порядку рубок головного користування",
  r .waterRent .all .state .general 4500 .pct "29" "n577" "4) 45 відсотків рентної плати за спеціальне використання води (крім рентної плати за спеціальне використання води водних об’єктів місцевого значення, а також рентної плати за спеціальне використання води без її вилучення з водних об’єктів для потреб гідроенергетики)",
  r .waterRent .all .state .special 1000 .pct "29" "n3074" "13^3) 10 відсотків рентної плати за спеціальне використання води (крім рентної плати за спеціальне використання води водних об’єктів місцевого значення)",
  r .waterRent .kyiv .hromada .general 4500 .pct "64" "n1021" "3) 45 відсотків рентної плати за спеціальне використання води (крім рентної плати за спеціальне використання води водних об’єктів місцевого значення), що зараховується до міських бюджетів міст Києва та Севастополя",
  r .waterRent .oblast .oblast .general 4500 .pct "66" "n1057" "3) 45 відсотків рентної плати за спеціальне використання води (крім рентної плати за спеціальне використання води водних об’єктів місцевого значення), що зараховуються до бюджету Автономної Республіки Крим та обласних бюджетів",
  r .waterRentHydro .all .state .special 4500 .pct "29" "n4207" "13^9) 45 відсотків рентної плати за спеціальне використання води без її вилучення з водних об’єктів для потреб гідроенергетики",
  r .waterRentHydro .all .state .special 1000 .pct "29" "n3074" "13^3) 10 відсотків рентної плати за спеціальне використання води (крім рентної плати за спеціальне використання води водних об’єктів місцевого значення)",
  r .waterRentHydro .kyiv .hromada .general 4500 .pct "64" "n1021" "3) 45 відсотків рентної плати за спеціальне використання води (крім рентної плати за спеціальне використання води водних об’єктів місцевого значення), що зараховується до міських бюджетів міст Києва та Севастополя",
  r .waterRentHydro .oblast .oblast .general 4500 .pct "66" "n1057" "3) 45 відсотків рентної плати за спеціальне використання води (крім рентної плати за спеціальне використання води водних об’єктів місцевого значення), що зараховуються до бюджету Автономної Республіки Крим та обласних бюджетів",
  -- Рентна плата: надра
  r .subsoil .all .state .general 7000 .pct "29" "n578" "5) 70 відсотків рентної плати за користування надрами для видобування корисних копалин загальнодержавного значення (крім рентної плати за користування надрами для видобування нафти, природного газу, газового конденсату та рентної плати за користування надрами для видобування корисних копалин загальнодержавного значення, визначених як Активи природних ресурсів)",
  r .subsoil .all .hromada .general 500 .pct "64" "n3265" "4^3) 5 відсотків рентної плати за користування надрами для видобування корисних копалин загальнодержавного значення (крім рентної плати за користування надрами для видобування нафти, природного газу, газового конденсату, бурштину та корисних копалин, визначених як Активи природних ресурсів), що зараховуються за місцезнаходженням (місцем видобутку) відповідних природних ресурсів",
  r .subsoil .kyiv .hromada .general 2500 .pct "64" "n1023" "4) 25 відсотків рентної плати за користування надрами для видобування корисних копалин загальнодержавного значення (крім рентної плати за користування надрами для видобування нафти, природного газу, газового конденсату, бурштину та корисних копалин, визначених як Активи природних ресурсів), що зараховуються до міських бюджетів міст Києва та Севастополя",
  r .subsoil .oblast .oblast .general 2500 .pct "66" "n1059" "4) 25 відсотків рентної плати за користування надрами для видобування корисних копалин загальнодержавного значення (крім рентної плати за користування надрами для видобування нафти, природного газу, газового конденсату, бурштину та корисних копалин, визначених як Активи природних ресурсів)",
  r .amber .all .state .general 7000 .pct "29" "n578" "5) 70 відсотків рентної плати за користування надрами для видобування корисних копалин загальнодержавного значення (крім рентної плати за користування надрами для видобування нафти, природного газу, газового конденсату та рентної плати за користування надрами для видобування корисних копалин загальнодержавного значення, визначених як Активи природних ресурсів)",
  r .amber .all .hromada .general 3000 .pct "64" "n3631" "4^4) 30 відсотків рентної плати за користування надрами для видобування бурштину, що зараховується до місцевих бюджетів за місцезнаходженням (місцем видобутку) бурштину",
  r .subsoilAssets .all .state .general 3500 .pct "29" "n4678" "35 відсотків рентної плати за користування надрами для видобування корисних копалин загальнодержавного значення, визначених як Активи природних ресурсів (крім рентної плати за користування надрами для видобування нафти, природного газу)",
  r .subsoilAssets .all .state .special 5000 .pct "29" "n4688" "13^14) 50 відсотків рентної плати за користування надрами для видобування корисних копалин загальнодержавного значення, визначених як Активи природних ресурсів",
  r .subsoilAssets .all .hromada .general 300 .pct "64" "n4698" "3 відсотки рентної плати за користування надрами для видобування корисних копалин загальнодержавного значення, визначених як Активи природних ресурсів (крім рентної плати за користування надрами для видобування нафти, природного газу), що зараховуються за місцезнаходженням (місцем видобутку) відповідних природних ресурсів",
  r .subsoilAssets .kyiv .hromada .general 1200 .pct "64" "n4696" "12 відсотків рентної плати за користування надрами для видобування корисних копалин загальнодержавного значення, визначених як Активи природних ресурсів (крім рентної плати за користування надрами для видобування нафти, природного газу), що зараховуються до міських бюджетів міст Києва та Севастополя",
  r .subsoilAssets .oblast .oblast .general 1200 .pct "66" "n4699" "12 відсотків рентної плати за користування надрами для видобування корисних копалин загальнодержавного значення, визначених як Активи природних ресурсів (крім рентної плати за користування надрами для видобування нафти, природного газу)",
  r .oilGas .all .state .general 9500 .pct "29" "n3014" "5^1) 95 відсотків рентної плати за користування надрами для видобування нафти, природного газу та газового конденсату",
  r .oilGas .all .hromada .general 300 .pct "64" "n3017" "4^2) 3 відсотки рентної плати за користування надрами для видобування нафти, природного газу та газового конденсату",
  r .oilGas .oblast .oblast .general 200 .pct "66" "n3020" "4^1) 2 відсотки рентної плати за користування надрами для видобування нафти, природного газу та газового конденсату",
  r .oilGasAssets .all .state .general 4700 .pct "29" "n4680" "47 відсотків рентної плати за користування надрами для видобування нафти, природного газу (крім рентної плати за користування надрами в межах континентального шельфу та/або виключної (морської) економічної зони України), визначених як Активи природних ресурсів",
  r .oilGasAssets .all .state .special 5000 .pct "29" "n4688" "13^14) 50 відсотків рентної плати за користування надрами для видобування корисних копалин загальнодержавного значення, визначених як Активи природних ресурсів",
  r .oilGasAssets .all .hromada .general 200 .pct "64" "n4697" "2 відсотки рентної плати за користування надрами для видобування нафти, природного газу (крім рентної плати за користування надрами в межах континентального шельфу та/або виключної (морської) економічної зони України), визначених як Активи природних ресурсів, що зараховуються за місцезнаходженням (місцем видобутку) відповідних природних ресурсів",
  r .oilGasAssets .oblast .oblast .general 100 .pct "66" "n4700" "1 відсоток рентної плати за користування надрами для видобування нафти, природного газу (крім рентної плати за користування надрами в межах континентального шельфу та/або виключної (морської) економічної зони України), визначених як Активи природних ресурсів, що зараховується до бюджету Автономної Республіки Крим, обласних бюджетів",
  r .oilGasShelf .all .state .general 10000 .full "29" "n3014" "крім рентної плати за користування надрами в межах континентального шельфу та/або виключної (морської) економічної зони України, яка зараховується до загального фонду державного бюджету в повному обсязі",
  r .oilGasShelfAssets .all .state .general 5000 .pct "29" "n4681" "50 відсотків рентної плати за користування надрами для видобування нафти, природного газу в межах континентального шельфу та/або виключної (морської) економічної зони України, визначених як Активи природних ресурсів",
  r .oilGasShelfAssets .all .state .special 5000 .pct "29" "n4688" "13^14) 50 відсотків рентної плати за користування надрами для видобування корисних копалин загальнодержавного значення, визначених як Активи природних ресурсів",
  r .permitsAssets .all .state .general 5000 .pct "29" "n4682" "50 відсотків збору за видачу спеціальних дозволів на користування надрами, визначеними як Активи природних ресурсів",
  r .permitsAssets .all .state .special 5000 .pct "29" "n4689" "13^15) 50 відсотків збору за видачу спеціальних дозволів на користування надрами, визначеними як Активи природних ресурсів",
  -- Угоди про розподіл продукції
  r .psa .all .state .general 9000 .pct "29" "n628" "55) 90 відсотків коштів від використання (реалізації) частини виробленої продукції, що залишається у власності держави відповідно до угод про розподіл продукції",
  r .psa .oblast .oblast .special 500 .pct "71" "n1986" "5 відсотків - до бюджету Автономної Республіки Крим або обласного бюджету",
  r .psa .all .hromada .special 500 .pct "71" "n1986" "5 відсотків - до відповідного бюджету місцевого самоврядування",
  r .psaAssets .all .state .general 4500 .pct "29" "n4685" "45 відсотків коштів від використання (реалізації) частини виробленої продукції, що залишається у власності держави відповідно до угод про розподіл продукції",
  r .psaAssets .all .state .special 5000 .pct "29" "n4690" "13^16) 50 відсотків коштів від використання (реалізації) частини виробленої продукції, що залишається у власності держави відповідно до угод про розподіл продукції",
  r .psaAssets .oblast .oblast .special 250 .pct "71" "n4701" "2,5 відсотка - до бюджету Автономної Республіки Крим або обласного бюджету",
  r .psaAssets .all .hromada .special 250 .pct "71" "n4701" "2,5 відсотка - до відповідного бюджету місцевого самоврядування",
  r .psaShelf .all .state .general 10000 .full "29" "n628" "крім коштів від державної частини продукції, виробленої на ділянці надр у межах континентального шельфу і виключної (морської) економічної зони України, що зараховуються до загального фонду державного бюджету в повному обсязі",
  r .psaShelfAssets .all .state .general 5000 .pct "29" "n4686" "50 відсотків коштів від використання (реалізації) частини виробленої продукції, що залишається у власності держави відповідно до угод про розподіл продукції",
  r .psaShelfAssets .all .state .special 5000 .pct "29" "n4690" "13^16) 50 відсотків коштів від використання (реалізації) частини виробленої продукції, що залишається у власності держави відповідно до угод про розподіл продукції",
  -- Екологічний податок, шкода довкіллю, втрати сільгоспвиробництва
  r .envTax .all .state .general 4500 .pct "29" "n2075" "16^1) 45 відсотків екологічного податку",
  r .envTax .oblast .hromada .special 2500 .pct "69^1" "n2805" "до бюджетів місцевого самоврядування (крім бюджетів міст Києва та Севастополя) - 25 відсотків",
  r .envTax .oblast .oblast .special 3000 .pct "69^1" "n2805" "обласних бюджетів та бюджету Автономної Республіки Крим - 30 відсотків",
  r .envTax .kyiv .hromada .special 5500 .pct "69^1" "n2805" "бюджетів міст Києва та Севастополя - 55 відсотків",
  r .envTaxCO2 .all .state .special 10000 .full "29" "n2075" "крім екологічного податку, що справляється за викиди в атмосферне повітря двоокису вуглецю стаціонарними джерелами забруднення, який зараховується до спеціального фонду державного бюджету у повному обсязі",
  r .envTaxRadioactive .all .state .special 10000 .full "29" "n2075" "тимчасове зберігання радіоактивних відходів їх виробниками понад встановлений особливими умовами ліцензії строк, який зараховується до спеціального фонду державного бюджету у повному обсязі",
  r .envDamages .all .state .special 3000 .pct "29" "n640" "7) 30 відсотків грошових стягнень за шкоду, заподіяну порушенням законодавства про охорону навколишнього природного середовища",
  r .envDamages .oblast .hromada .special 5000 .pct "69^1" "n2295" "до бюджетів місцевого самоврядування (крім бюджетів міст Києва та Севастополя) - 50 відсотків",
  r .envDamages .oblast .oblast .special 2000 .pct "69^1" "n2295" "обласних бюджетів та бюджету Автономної Республіки Крим - 20 відсотків",
  r .envDamages .kyiv .hromada .special 7000 .pct "69^1" "n2295" "бюджетів міст Києва та Севастополя - 70 відсотків",
  r .agriLosses .kyiv .hromada .special 10000 .pct "69^1" "n2293" "100 відсотків - до бюджетів міст Києва та Севастополя",
  r .agriLosses .oblast .oblast .special 2500 .pct "69^1" "n2293" "25 відсотків - до бюджету Автономної Республіки Крим та обласних бюджетів",
  r .agriLosses .oblast .hromada .special 7500 .pct "69^1" "n2293" "75 відсотків - до бюджетів місцевого самоврядування (крім бюджетів міст Києва і Севастополя)",
  -- Акцизний податок з пального
  r .fuelExciseDomestic .all .hromada .general 1344 .pct "64" "n3869" "16^1) 13,44 відсотка акцизного податку з виробленого в Україні та з ввезеного на митну територію України пального",
  r .fuelExciseDomestic .all .state .special 8656 .rest "29" "n2886" "1) акцизний податок з вироблених в Україні пального і транспортних засобів (крім акцизного податку, визначеного пунктом 16^1 частини першої статті 64",
  r .fuelExciseImport .all .hromada .general 1344 .pct "64" "n3869" "16^1) 13,44 відсотка акцизного податку з виробленого в Україні та з ввезеного на митну територію України пального",
  r .fuelExciseImport .all .state .special 8656 .rest "29" "n2888" "2) акцизний податок з ввезених на митну територію України пального і транспортних засобів (крім акцизного податку, визначеного пунктом 16^1 частини першої статті 64 цього Кодексу)",
  -- Земля
  r .agriLandRent .all .state .general 9000 .pct "29" "n4381" "16^5) 90 відсотків орендної плати за земельні ділянки сільськогосподарського призначення державної власності, передані в оренду відповідно до статті 120^1 Земельного кодексу України",
  r .agriLandRent .all .hromada .general 1000 .pct "64" "n4390" "19^1) 10 відсотків орендної плати за земельні ділянки сільськогосподарського призначення державної власності, передані в оренду відповідно до статті 120^1 Земельного кодексу України",
  r .landSales .all .state .general 1000 .pct "29" "n629" "56) 10 відсотків коштів від продажу земельних ділянок несільськогосподарського призначення або прав на них, що перебувають у державній власності до розмежування земель державної та комунальної власності",
  r .landSales .all .hromada .special 9000 .pct "71" "n1181" "6) 90 відсотків коштів від продажу земельних ділянок несільськогосподарського призначення або прав на них, що перебувають у державній власності до розмежування земель державної і комунальної власності",
  r .landBuyout .all .state .general 1000 .pct "29" "n629" "10 відсотків коштів від викупу земельних ділянок сільськогосподарського призначення державної та комунальної власності",
  r .landBuyout .all .hromada .special 9000 .pct "71" "n1181" "90 відсотків коштів від викупу земельних ділянок сільськогосподарського призначення державної та комунальної власності",
  -- Збори, платежі, штрафи
  r .execFee .all .state .general 5000 .pct "29" "n606" "33) 50 відсотків виконавчого збору, стягнутого органами державної виконавчої служби",
  r .execFee .all .state .special 5000 .pct "29" "n2095" "13^1) 50 відсотків виконавчого збору, стягнутого органами державної виконавчої служби",
  r .registryInfo .all .state .general 8500 .pct "29" "n2082" "24^2) 85 відсотків плати за надання відомостей з Єдиного державного реєстру юридичних осіб, фізичних осіб - підприємців та громадських формувань",
  r .registryInfo .all .state .special 1500 .pct "29" "n2089" "7^1) 15 відсотків плати за надання відомостей з Єдиного державного реєстру юридичних осіб, фізичних осіб - підприємців та громадських формувань",
  r .aviationFund .all .state .general 2000 .pct "29" "n616" "43) 20 відсотків надходжень до Державного спеціалізованого фонду фінансування загальнодержавних витрат на авіаційну діяльність",
  r .aviationFund .all .state .special 8000 .pct "29" "n2854" "6^1) 80 відсотків надходжень до Державного спеціалізованого фонду фінансування загальнодержавних витрат на авіаційну діяльність",
  r .concession .all .state .general 9000 .pct "29" "n625" "52) 90 відсотків концесійних платежів щодо об’єктів державної власності",
  r .concession .all .state .special 1000 .pct "29" "n4199" "6^6) 10 відсотків концесійних платежів щодо об’єктів державної власності",
  r .mvsServices .all .state .special 3000 .pct "29" "n4335" "7^6) 30 відсотків плати за надання адміністративних послуг уповноваженими органами Міністерства внутрішніх справ України",
  r .mvsServices .all .hromada .general 7000 .pct "64" "n4342" "36^5) 70 відсотків плати за надання адміністративних послуг уповноваженими органами Міністерства внутрішніх справ України",
  r .gamblingLicences .all .hromada .general 5000 .pct "64" "n4059" "43^2) 50 відсотків плати за ліцензії на провадження діяльності з організації та проведення азартних ігор у гральних закладах казино",
  r .gamblingLicences .all .state .special 5000 .rest "29" "n4035" "5^1) плата за ліцензії у сфері діяльності з організації та проведення азартних ігор і за ліцензії на випуск та проведення лотерей (крім плати, визначеної пунктами 43^1 і 43^2 частини першої статті 64 цього Кодексу)",
  r .autoFixedFines .all .state .special 4000 .pct "29" "n3253" "13^5) 40 відсотків надходжень від адміністративних штрафів за адміністративні правопорушення у сфері забезпечення безпеки дорожнього руху, зафіксовані в автоматичному режимі",
  r .autoFixedFines .all .hromada .general 1000 .pct "64" "n4055" "37^2) 10 відсотків надходжень від адміністративних штрафів за адміністративні правопорушення у сфері забезпечення безпеки дорожнього руху, зафіксовані в автоматичному режимі",
  r .autoTransportFines .all .state .special 5000 .pct "29" "n3553" "6^3) 50 відсотків надходжень від адміністративно-господарських штрафів за порушення законодавства про автомобільний транспорт",
  r .offenceFines .all .state .special 5000 .pct "29" "n3555" "6^4) 50 відсотків надходжень від адміністративних штрафів за правопорушення, передбачені частиною другою статті 122^2 та частиною другою статті 132^1 Кодексу України про адміністративні правопорушення",
  r .idDocServices .all .state .special 3000 .pct "29" "n4523" "13^12) 30 відсотків вартості адміністративної послуги, отриманої як частина адміністративного збору за оформлення (у тому числі замість втрачених або викрадених), обмін документів, що підтверджують громадянство України"
]

/-- A percentage the Code states for the local share as a whole, before splitting it between levels ("55 відсотків
… у тому числі: …"). The parts in `table` must add up to it on every territory. -/
structure Umbrella where
  src : Src
  bp : Nat
  art : String
  anchor : String
  quote : String

def u (src : Src) (bp : Nat) (art anchor quote : String) : Umbrella := { src, bp, art, anchor, quote }

def umbrellas : List Umbrella := [
  u .envTax 5500 "69^1" "n2805" "4^1) 55 відсотків екологічного податку",
  u .envDamages 7000 "69^1" "n2295" "4) 70 відсотків грошових стягнень за шкоду",
  u .psa 1000 "71" "n1986" "4^2) 10 відсотків коштів від використання (реалізації) частини виробленої продукції",
  u .psaAssets 500 "71" "n4701" "5 відсотків коштів від використання (реалізації) частини виробленої продукції"
]

/-! ## Sums -/

def Row.covers (x : Row) (t : Terr) : Bool :=
  match x.scope, t with
  | .all, _ => true
  | .oblast, .oblast => true
  | .kyiv, .kyiv => true
  | _, _ => false

/-- The rows of a source that apply on a territory. -/
def rowsOf (rows : List Row) (s : Src) (t : Terr) : List Row := rows.filter fun x => x.src == s && x.covers t

/-- What the Code hands out of one source on one territory, in basis points. -/
def total (rows : List Row) (s : Src) (t : Terr) : Nat := ((rowsOf rows s t).map (·.bp)).sum

/-- What one level gets. -/
def share (rows : List Row) (s : Src) (t : Terr) (l : Level) : Nat :=
  (((rowsOf rows s t).filter (·.level == l)).map (·.bp)).sum

/-- What local budgets (hromada and oblast) get. -/
def localShare (rows : List Row) (s : Src) (t : Terr) : Nat :=
  (((rowsOf rows s t).filter (·.level != .state)).map (·.bp)).sum

def terrs : List Terr := [.oblast, .kyiv]

def srcs : List Src := [.pit, .profitTax, .profitTaxStateOwned, .forestRent, .waterRent, .waterRentHydro, .subsoil,
  .amber, .subsoilAssets, .oilGas, .oilGasAssets, .oilGasShelf, .oilGasShelfAssets, .permitsAssets, .psa, .psaAssets,
  .psaShelf, .psaShelfAssets, .envTax, .envTaxCO2, .envTaxRadioactive, .envDamages, .agriLosses, .fuelExciseDomestic,
  .fuelExciseImport, .agriLandRent, .landSales, .landBuyout, .execFee, .registryInfo, .aviationFund, .concession,
  .mvsServices, .gamblingLicences, .autoFixedFines, .autoTransportFines, .offenceFines, .idDocServices]

/-- The sources whose shares the Code leaves short of 100% somewhere, with the territory and the missing part. -/
def gaps : List (Src × Terr × Nat) := [
  (.oilGas, .kyiv, 200),
  (.oilGasAssets, .kyiv, 100),
  (.psa, .kyiv, 500),
  (.psaAssets, .kyiv, 250),
  (.autoFixedFines, .oblast, 5000), (.autoFixedFines, .kyiv, 5000),
  (.autoTransportFines, .oblast, 5000), (.autoTransportFines, .kyiv, 5000),
  (.offenceFines, .oblast, 5000), (.offenceFines, .kyiv, 5000),
  (.idDocServices, .oblast, 7000), (.idDocServices, .kyiv, 7000)]

/-! ## Theorems: the base Code -/

theorem table_size : table.length = 93 := by decide

/-- Every modelled source appears in `table`, and `srcs` lists each once (`pitMilitary` lives only in `in2026`). -/
theorem srcs_cover : srcs.Nodup ∧ table.all (fun x => srcs.contains x.src) := by decide +kernel

/-- Nothing is handed out twice: no source on any territory goes over 100%. -/
theorem no_overshoot : srcs.all (fun s => terrs.all fun t => total table s t ≤ 10000) := by decide +kernel

/-- Every source on every territory sums to exactly 100%, except the pairs in `gaps`, which fall short by exactly the
listed amount. -/
theorem sums_or_gaps :
    srcs.all (fun s => terrs.all fun t =>
      match gaps.find? (fun g => g.1 == s && g.2.1 == t) with
      | some g => total table s t + g.2.2 == 10000
      | none => total table s t == 10000) := by decide +kernel

/-- ПДФО: a hromada in an oblast keeps 60%, its oblast 15%, the state 25%; in Kyiv the city keeps 40%, the state
60%. -/
theorem pit_split :
    [share table .pit .oblast .state, share table .pit .oblast .hromada, share table .pit .oblast .oblast,
      share table .pit .kyiv .state, share table .pit .kyiv .hromada, share table .pit .kyiv .oblast] =
    [2500, 6000, 1500, 6000, 4000, 0] := by decide +kernel

/-- Kyiv takes the oblast's share of mineral rent (25%, and 12% for Assets) but not of oil and gas rent (2%, and 1%
for Assets) or of production-sharing revenue (5%, and 2,5% for Assets). -/
theorem kyiv_oblast_share :
    [share table .subsoil .kyiv .hromada, share table .subsoil .oblast .oblast + share table .subsoil .oblast .hromada,
      share table .subsoilAssets .kyiv .hromada,
      share table .subsoilAssets .oblast .oblast + share table .subsoilAssets .oblast .hromada,
      share table .oilGas .kyiv .hromada, share table .oilGas .oblast .oblast + share table .oilGas .oblast .hromada,
      share table .oilGasAssets .kyiv .hromada,
      share table .oilGasAssets .oblast .oblast + share table .oilGasAssets .oblast .hromada,
      share table .psa .kyiv .hromada, share table .psa .oblast .oblast + share table .psa .oblast .hromada] =
    [3000, 3000, 1500, 1500, 300, 500, 200, 300, 500, 1000] := by decide +kernel

/-- The stated local totals ("55 відсотків … у тому числі") hold on oblast territory; on Kyiv's they hold for the
environmental tax, damages and agricultural losses, and fail for production sharing, where only the hromada half
has a home. -/
theorem umbrellas_check :
    umbrellas.map (fun m => (localShare table m.src .oblast == m.bp, localShare table m.src .kyiv == m.bp)) =
    [(true, true), (true, true), (true, false), (true, false)] := by decide +kernel

/-- Agricultural losses: the 100% is Kyiv's only; in an oblast the 75% and 25% make it up. -/
theorem agri_losses_oblast : localShare table .agriLosses .oblast = 10000 := by decide +kernel

/-- Fines and the ID-document fee: the Code names one or two shares and is silent on the rest. -/
theorem fines_residual :
    [total table .autoFixedFines .oblast, total table .autoTransportFines .oblast, total table .offenceFines .oblast,
      total table .idDocServices .oblast] = [5000, 5000, 5000, 3000] := by decide +kernel

/-! ## Temporary overrides in розділ VI, in force in 2026

`in2026` applies them to `table`. Each carries its quote; tools/rules-budgetshares.ts checks the quote under the
пункт of розділ VI. -/

structure Override where
  punkt : String
  anchor : String
  quote : String

def o (punkt anchor quote : String) : Override := { punkt, anchor, quote }

def overrides : List Override := [
  o "22^7" "n4274" "у період дії воєнного стану, як виняток з положень пункту 43 частини другої та пункту 6^1 частини третьої статті 29 цього Кодексу, надходження до Державного спеціалізованого фонду фінансування загальнодержавних витрат на авіаційну діяльність",
  o "22^7" "n4274" "у повному обсязі зараховуються до спеціального фонду державного бюджету",
  o "60" "n4363" "як виняток з положень пунктів 1 і 1^1 частини першої статті 64 та пункту 1 частини першої статті 66 цього Кодексу, частина податку на доходи фізичних осіб від оподаткування доходів у вигляді грошового забезпечення, грошових винагород та інших виплат, одержаних військовослужбовцями, поліцейськими та особами рядового і начальницького складу",
  o "60" "n4363" "належить до доходів загального фонду відповідних місцевих бюджетів, зараховується в повному обсязі до спеціального фонду Державного бюджету України",
  o "60" "n4367" "2) з 1 січня 2024 року по 31 грудня року, в якому припинено чи скасовано воєнний стан"
]

/-- Пункт 60: the local shares of ПДФО on military and police pay go to the state's special fund. -/
def militaryPit (x : Row) : Row :=
  if x.level == .state then { x with src := .pitMilitary }
  else { x with src := .pitMilitary, level := .state, fund := .special }

/-- Пункт 22^7: the aviation fund goes to the state's special fund in full. -/
def aviationMartial (x : Row) : Row := if x.src == .aviationFund then { x with fund := .special } else x

/-- The Code as it applies in 2026: the base rows with 22^7 applied, plus ПДФО on military pay under пункт 60. -/
def in2026 : List Row := table.map aviationMartial ++ (table.filter (·.src == .pit)).map militaryPit

/-- Under пункт 60 nothing of ПДФО on military pay stays local, and it still sums to 100%. -/
theorem military_pit_2026 :
    [total in2026 .pitMilitary .oblast, total in2026 .pitMilitary .kyiv,
      localShare in2026 .pitMilitary .oblast, localShare in2026 .pitMilitary .kyiv] = [10000, 10000, 0, 0] := by
  decide +kernel

/-- Пункт 22^7 moves the aviation fund's 20% from the general to the special fund; the sum stays 100%. -/
theorem aviation_2026 :
    ((rowsOf in2026 .aviationFund .oblast).map fun x => (x.fund, x.bp)) = [(.special, 2000), (.special, 8000)] := by
  decide +kernel

/-- The overrides change who gets money, not how much is handed out: every other source sums as in the base. -/
theorem overrides_keep_sums : srcs.all (fun s => terrs.all fun t => total in2026 s t == total table s t) := by
  decide +kernel

/-- Пункт 60 п. 2: how the state spends what it takes (45% + 45% + 10%). Rows: share, anchor, quote. -/
def militaryUse : List (Nat × String × String) := [
  (4500, "n4368", "45 відсотків - Адміністрації Державної служби спеціального зв’язку та захисту інформації України"),
  (4500, "n4369", "45 відсотків - Міністерству з питань стратегічних галузей промисловості України"),
  (1000, "n4370", "10 відсотків - головним розпорядникам коштів державного бюджету, що належать до сектору безпеки і оборони")
]

theorem military_use_sums : (militaryUse.map (·.1)).sum = 10000 := by decide

end UaLaw.Rules.BudgetShares
