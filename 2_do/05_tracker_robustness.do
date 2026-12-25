/*
PURPOSE:     2030 tracker and robustness checks
AUTHOR:      Boamogeleng Motlhobogwa
DATE:        22 December 2026
MODIFIED BY:
DATE:
DATA SOURCE: ssa_access.dta
*/

capture log close
log using "${output}/05_robustness_log.log", replace text

* 1. 2030 tracker, using 2023 and 2024 as latest year
use "${data}/ssa_access.dta", clear
keep if inlist(year, 2010, 2023, 2024)
keep countrycode shortname year elec_rural cook_rural
reshape wide elec_rural cook_rural, i(countrycode shortname) j(year)

foreach v in elec_rural cook_rural {
    foreach end in 2023 2024 {
        gen act_`v'_`end' = (`v'`end' - `v'2010) / (`end' - 2010)
        gen req_`v'_`end' = (100 - `v'`end') / (2030 - `end')
        gen status_`v'_`end' = cond(missing(act_`v'_`end', req_`v'_`end'), ///
            "No data", cond(act_`v'_`end' >= req_`v'_`end', ///
            "On track", "Off track"))
        tabulate status_`v'_`end'
    }
}
export excel using "${output}/ssa_tracker.xlsx", ///
    firstrow(variables) replace

* 2. Regression robustness
use "${data}/ssa_access.dta", clear
keep if inrange(year, 2010, 2024)
encode countrycode, gen(country_id)
xtset country_id year
gen ln_gdp = ln(gdp_pc)
local x ln_gdp pop_density rural_share

foreach y in elec_rural cook_rural {
    bysort country_id: egen n_`y' = count(`y')
    xtreg `y' `x' i.year, fe vce(cluster country_id)
    estimates store main
    xtreg `y' `x' i.year if year < 2024, fe vce(cluster country_id)
    estimates store no2024
    xtreg `y' `x' i.year if n_`y' == 15, fe vce(cluster country_id)
    estimates store complete
    display "Outcome: `y'"
    estimates table main no2024 complete, keep(`x') ///
        b(%9.3f) se(%9.3f) p(%9.3f) stats(N N_clust)
}

* 3. Large one-year changes in 2024
bysort countrycode (year): gen chg = elec_rural - elec_rural[_n-1]
list shortname elec_rural chg if year == 2024 & abs(chg) >= 10 ///
    & !missing(chg), noobs

log close
