/*
PURPOSE:     Run all project do-files in order
AUTHOR:      Boamogeleng Motlhobogwa
DATE:        22 December 2026
MODIFIED BY:
DATE:
DATA SOURCE: World Bank, World Development Indicators (WDI)
*/


clear all

* Change the main project folder here only
global root   "/Users/bbmotlhobogwa/Downloads/2_world_dev_indicators"
global raw    "${root}/1_raw"
global do     "${root}/2_do"
global data   "${root}/3_data"
global output "${root}/4_output"

capture mkdir "${data}"
capture mkdir "${output}"

do "${do}/01_clean.do"
do "${do}/02_scorecard.do"
do "${do}/03_analysis.do"
do "${do}/04_metadata.do"
do "${do}/05_tracker_robustness.do"
