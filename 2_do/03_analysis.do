/*
PURPOSE:     Describe rural access and examine associated factors
AUTHOR:      Boamogeleng Motlhobogwa
DATE:        18 December 2026
MODIFIED BY:
DATE:
DATA SOURCE: ssa_access.dta (created by 01_clean.do)
*/

use "${data}/ssa_access.dta", clear
capture log close
log using "${output}/03_analysis_log.log", replace text

keep if inrange(year, 2010, 2024)
encode countrycode, gen(country_id)
xtset country_id year
gen ln_gdp = ln(gdp_pc)

* 1. Descriptive statistics
summarize elec_rural cook_rural ln_gdp pop_density rural_share

* 2. Country and year fixed effects, clustered errors
foreach y in elec_rural cook_rural {
    xtreg `y' ln_gdp pop_density rural_share i.year, fe vce(cluster country_id)
}

log close
