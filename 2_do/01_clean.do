/*
PURPOSE:     Clean WDI data for Sub-Saharan Africa and check quality
AUTHOR:      Boamogeleng Motlhobogwa
DATE:        17 December 2026
MODIFIED BY:
DATE:
DATA SOURCE: World Bank WDI (WDICSV.csv, WDICountry.csv)
*/

clear all

* 1. Country details (Sub-Saharan Africa only)
import delimited "${raw}/WDICountry.csv", clear varnames(1) case(lower) ///
    bindquote(strict) maxquotedrows(unlimited) encoding("utf-8")
keep if region == "Sub-Saharan Africa"
keep countrycode shortname region incomegroup
tempfile countries
save `countries'

* 2. Main data
import delimited "${raw}/WDICSV.csv", clear varnames(1) case(lower) ///
    bindquote(strict) encoding("utf-8")

* Name year columns using their original headers
foreach v of varlist v* {
    local y : variable label `v'
    rename `v' yr`y'
}

* 3. Keep and name the indicators
gen var = ""
replace var = "elec_total" if indicatorcode == "EG.ELC.ACCS.ZS"
replace var = "elec_rural" if indicatorcode == "EG.ELC.ACCS.RU.ZS"
replace var = "elec_urban" if indicatorcode == "EG.ELC.ACCS.UR.ZS"
replace var = "cook_total" if indicatorcode == "EG.CFT.ACCS.ZS"
replace var = "cook_rural" if indicatorcode == "EG.CFT.ACCS.RU.ZS"
replace var = "cook_urban" if indicatorcode == "EG.CFT.ACCS.UR.ZS"
replace var = "pop_density" if indicatorcode == "EN.POP.DNST"
replace var = "rural_share" if indicatorcode == "SP.RUR.TOTL.ZS"
replace var = "gdp_pc" if indicatorcode == "NY.GDP.PCAP.KD"
drop if var == ""
keep countrycode var yr*

* 4. One row per country and year
reshape long yr, i(countrycode var) j(year)
rename yr value
reshape wide value, i(countrycode year) j(var) string
rename value* *

* 5. Merge, filter and calculate gaps
merge m:1 countrycode using `countries', keep(match) nogenerate
keep if year >= 2000

* Data quality: Chad's 2024 rural electricity value is implausible
* (100%, up 99.6 points in one year). Set to missing, pending source check.
list year elec_total elec_rural elec_urban ///
    if countrycode == "TCD" & inrange(year, 2020, 2024), noobs
replace elec_rural = . if countrycode == "TCD" & year == 2024

* South Africa 2023: total (87.7) is below both rural (94) and urban (96).
* Exclude rural and urban values pending source verification.
replace elec_rural = . if countrycode == "ZAF" & year == 2023
replace elec_urban = . if countrycode == "ZAF" & year == 2023

gen elec_gap = elec_urban - elec_rural
gen cook_gap = cook_urban - cook_rural

* 6. Check and save
isid countrycode year
order countrycode shortname incomegroup year
save "${data}/ssa_access.dta", replace
export delimited "${data}/ssa_access.csv", replace

* 7. Data quality checks
misstable summarize
tabstat elec_rural elec_urban cook_rural cook_urban gdp_pc, ///
    by(year) statistics(n)
list year elec_rural elec_urban cook_rural cook_urban ///
    if countrycode == "BWA", noobs
	
* Total access should lie between rural and urban access
list shortname year elec_total elec_rural elec_urban ///
    if !missing(elec_total, elec_rural, elec_urban) & ///
    (elec_total < min(elec_rural, elec_urban) - 1 | ///
     elec_total > max(elec_rural, elec_urban) + 1), noobs
