/*
PURPOSE:     Compare access in 2010 and 2024 and export to Excel
AUTHOR:      Boamogeleng Motlhobogwa
DATE:        18 December 2026
MODIFIED BY:
DATE:
DATA SOURCE: ssa_access.dta (created by 01_clean.do)
*/

* Electricity: 2010-2023. Clean cooking: 2010-2024.
use "${data}/ssa_access.dta", clear
keep if inlist(year, 2010, 2023, 2024)
keep countrycode shortname incomegroup year elec_rural elec_urban ///
    elec_gap cook_rural cook_urban cook_gap

reshape wide elec_rural elec_urban elec_gap cook_rural cook_urban ///
    cook_gap, i(countrycode shortname incomegroup) j(year)

foreach v in elec_rural elec_urban elec_gap {
    gen chg_`v' = (`v'2023 - `v'2010) / 13
}
foreach v in cook_rural cook_urban cook_gap {
    gen chg_`v' = (`v'2024 - `v'2010) / 14
}

export excel using "${output}/ssa_scorecard.xlsx", sheet("data") ///
    firstrow(variables) replace
