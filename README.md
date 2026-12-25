# Access to Electricity and Clean Cooking in Sub-Saharan Africa

**Author:** Boamogeleng Motlhobogwa

## How to run
1. Download the WDI CSV files from the World Bank Data Catalog into `1_raw/`.
2. In `2_do/00_master.do`, change the `root` path to your project folder.
3. Run `00_master.do` in Stata.

#----------------------------------------------------------------------------------------------

## Main question
Is Sub-Saharan Africa making fast and equal enough progress towards
universal access to electricity and clean cooking by 2030, and where
does Botswana stand?

## Research questions
	1. How has rural and urban access changed since 2010?
	2. Which countries are narrowing or widening the urban-rural gap?
	3. Who is on track for 2030?
	4. What is associated with rural access?

## M&E framework
| Indicator | Baseline | Latest | Target |
|---|---|---|---|
| Rural electricity access (%) | 2010 | 2023 | 100 by 2030 |
| Rural clean cooking access (%) | 2010 | 2024 | 100 by 2030 |
| Urban-rural electricity gap (percentage points) | 2010 | 2023 | 0 (project benchmark) |
| Urban-rural clean cooking gap (percentage points) | 2010 | 2024 | 0 (project benchmark) |

## Tools
Stata (cleaning and analysis), Excel (scorecard), Tableau (dashboard in development)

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
