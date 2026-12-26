#----------------------------------------------------------------------------------------------
# Access to Electricity and Clean Cooking in Sub-Saharan Africa

**Author:** Boamogeleng Motlhobogwa

## How to run
1. Download the WDI CSV files from the World Bank Data Catalog into `1_raw/`.
2. In `2_do/00_master.do`, change the `root` path to your project folder.
3. Run `00_master.do` in Stata.

##------------------------------------------------------------------------------------------------
## Main question
Is Sub-Saharan Africa making fast and equal enough progress towards
universal access to electricity and clean cooking by 2030, and where
does Botswana stand?

## Research questions
	1. How has rural and urban access changed since 2010?
	2. Which countries are narrowing or widening the urban-rural gap?
	3. Who is on track for 2030?
	4. What is associated with rural access?

## Key findings
- **The gap widened:** average rural electricity access rose from about 24% to 36%
  (2010–2023) and urban access from 65% to 80%.
- **Electricity:** 34 countries are off track for universal rural access by 2030.
- **Clean cooking is further behind:** 46 of 48 countries are off track.
- **Botswana:** rural electricity access was flat (25.2% in 2010, 25.0% in 2023).
  Reaching 100% by 2030 needs about 10.7 points a year. The 2024 figure (45.9%)
  needs source verification.
- **Income:** 10% higher GDP per capita is associated with about 1.7 points more
  rural electricity access, with no clear link for clean cooking. These are
  associations, not causal effects.

*Averages are simple country averages, not weighted by population.*

## Dashboard
[View the interactive dashboard](https://public.tableau.com/app/profile/boamogeleng.motlhobogwa/viz/SSAElectricityAccessDashboard/Dashboard)


## M&E framework
| Indicator | Baseline | Latest | Target |
|---|---|---|---|
| Rural electricity access (%) | 2010 | 2023 | 100 by 2030 |
| Rural clean cooking access (%) | 2010 | 2024 | 100 by 2030 |
| Urban-rural electricity gap (percentage points) | 2010 | 2023 | 0 (project benchmark) |
| Urban-rural clean cooking gap (percentage points) | 2010 | 2024 | 0 (project benchmark) |

## Tools
Stata (cleaning and analysis), Excel (scorecard), Tableau (dashboard)

## Data source
World Bank, World Development Indicators

## Data quality decisions
- Chad, 2024: rural electricity of 100% treated as implausible and excluded.
- South Africa, 2023: rural and urban electricity excluded (inconsistent with total).
- Cabo Verde, 2023: minor inconsistency, retained.
- 2024 electricity: several large one-year jumps, so 2023 is the headline year.


![Scorecard summary] (4_output/scorecard_summary.jpg)
[Download the workbook](4_output/ssa_scorecard_analysis.xlsx)


## Project status
In progress
