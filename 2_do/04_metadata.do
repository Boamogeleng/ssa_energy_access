/*
PURPOSE:     Build a data dictionary and collect source notes
AUTHOR:      Boamogeleng Motlhobogwa
DATE:        19 December 2026
MODIFIED BY:
DATE:
DATA SOURCE: WDISeries, WDIcountry-series, WDIfootnote, WDIseries-time
*/

clear all
local book "${output}/ssa_metadata.xlsx"
capture erase "`book'"

use countrycode using "${data}/ssa_access.dta", clear
duplicates drop
tempfile ssa
save `ssa'

foreach f in WDISeries WDIcountry-series WDIfootnote WDIseries-time {
    import delimited "${raw}/`f'.csv", clear varnames(1) case(lower) ///
        bindquote(strict) maxquotedrows(unlimited) encoding("utf-8") ///
        stringcols(_all)

    keep if inlist(seriescode, "EG.ELC.ACCS.ZS", "EG.ELC.ACCS.RU.ZS", ///
        "EG.ELC.ACCS.UR.ZS", "EG.CFT.ACCS.ZS", "EG.CFT.ACCS.RU.ZS", ///
        "EG.CFT.ACCS.UR.ZS", "EN.POP.DNST", "SP.RUR.TOTL.ZS", ///
        "NY.GDP.PCAP.KD")

    capture confirm variable countrycode
    if !_rc {
        merge m:1 countrycode using `ssa', keep(match) nogenerate
    }
    if "`f'" == "WDISeries" {
        keep seriescode indicatorname longdefinition source licensetype
    }

    display "`f': " _N " matching rows"
    if _N > 0 {
        export excel using "`book'", sheet("`f'", replace) firstrow(variables)
    }
}
