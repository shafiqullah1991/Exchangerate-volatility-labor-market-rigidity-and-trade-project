
//Campus & Nugent (2018) LMR Index
//developed countries
cd "C:\Users\shafi\Desktop\Data_Cleaning_ERV\20230727_results_for_publication"

clear all 
use vol_resid_lnewrer.dta
//merging with output dataset
merge 1:m source sic year using output_all_countries.dta
drop _merge
keep if non_dev_countries==1

encode industry, gen(ind)
drop industry
rename ind industry

merge m:1 source using LAMRIG_index1.dta
keep if _merge==3
drop _merge

egen mean_vol=mean (vol_resid_ewrer)
egen st_vol=sd (vol_resid_ewrer)
gen vol_minu_mean=vol_resid_ewrer-mean_vol
gen sta_volatility=vol_minu_mean/st_vol
drop mean_vol st_vol vol_minu_mean vol_resid_ewrer
rename sta_volatility vol_resid_ewrer

encode source, gen(country)
sort country sic 
egen panel_var= group(country sic)
set obs 7376
xtset panel_var year 

gen lnexport=ln(export)
bysort panel_var: gen dif_lnexport=lnexport-lnexport[_n-1]

gen lnEWRER_level=ln(level_EWRER)
bysort panel_var: gen dif_lnewrer=lnEWRER_level-lnEWRER_level[_n-1]
gen dif_lnEWRER_Lag1=l1.dif_lnewrer

gen interaction_vol_regidity=vol_resid_ewrer*standarized_rigidity_index
save C:\Users\shafi\Desktop\Data_Cleaning_ERV\20230727_results_for_publication\final_LAMRIG_vol1_developing.dta, replace 
***************************************************************************************************

///Five regression estimation
clear all
set more off
use final_LAMRIG_vol1_developing.dta, clear

#delimit;

global y			dif_lnexport;

global x			interaction_vol_regidity;

global controls		vol_resid_ewrer
					dif_lnewrer
					dif_lnEWRER_Lag1
					;
cr delimit				
				

***Regressions based on Professor's comment:
*1. 
//In the first column, put just country fixed effect, time fixed effect and industry fixed effect. but no other control variables:
//vce(cluster country industry)
set more off
eststo: reghdfe $y $x $controls, absorb(country sic year) vce(cluster panel_var)
outreg2 using "sta_vol20230727bbb.xls", replace keep ($x $controls) addtext(Country-Industry FE, No, Country-Time FE, No, Industry-Time FE, No, Country FE, Yes, Industry FE, Yes, Time FE, Yes) 

*2. 
//Include time fe, industry fe, country-time fe & country-industry fe:
//gen Country_time_interaction=i.CountryName*i.Year
eststo: reghdfe $y $x $controls i.country#i.year i.country#i.sic, absorb(country sic year) vce(cluster panel_var)
outreg2 using "sta_vol20230727bbb.xls", append  keep ($x $controls) addtext(Country-Industry FE, Yes, Country-Time FE, Yes, Industry-Time FE, No, Country FE, Yes, Industry FE, Yes, Time FE, Yes)

*3.
//Include time fe, industry fe, industry-time fe and country-industry fe:
eststo: reghdfe $y $x $controls i.sic#i.year i.country#i.sic, absorb(country sic year) vce(cluster panel_var)
outreg2 using "sta_vol20230727bbb.xls", append keep ($x $controls) addtext(Country-Industry FE, Yes, Country-Time FE, No, Industry-Time FE, Yes, Country FE, Yes, Industry FE, Yes, Time FE, Yes)

*4.
//Include time fe, industry fe, industry-time fe, industry-time fe & country-industry fe:
//gen industry_time_interaction=Industry*Year
eststo: reghdfe $y $x $controls i.country#i.year i.sic#i.year i.country#i.sic, absorb(country sic year) vce(cluster panel_var)
outreg2 using "sta_vol20230727bbb.xls", append keep ($x $controls) addtext(Country-Industry FE, Yes, Country-Time FE, Yes, Industry-Time FE, Yes, Country FE, Yes, Industry FE, Yes, Time FE, Yes)
eststo clear
**********************************************************************************************
