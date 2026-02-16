

cd "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\20230727_results_for_publication\output_files"

/*
clear all
import excel "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\raw_data\data_code_files\cpi_codes.xlsx", sheet("Sheet1") firstrow
save cpi_code.dta, replace 

clear all
import excel "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\raw_data\data_code_files\currency_codes.xlsx", sheet("Sheet1") firstrow
save currency_code.dta, replace 

clear all
import excel "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\raw_data\data_code_files\exchange_rate.xlsx", sheet("Sheet1") firstrow
save exchange_rate_data.dta, replace 

clear all
import excel "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\raw_data\data_code_files\inflation.xlsx", sheet("Sheet1") firstrow
save inflation_data.dta, replace 

clear all
import excel "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\raw_data\data_code_files\gdp_code.xlsx", sheet("Sheet1") firstrow
save country_code_gdp.dta, replace

clear all
import excel "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\raw_data\data_code_files\gdp_growth_data.xlsx", sheet("Sheet1") firstrow
save gdp_growth.dta, replace 
*************************************************************************************

clear all
set more off 

/* I convert from wide to long format data */
#delimit ;
clear all;

local numb=1;
foreach x in AFN	ALL	DZD	AOA	XCD	ARS	AMD	AWG	AUD1	EUR1	AZN	BSD	BHD	BDT	BBD	BYN	EUR2	XOF1	BMD	BTN	BOB	BAM	BWP	BRL	USD1	
BND	BGN	XOF2	BIF	CVE	KHR	XAF1	CAD	XAF2	XAF3	CLP	HDK	MOP	CYN	COP	CDF	XAF4	CRC	XOF3	HRK	EUR3	CZK	DKK	DJF	XCD1 DOP	
USD2	EGP	USD3	XAF5	EUR4	ESWA	ETB	FJD	EUR5	EUR6	XAF6 GMD	GEL	EUR7	GHS	EUR8	XCD2	GTQ	GNF	XOF4 HTG HNL	
HUF	ISK	INR	IDR	IRR	IQD	EUR9	ILS	EUR10	JMD	JPY	JOD	KZT	KES	AUD2	KRW	KOS	KWD	KGS	LAK	LVL	LBP	LRD	LYD	LTL	EUR11 MKD MGA MWK MYR	
MVR	XOF5	EUR12	EUR13	MRU	MUR	MXN	MDL	MNT	EUR14	XCD3	MAD	MZN	MMK	NAD	NPR	EUR15	ANG	XPF	NZD	NIO	XOF6 NGN NOK OMR	PKR	
USD4	PYG	PEN	PHP	PLN	EUR16	QAR	RON	RUB	RWF	WST	SAR	XOF7	RSD	SGD	EUR17	EUR18	ZAR	EUR19	LKR	SDG	SEK	CHE	SYP	TJS	TWD	TZS	
THB	USD5	XOF8	TOP	TTD	TND	TRY	TMT UGX	UAH	AED	GBP	USD6 CUP	UYI	UZS	VEF	VND	YER	ZMW	ZWL

  {;

use exchange_rate_data.dta;

keep year month `x';
gen currency_code="`x'";
gen exchange_rate=`x';
drop `x';
save exchange_temp`numb'.dta, replace;
local numb=`numb'+1;

clear all;
};
use exchange_temp1.dta;
forvalue i=2/177 {;
append using exchange_temp`i'.dta, force;
};

save exchange_long_format.dta, replace;
#delimit cr


//I convert GDP data from wide to long format data
#delimit ;
clear all;

local numb=1;
foreach x in AFG_gdp ALB_gdp DZA_gdp AGO_gdp ATG_gdp ARG_gdp ARM_gdp ABW_gdp AUS_gdp  
AZE_gdp BHS_gdp BHR_gdp BGD_gdp BRB_gdp BLR_gdp BEL_gdp BEN_gdp BMU_gdp BTN_gdp BOL_gdp 
BIH_gdp BWA_gdp BRA_gdp VGB_gdp BRN_gdp BGR_gdp BFA_gdp BDI_gdp CPV_gdp KHM_gdp CMR_gdp 
CAN_gdp CAF_gdp TCD_gdp CHL_gdp HKG_gdp MAC_gdp CHN_gdp COL_gdp COD_gdp COG_gdp CRI_gdp 
CIV_gdp HRV_gdp CUB_gdp CYP_gdp CZE_gdp DNK_gdp DJI_gdp DMA_gdp DOM_gdp ECU_gdp EGY_gdp 
SLV_gdp GNQ_gdp EST_gdp SWZ_gdp ETH_gdp FJI_gdp FIN_gdp FRA_gdp GAB_gdp GMB_gdp GEO_gdp 
DEU_gdp GHA_gdp GRC_gdp GRL_gdp GTM_gdp GIN_gdp GNB_gdp HTI_gdp HND_gdp HUN_gdp ISL_gdp 
IND_gdp IDN_gdp IRN_gdp IRQ_gdp IRL_gdp ISR_gdp ITA_gdp JAM_gdp JPN_gdp JOR_gdp KAZ_gdp 
KEN_gdp KIR_gdp KOR_gdp KOS_gdp KWT_gdp KGZ_gdp LAO_gdp LVA_gdp LBN_gdp LBR_gdp LBY_gdp 
LTU_gdp LUX_gdp MKD_gdp MDG_gdp MWI_gdp MYS_gdp MDV_gdp MLI_gdp MLT_gdp MTQ_gdp MRT_gdp 
MUS_gdp MEX_gdp MDA_gdp MNG_gdp MNE_gdp MSR_gdp MAR_gdp MOZ_gdp MMR_gdp NAM_gdp NPL_gdp 
NLD_gdp ANT_gdp NCL_gdp NZL_gdp NIC_gdp NER_gdp NGA_gdp NOR_gdp OMN_gdp PAK_gdp PAN_gdp 
PRY_gdp PER_gdp PHL_gdp POL_gdp PRT_gdp QAT_gdp ROU_gdp RUS_gdp RWA_gdp WSM_gdp SAU_gdp 
SEN_gdp SRB_gdp SGP_gdp SVK_gdp SVN_gdp ZAF_gdp ESP_gdp LKA_gdp SDN_gdp SWE_gdp CHE_gdp 
SYR_gdp TJK_gdp TWD_gdp TZA_gdp THA_gdp TLS_gdp TGO_gdp TON_gdp TTO_gdp TUN_gdp TUR_gdp 
TKM_gdp UGA_gdp UKR_gdp ARE_gdp GBR_gdp USA_gdp URY_gdp UZB_gdp VEN_gdp VNM_gdp YEM_gdp 
ZMB_gdp ZWE_gdp AUT_gdp


  {;

use gdp_growth.dta;

keep year `x';
gen country_code_gdp="`x'";
gen gdp=`x';
drop `x';
save gdp_temp`numb'.dta, replace;
local numb=`numb'+1;

clear all;
};
use gdp_temp1.dta;
forvalue i=2/177 {;
append using gdp_temp`i'.dta, force;
};
drop if year==.;
save gdp_long_format.dta, replace;
#delimit cr



clear all
set more off 

//I convert from wide to long format data 
#delimit ;
clear all;

local numb=1;
foreach x in AFG_cpi ALB_cpi DZA_cpi AGO_cpi ATG_cpi ARG_cpi ARM_cpi ABW_cpi AUS_cpi AUT_cpi AZE_cpi BHS_cpi BHR_cpi BGD_cpi
	BRB_cpi	BLR_cpi	BEL_cpi	BEN_cpi	BMU_cpi	BTN_cpi	BOL_cpi	BIH_cpi	BWA_cpi	BRA_cpi	VGB_cpi	BRN_cpi	BGR_cpi	BFA_cpi	BDI_cpi	
	CPV_cpi	KHM_cpi	CMR_cpi	CAN_cpi	CAF_cpi	TCD_cpi	CHL_cpi	HKG_cpi	MAC_cpi	CHN_cpi	COL_cpi	COD_cpi	COG_cpi	CRI_cpi	CIV_cpi	
	HRV_cpi	CUB_cpi	CYP_cpi	CZE_cpi	DNK_cpi	DJI_cpi	DMA_cpi	DOM_cpi	ECU_cpi	EGY_cpi	SLV_cpi	GNQ_cpi	EST_cpi	SWZ_cpi	ETH_cpi	
	FJI_cpi	FIN_cpi	FRA_cpi	GAB_cpi	GMB_cpi	GEO_cpi	DEU_cpi	GHA_cpi	GRC_cpi	GRL_cpi	GTM_cpi	GIN_cpi	GNB_cpi	HTI_cpi	HND_cpi	
	HUN_cpi	ISL_cpi	IND_cpi	IDN_cpi	IRN_cpi	IRQ_cpi	IRL_cpi	ISR_cpi	ITA_cpi	JAM_cpi	JPN_cpi	JOR_cpi	KAZ_cpi	KEN_cpi	KIR_cpi	
	KOR_cpi	KOS_cpi	KWT_cpi	KGZ_cpi	LAO_cpi	LVA_cpi	LBN_cpi	LBR_cpi	LBY_cpi	LTU_cpi	LUX_cpi	MKD_cpi	MDG_cpi	MWI_cpi	
	MYS_cpi	MDV_cpi	MLI_cpi	MLT_cpi	MTQ_cpi	MRT_cpi	MUS_cpi	MEX_cpi	MDA_cpi	MNG_cpi	MNE_cpi	MSR_cpi	MAR_cpi	MOZ_cpi	MMR_cpi	
	NAM_cpi	NPL_cpi	NLD_cpi	ANT_cpi	NCL_cpi	NZL_cpi	NIC_cpi	NER_cpi	NGA_cpi	NOR_cpi	OMN_cpi	PAK_cpi	PAN_cpi	PRY_cpi	PER_cpi	
	PHL_cpi	POL_cpi	PRT_cpi	QAT_cpi	ROU_cpi	RUS_cpi	RWA_cpi	WSM_cpi	SAU_cpi	SEN_cpi	SRB_cpi	SGP_cpi	SVK_cpi	SVN_cpi	ZAF_cpi	
	ESP_cpi	LKA_cpi	SDN_cpi	SWE_cpi	CHE_cpi	SYR_cpi	TJK_cpi	TWD_cpi	TZA_cpi	THA_cpi	TLS_cpi	TGO_cpi	TON_cpi	TTO_cpi	TUN_cpi	
	TUR_cpi	UGA_cpi	UKR_cpi	ARE_cpi	GBR_cpi	USA_cpi	TKM_cpi	URY_cpi	UZB_cpi	VEN_cpi	VNM_cpi	YEM_cpi	ZMB_cpi	ZWE_cpi

 {;

use inflation_data.dta;

keep year month `x';
gen cpi_code="`x'";
gen inflation=`x';
drop `x';
save cpi_temp`numb'.dta, replace;
local numb=`numb'+1;

clear all;
};
use cpi_temp1.dta;
forvalue i=2/177 {;
append using cpi_temp`i'.dta;
};

save inflation_long_format.dta, replace;

#delimit cr

********************************************************************************

clear all 
set more off 
use inflation_long_format.dta 

encode cpi_code, gen(country_code)

//keep if country_code==168

//convert inflation rate to decimal"
gen inf_decimal=inflation/100

//convert the annual inflation to monthly by adding one to inflation and then powered by 1/12:
gen inflation_plus_one=inf_decimal+1
gen infl_powered=inflation_plus_one^(1/12)

//Calculate CPI from Inflation:
//One is already added to inflation in all periods:	
gen lninflation=ln(infl_powered)


//As there are 177 countries's inflation rate and the summation of inflation should be specific to each country, so I used the following loop command:
gen sum_ln_inf=0
sort country_code year month
forval i=1/177{ 
replace sum_ln_inf =sum(lninflation) if country_code==`i'
}

gen double cpi2=exp(sum_ln_inf)


//Normalizing the CPI:

//loop within loop: generating initial value of CPI (January 2005) 
sort country_code year month
gen initial_cpi=0

forval i = 2005/2018 {
	forval m=1/12{
			sort country_code year month
		by country_code: replace initial_cpi=cpi2[1]
		}
	}
	
gen normalized_cpi=cpi2/initial_cpi
gen cpi=normalized_cpi*100

egen panel_val=group(year month)

keep year month country_code cpi cpi_code
save cpi_long_format.dta, replace

********************************************************************************

//first b long format data
clear all
use exchange_long_format.dta

replace currency_code= "Afghanistan"  if currency_code=="AFN"
replace currency_code= "Albania"  if currency_code=="ALL"
replace currency_code= "Algeria"  if currency_code=="DZD"
replace currency_code= "Angola"  if currency_code=="AOA"
replace currency_code= "Antigua and Barbuda"  if currency_code=="XCD"
replace currency_code= "Argentina"  if currency_code=="ARS"
replace currency_code= "Armenia"  if currency_code=="AMD"
replace currency_code= "Aruba"  if currency_code=="AWG"
replace currency_code= "Australia"  if currency_code=="AUD1"
replace currency_code= "Austria"  if currency_code=="EUR1"
replace currency_code= "Azerbaijan"  if currency_code=="AZN"
replace currency_code= "Bahamas"  if currency_code=="BSD"
replace currency_code= "Bahrain"  if currency_code=="BHD"
replace currency_code= "Bangladesh"  if currency_code=="BDT"
replace currency_code= "Barbados"  if currency_code=="BBD"
replace currency_code= "Belarus"  if currency_code=="BYN"
replace currency_code= "Belgium"  if currency_code=="EUR2"
replace currency_code= "Benin"  if currency_code=="XOF1"
replace currency_code= "Bermuda"  if currency_code=="BMD"
replace currency_code= "Bhutan"  if currency_code=="BTN"
replace currency_code= "Bolivia, Plurinational State of"  if currency_code=="BOB"
replace currency_code= "Bosnia and Herzegovina"  if currency_code=="BAM"
replace currency_code= "Botswana"  if currency_code=="BWP"
replace currency_code= "Brazil"  if currency_code=="BRL"
replace currency_code= "British Virgin Islands"  if currency_code=="USD1"
replace currency_code= "Brunei Darussalam"  if currency_code=="BND"
replace currency_code= "Bulgaria"  if currency_code=="BGN"
replace currency_code= "Burkina Faso"  if currency_code=="XOF2"
replace currency_code= "Burundi"  if currency_code=="BIF"
replace currency_code= "Cabo Verde"  if currency_code=="CVE"
replace currency_code= "Cambodia"  if currency_code=="KHR"
replace currency_code= "Cameroon"  if currency_code=="XAF1"
replace currency_code= "Canada"  if currency_code=="CAD"
replace currency_code= "Central African Republic"  if currency_code=="XAF2"
replace currency_code= "Chad"  if currency_code=="XAF3"
replace currency_code= "Chile"  if currency_code=="CLP"
replace currency_code= "Hong Kong, China"  if currency_code=="HDK"
replace currency_code= "Macao, China"  if currency_code=="MOP"
replace currency_code= "China"  if currency_code=="CYN"
replace currency_code= "Colombia"  if currency_code=="COP"
replace currency_code= "Congo, Democratic Republic of the"  if currency_code=="CDF"
replace currency_code= "Congo"  if currency_code=="XAF4"
replace currency_code= "Costa_Rica"  if currency_code=="CRC"
replace currency_code= "Côte d'Ivoire"  if currency_code=="XOF3"
replace currency_code= "Croatia"  if currency_code=="HRK"
replace currency_code= "Cuba" if currency_code=="CUP"
replace currency_code= "Cyprus"  if currency_code=="EUR3"
replace currency_code= "Czech_Republic"  if currency_code=="CZK"
replace currency_code= "Denmark"  if currency_code=="DKK"
replace currency_code= "Djibouti"  if currency_code=="DJF"
replace currency_code= "Dominica"  if currency_code=="XCD1"
replace currency_code= "Dominican Republic"  if currency_code=="DOP"
replace currency_code= "Ecuador"  if currency_code=="USD2"
replace currency_code= "Egypt"  if currency_code=="EGP"
replace currency_code= "El Salvador"  if currency_code=="USD3"
replace currency_code= "Equatorial Guinea"  if currency_code=="XAF5"
replace currency_code= "Estonia"  if currency_code=="EUR4"
replace currency_code= "Eswatini"  if currency_code=="ESWA"
replace currency_code= "Ethiopia"  if currency_code=="ETB"
replace currency_code= "Fiji"  if currency_code=="FJD"
replace currency_code= "Finland"  if currency_code=="EUR5"
replace currency_code= "France"  if currency_code=="EUR6"
replace currency_code= "Gabon"  if currency_code=="XAF6"
replace currency_code= "Gambia"  if currency_code=="GMD"
replace currency_code= "Georgia"  if currency_code=="GEL"
replace currency_code= "Germany"  if currency_code=="EUR7"
replace currency_code= "Ghana"  if currency_code=="GHS"
replace currency_code= "Greece"  if currency_code=="EUR8"
replace currency_code= "Grenada"  if currency_code=="XCD2"
replace currency_code= "Guatemala"  if currency_code=="GTQ"
replace currency_code= "Guinea"  if currency_code=="GNF"
replace currency_code= "Guinea-Bissau"  if currency_code=="XOF4"
replace currency_code= "Haiti"  if currency_code=="HTG"
replace currency_code= "Honduras"  if currency_code=="HNL"
replace currency_code= "Hungary"  if currency_code=="HUF"
replace currency_code= "Iceland"  if currency_code=="ISK"
replace currency_code= "India"  if currency_code=="INR"
replace currency_code= "Indonesia"  if currency_code=="IDR"
replace currency_code= "Iran"  if currency_code=="IRR"
replace currency_code= "Iraq"  if currency_code=="IQD"
replace currency_code= "Ireland"  if currency_code=="EUR9"
replace currency_code= "Israel"  if currency_code=="ILS"
replace currency_code= "Italy"  if currency_code=="EUR10"
replace currency_code= "Jamaica"  if currency_code=="JMD"
replace currency_code= "Japan"  if currency_code=="JPY"
replace currency_code= "Jordan"  if currency_code=="JOD"
replace currency_code= "Kazakhstan"  if currency_code=="KZT"
replace currency_code= "Kenya"  if currency_code=="KES"
replace currency_code= "Kiribati"  if currency_code=="AUD2"
replace currency_code= "Korea_Republic"  if currency_code=="KRW"
replace currency_code= "Kosovo"  if currency_code=="KOS"
replace currency_code= "Kuwait"  if currency_code=="KWD"
replace currency_code= "Kyrgyzstan"  if currency_code=="KGS"
replace currency_code= "Lao People's Democratic Republic"  if currency_code=="LAK"
replace currency_code= "Latvia"  if currency_code=="LVL"
replace currency_code= "Lebanon"  if currency_code=="LBP"
replace currency_code= "Liberia"  if currency_code=="LRD"
replace currency_code= "Libya, State of"  if currency_code=="LYD"
replace currency_code= "Lithuania"  if currency_code=="LTL"
replace currency_code= "Luxembourg"  if currency_code=="EUR11"
replace currency_code= "Macedonia, North"  if currency_code=="MKD"
replace currency_code= "Madagascar"  if currency_code=="MGA"
replace currency_code= "Malawi"  if currency_code=="MWK"
replace currency_code= "Malaysia"  if currency_code=="MYR"
replace currency_code= "Maldives"  if currency_code=="MVR"
replace currency_code= "Mali"  if currency_code=="XOF5"
replace currency_code= "Malta"  if currency_code=="EUR12"
replace currency_code= "Martinique"  if currency_code=="EUR13"
replace currency_code= "Mauritania"  if currency_code=="MRU"
replace currency_code= "Mauritius"  if currency_code=="MUR"
replace currency_code= "Mexico"  if currency_code=="MXN"
replace currency_code= "Moldova, Republic of"  if currency_code=="MDL"
replace currency_code= "Mongolia"  if currency_code=="MNT"
replace currency_code= "Montenegro"  if currency_code=="EUR14"
replace currency_code= "Montserrat"  if currency_code=="XCD3"
replace currency_code= "Morocco"  if currency_code=="MAD"
replace currency_code= "Mozambique"  if currency_code=="MZN"
replace currency_code= "Myanmar"  if currency_code=="MMK"
replace currency_code= "Namibia"  if currency_code=="NAD"
replace currency_code= "Nepal"  if currency_code=="NPR"
replace currency_code= "Netherlands"  if currency_code=="EUR15"
replace currency_code= "Netherlands Antilles"  if currency_code=="ANG"
replace currency_code= "New Caledonia"  if currency_code=="XPF"
replace currency_code= "New_Zealand"  if currency_code=="NZD"
replace currency_code= "Nicaragua"  if currency_code=="NIO"
replace currency_code= "Niger"  if currency_code=="XOF6"
replace currency_code= "Nigeria"  if currency_code=="NGN"
replace currency_code= "Norway"  if currency_code=="NOK"
replace currency_code= "Oman"  if currency_code=="OMR"
replace currency_code= "Pakistan"  if currency_code=="PKR"
replace currency_code= "Panama"  if currency_code=="USD4"
replace currency_code= "Paraguay"  if currency_code=="PYG"
replace currency_code= "Peru"  if currency_code=="PEN"
replace currency_code= "Philippines"  if currency_code=="PHP"
replace currency_code= "Poland"  if currency_code=="PLN"
replace currency_code= "Portugal"  if currency_code=="EUR16"
replace currency_code= "Qatar"  if currency_code=="QAR"
replace currency_code= "Romania"  if currency_code=="RON"
replace currency_code= "Russia"  if currency_code=="RUB"
replace currency_code= "Rwanda"  if currency_code=="RWF"
replace currency_code= "Samoa"  if currency_code=="WST"
replace currency_code= "Saudi_Arabia"  if currency_code=="SAR"
replace currency_code= "Senegal"  if currency_code=="XOF7"
replace currency_code= "Serbia"  if currency_code=="RSD"
replace currency_code= "Singapore"  if currency_code=="SGD"
replace currency_code= "Slovakia"  if currency_code=="EUR17"
replace currency_code= "Slovenia"  if currency_code=="EUR18"
replace currency_code= "South_Africa"  if currency_code=="ZAR"
replace currency_code= "Spain"  if currency_code=="EUR19"
replace currency_code= "Sri Lanka"  if currency_code=="LKR"
replace currency_code= "Sudan"  if currency_code=="SDG"
replace currency_code= "Sweden"  if currency_code=="SEK"
replace currency_code= "Switzerland"  if currency_code=="CHE"
replace currency_code= "Syrian Arab Republic"  if currency_code=="SYP"
replace currency_code= "Tajikistan"  if currency_code=="TJS"
replace currency_code= "Taipei_Chinese"  if currency_code=="TWD"
replace currency_code= "Tanzania, United Republic of"  if currency_code=="TZS"
replace currency_code= "Thailand"  if currency_code=="THB"
replace currency_code= "Timor-Leste"  if currency_code=="USD5"
replace currency_code= "Togo"  if currency_code=="XOF8"
replace currency_code= "Tonga"  if currency_code=="TOP"
replace currency_code= "Trinidad and Tobago"  if currency_code=="TTD"
replace currency_code= "Tunisia"  if currency_code=="TND"
replace currency_code= "Turkey"  if currency_code=="TRY"
replace currency_code= "Turkmenistan"  if currency_code=="TMT"
replace currency_code= "Uganda"  if currency_code=="UGX"
replace currency_code= "Ukraine"  if currency_code=="UAH"
replace currency_code= "United Arab Emirates"  if currency_code=="AED"
replace currency_code= "United_Kingdom"  if currency_code=="GBP"
replace currency_code= "United_States"  if currency_code=="USD6"
replace currency_code= "Uruguay"  if currency_code=="UYI"
replace currency_code= "Uzbekistan"  if currency_code=="UZS"
replace currency_code= "Venezuela, Bolivarian Republic of"  if currency_code=="VEF"
replace currency_code= "Viet_Nam"  if currency_code=="VND"
replace currency_code= "Yemen"  if currency_code=="YER"
replace currency_code= "Zambia"  if currency_code=="ZMW"
replace currency_code= "Zimbabwe"  if currency_code=="ZWL"
save exchaneg_long_format_ver2.dta,replace


clear all
use gdp_long_format.dta

gen country="a"
replace country="Afghanistan" if country_code_gdp=="AFG_gdp"
replace country= "Albania" if country_code_gdp=="ALB_gdp"
replace country= "Algeria" if country_code_gdp=="DZA_gdp"
replace country= "Angola" if country_code_gdp=="AGO_gdp"
replace country= "Antigua and Barbuda" if country_code_gdp=="ATG_gdp"
replace country= "Argentina" if country_code_gdp=="ARG_gdp"
replace country= "Armenia" if country_code_gdp=="ARM_gdp"
replace country= "Aruba" if country_code_gdp=="ABW_gdp"
replace country= "Australia" if country_code_gdp=="AUS_gdp"
replace country= "Austria" if country_code_gdp=="AUT_gdp"
replace country= "Azerbaijan" if country_code_gdp=="AZE_gdp"
replace country= "Bahamas" if country_code_gdp=="BHS_gdp"
replace country= "Bahrain" if country_code_gdp=="BHR_gdp"
replace country= "Bangladesh" if country_code_gdp=="BGD_gdp"
replace country= "Barbados" if country_code_gdp=="BRB_gdp"
replace country= "Belarus" if country_code_gdp=="BLR_gdp"
replace country= "Belgium" if country_code_gdp=="BEL_gdp"
replace country= "Benin" if country_code_gdp=="BEN_gdp"
replace country= "Bermuda" if country_code_gdp=="BMU_gdp"
replace country= "Bhutan" if country_code_gdp=="BTN_gdp"
replace country= "Bolivia, Plurinational State of" if country_code_gdp=="BOL_gdp"
replace country= "Bosnia and Herzegovina" if country_code_gdp=="BIH_gdp"
replace country= "Botswana" if country_code_gdp=="BWA_gdp"
replace country= "Brazil" if country_code_gdp=="BRA_gdp"
replace country= "British Virgin Islands" if country_code_gdp=="VGB_gdp"
replace country= "Brunei Darussalam" if country_code_gdp=="BRN_gdp"
replace country= "Bulgaria" if country_code_gdp=="BGR_gdp"
replace country= "Burkina Faso" if country_code_gdp=="BFA_gdp"
replace country= "Burundi" if country_code_gdp=="BDI_gdp"
replace country= "Cabo Verde" if country_code_gdp=="CPV_gdp"
replace country= "Cambodia" if country_code_gdp=="KHM_gdp"
replace country= "Cameroon" if country_code_gdp=="CMR_gdp"
replace country= "Canada" if country_code_gdp=="CAN_gdp"
replace country= "Central African Republic" if country_code_gdp=="CAF_gdp"
replace country= "Chad" if country_code_gdp=="TCD_gdp"
replace country= "Chile" if country_code_gdp=="CHL_gdp"
replace country= "Hong Kong, China" if country_code_gdp=="HKG_gdp"
replace country= "Macao,  China" if country_code_gdp=="MAC_gdp"
replace country= "China" if country_code_gdp=="CHN_gdp"
replace country= "Colombia" if country_code_gdp=="COL_gdp"
replace country= "Congo, Democratic Republic of the" if country_code_gdp=="COD_gdp"
replace country= "Congo" if country_code_gdp=="COG_gdp"
replace country= "Costa_Rica" if country_code_gdp=="CRI_gdp"
replace country= "Côte d'Ivoire " if country_code_gdp=="CIV_gdp"
replace country= "Croatia" if country_code_gdp=="HRV_gdp"
replace country= "Cuba" if country_code_gdp=="CUB_gdp"
replace country= "Cyprus" if country_code_gdp=="CYP_gdp"
replace country= "Czech_Republic" if country_code_gdp=="CZE_gdp"
replace country= "Denmark" if country_code_gdp=="DNK_gdp"
replace country= "Djibouti" if country_code_gdp=="DJI_gdp"
replace country= "Dominica" if country_code_gdp=="DMA_gdp"
replace country= "Dominican Republic" if country_code_gdp=="DOM_gdp"
replace country= "Ecuador" if country_code_gdp=="ECU_gdp"
replace country= "Egypt" if country_code_gdp=="EGY_gdp"
replace country= "El Salvador" if country_code_gdp=="SLV_gdp"
replace country= "Equatorial Guinea" if country_code_gdp=="GNQ_gdp"
replace country= "Estonia" if country_code_gdp=="EST_gdp"
replace country= "Eswatini" if country_code_gdp=="SWZ_gdp"
replace country= "Ethiopia" if country_code_gdp=="ETH_gdp"
replace country= "Fiji" if country_code_gdp=="FJI_gdp"
replace country= "Finland" if country_code_gdp=="FIN_gdp"
replace country= "France" if country_code_gdp=="FRA_gdp"
replace country= "Gabon" if country_code_gdp=="GAB_gdp"
replace country= "Gambia" if country=="GMB_gdp"
replace country= "Georgia" if country_code_gdp=="GEO_gdp"
replace country= "Germany" if country_code_gdp=="DEU_gdp"
replace country= "Ghana" if country_code_gdp=="GHA_gdp"
replace country= "Greece" if country_code_gdp=="GRC_gdp"
replace country= "Grenada" if country_code_gdp=="GRL_gdp"
replace country= "Guatemala" if country_code_gdp=="GTM_gdp"
replace country= "Guinea" if country_code_gdp=="GIN_gdp"
replace country= "Guinea-Bissau" if country_code_gdp=="GNB_gdp"
replace country= "Haiti" if country_code_gdp=="HTI_gdp"
replace country= "Honduras" if country_code_gdp=="HND_gdp"
replace country= "Hungary" if country_code_gdp=="HUN_gdp"
replace country= "Iceland" if country_code_gdp=="ISL_gdp"
replace country= "India" if country_code_gdp=="IND_gdp"
replace country= "Indonesia" if country_code_gdp=="IDN_gdp"
replace country= "Iran" if country_code_gdp=="IRN_gdp"
replace country= "Iraq" if country_code_gdp=="IRQ_gdp"
replace country= "Ireland" if country_code_gdp=="IRL_gdp"
replace country= "Israel" if country_code_gdp=="ISR_gdp"
replace country= "Italy" if country_code_gdp=="ITA_gdp"
replace country= "Jamaica" if country_code_gdp=="JAM_gdp"
replace country= "Japan" if country_code_gdp=="JPN_gdp"
replace country= "Jordan" if country_code_gdp=="JOR_gdp"
replace country= "Kazakhstan" if country_code_gdp=="KAZ_gdp"
replace country= "Kenya" if country_code_gdp=="KEN_gdp"
replace country= "Kiribati" if country_code_gdp=="KIR_gdp"
replace country= "Korea_Republic" if country_code_gdp=="KOR_gdp"
replace country= "Kosovo" if country_code_gdp=="KOS_gdp"
replace country= "Kuwait" if country_code_gdp=="KWT_gdp"
replace country= "Kyrgyzstan" if country_code_gdp=="KGZ_gdp"
replace country= "Lao People's Democratic Republic" if country_code_gdp=="LAO_gdp"
replace country= "Latvia" if country_code_gdp=="LVA_gdp"
replace country= "Lebanon" if country_code_gdp=="LBN_gdp"
replace country= "Liberia" if country_code_gdp=="LBR_gdp"
replace country= "Libya, State of" if country_code_gdp=="LBY_gdp"
replace country= "Lithuania" if country_code_gdp=="LTU_gdp"
replace country= "Luxembourg" if country_code_gdp=="LUX_gdp"
replace country= "Macedonia, North" if country_code_gdp=="MKD_gdp"
replace country= "Madagascar" if country_code_gdp=="MDG_gdp"
replace country= "Malawi" if country_code_gdp=="MWI_gdp"
replace country= "Malaysia" if country_code_gdp=="MYS_gdp"
replace country= "Maldives" if country_code_gdp=="MDV_gdp"
replace country= "Mali" if country_code_gdp=="MLI_gdp"
replace country= "Malta" if country_code_gdp=="MLT_gdp"
replace country= "Martinique" if country_code_gdp=="MTQ_gdp"
replace country= "Mauritania" if country_code_gdp=="MRT_gdp"
replace country= "Mauritius" if country_code_gdp=="MUS_gdp"
replace country= "Mexico" if country_code_gdp=="MEX_gdp"
replace country= "Moldova, Republic of" if country_code_gdp=="MDA_gdp"
replace country= "Mongolia" if country_code_gdp=="MNG_gdp"
replace country= "Montenegro" if country_code_gdp=="MNE_gdp"
replace country= "Montserrat" if country_code_gdp=="MSR_gdp"
replace country= "Morocco" if country_code_gdp=="MAR_gdp"
replace country= "Mozambique" if country_code_gdp=="MOZ_gdp"
replace country= "Myanmar" if country_code_gdp=="MMR_gdp"
replace country= "Namibia" if country_code_gdp=="NAM_gdp"
replace country= "Nepal" if country_code_gdp=="NPL_gdp"
replace country= "Netherlands" if country_code_gdp=="NLD_gdp"
replace country= "Netherlands Antilles" if country_code_gdp=="ANT_gdp"
replace country= "New Caledonia" if country_code_gdp=="NCL_gdp"
replace country= "New_Zealand" if country_code_gdp=="NZL_gdp"
replace country= "Nicaragua" if country_code_gdp=="NIC_gdp"
replace country= "Niger" if country_code_gdp=="NER_gdp"
replace country= "Nigeria" if country_code_gdp=="NGA_gdp"
replace country= "Norway" if country_code_gdp=="NOR_gdp"
replace country= "Oman" if country_code_gdp=="OMN_gdp"
replace country= "Pakistan" if country_code_gdp=="PAK_gdp"
replace country= "Panama" if country_code_gdp=="PAN_gdp"
replace country= "Paraguay" if country_code_gdp=="PRY_gdp"
replace country= "Peru" if country_code_gdp=="PER_gdp"
replace country= "Philippines" if country_code_gdp=="PHL_gdp"
replace country= "Poland" if country_code_gdp=="POL_gdp"
replace country= "Portugal" if country_code_gdp=="PRT_gdp"
replace country= "Qatar" if country_code_gdp=="QAT_gdp"
replace country= "Romania" if country_code_gdp=="ROU_gdp"
replace country= "Russia" if country_code_gdp=="RUS_gdp"
replace country= "Rwanda" if country_code_gdp=="RWA_gdp"
replace country= "Samoa" if country_code_gdp=="WSM_gdp"
replace country= "Saudi_Arabia" if country_code_gdp=="SAU_gdp"
replace country= "Senegal" if country_code_gdp=="SEN_gdp"
replace country= "Serbia" if country_code_gdp=="SRB_gdp"
replace country= "Singapore" if country_code_gdp=="SGP_gdp"
replace country= "Slovakia" if country_code_gdp=="SVK_gdp"
replace country= "Slovenia" if country_code_gdp=="SVN_gdp"
replace country= "South_Africa" if country_code_gdp=="ZAF_gdp"
replace country= "Spain" if country_code_gdp=="ESP_gdp"
replace country= "Sri Lanka" if country_code_gdp=="LKA_gdp"
replace country= "Sudan" if country_code_gdp=="SDN_gdp"
replace country= "Sweden" if country_code_gdp=="SWE_gdp"
replace country= "Switzerland" if country_code_gdp=="CHE_gdp"
replace country= "Syrian Arab Republic" if country_code_gdp=="SYR_gdp"
replace country= "Tajikistan" if country_code_gdp=="TJK_gdp"
replace country= "Taipei_Chinese" if country_code_gdp=="TWD_gdp"
replace country= "Tanzania, United Republic of" if country_code_gdp=="TZA_gdp"
replace country= "Thailand" if country_code_gdp=="THA_gdp"
replace country= "Timor-Leste" if country_code_gdp=="TLS_gdp"
replace country= "Togo" if country_code_gdp=="TGO_gdp"
replace country= "Tonga" if country_code_gdp=="TON_gdp"
replace country= "Trinidad and Tobago" if country_code_gdp=="TTO_gdp"
replace country= "Tunisia" if country_code_gdp=="TUN_gdp"
replace country= "Turkey" if country_code_gdp=="TUR_gdp"
replace country= "Turkmenistan" if country_code_gdp=="TKM_gdp"
replace country= "Uganda" if country_code_gdp=="UGA_gdp"
replace country= "Ukraine" if country_code_gdp=="UKR_gdp"
replace country= "United Arab Emirates" if country_code_gdp=="ARE_gdp"
replace country= "United_Kingdom" if country_code_gdp=="GBR_gdp"
replace country= "United_States" if country_code_gdp=="USA_gdp"
replace country= "Uruguay" if country_code_gdp=="URY_gdp"
replace country= "Uzbekistan" if country_code_gdp=="UZB_gdp"
replace country= "Venezuela, Bolivarian Republic of" if country_code_gdp=="VEN_gdp"
replace country= "Viet_Nam" if country_code_gdp=="VNM_gdp"
replace country= "Yemen" if country_code_gdp=="YEM_gdp"
replace country= "Zambia" if country_code_gdp=="ZMB_gdp"
replace country= "Zimbabwe" if country_code_gdp=="ZWE_gdp"
rename gdp gdp_growth
save gdp_long_format_ver2.dta,replace


clear all 
use cpi_long_format.dta
replace cpi_code="Afghanistan" if cpi_code=="AFG_cpi"
replace cpi_code= "Albania" if cpi_code=="ALB_cpi"
replace cpi_code= "Algeria" if cpi_code=="DZA_cpi"
replace cpi_code= "Angola" if cpi_code=="AGO_cpi"
replace cpi_code= "Antigua and Barbuda" if cpi_code=="ATG_cpi"
replace cpi_code= "Argentina" if cpi_code=="ARG_cpi"
replace cpi_code= "Armenia" if cpi_code=="ARM_cpi"
replace cpi_code= "Aruba" if cpi_code=="ABW_cpi"
replace cpi_code= "Australia" if cpi_code=="AUS_cpi"
replace cpi_code= "Austria" if cpi_code=="AUT_cpi"
replace cpi_code= "Azerbaijan" if cpi_code=="AZE_cpi"
replace cpi_code= "Bahamas" if cpi_code=="BHS_cpi"
replace cpi_code= "Bahrain" if cpi_code=="BHR_cpi"
replace cpi_code= "Bangladesh" if cpi_code=="BGD_cpi"
replace cpi_code= "Barbados" if cpi_code=="BRB_cpi"
replace cpi_code= "Belarus" if cpi_code=="BLR_cpi"
replace cpi_code= "Belgium" if cpi_code=="BEL_cpi"
replace cpi_code= "Benin" if cpi_code=="BEN_cpi"
replace cpi_code= "Bermuda" if cpi_code=="BMU_cpi"
replace cpi_code= "Bhutan" if cpi_code=="BTN_cpi"
replace cpi_code= "Bolivia, Plurinational State of" if cpi_code=="BOL_cpi"
replace cpi_code= "Bosnia and Herzegovina" if cpi_code=="BIH_cpi"
replace cpi_code= "Botswana" if cpi_code=="BWA_cpi"
replace cpi_code= "Brazil" if cpi_code=="BRA_cpi"
replace cpi_code= "British Virgin Islands" if cpi_code=="VGB_cpi"
replace cpi_code= "Brunei Darussalam" if cpi_code=="BRN_cpi"
replace cpi_code= "Bulgaria" if cpi_code=="BGR_cpi"
replace cpi_code= "Burkina Faso" if cpi_code=="BFA_cpi"
replace cpi_code= "Burundi" if cpi_code=="BDI_cpi"
replace cpi_code= "Cabo Verde" if cpi_code=="CPV_cpi"
replace cpi_code= "Cambodia" if cpi_code=="KHM_cpi"
replace cpi_code= "Cameroon" if cpi_code=="CMR_cpi"
replace cpi_code= "Canada" if cpi_code=="CAN_cpi"
replace cpi_code= "Central African Republic" if cpi_code=="CAF_cpi"
replace cpi_code= "Chad" if cpi_code=="TCD_cpi"
replace cpi_code= "Chile" if cpi_code=="CHL_cpi"
replace cpi_code= "Hong Kong, China" if cpi_code=="HKG_cpi"
replace cpi_code= "Macao,  China" if cpi_code=="MAC_cpi"
replace cpi_code= "China" if cpi_code=="CHN_cpi"
replace cpi_code= "Colombia" if cpi_code=="COL_cpi"
replace cpi_code= "Congo, Democratic Republic of the" if cpi_code=="COD_cpi"
replace cpi_code= "Congo" if cpi_code=="COG_cpi"
replace cpi_code= "Costa_Rica" if cpi_code=="CRI_cpi"
replace cpi_code= "Côte d'Ivoire " if cpi_code=="CIV_cpi"
replace cpi_code= "Croatia" if cpi_code=="HRV_cpi"
replace cpi_code= "Cuba" if cpi_code=="CUB_cpi"
replace cpi_code= "Cyprus" if cpi_code=="CYP_cpi"
replace cpi_code= "Czech_Republic" if cpi_code=="CZE_cpi"
replace cpi_code= "Denmark" if cpi_code=="DNK_cpi"
replace cpi_code= "Djibouti" if cpi_code=="DJI_cpi"
replace cpi_code= "Dominica" if cpi_code=="DMA_cpi"
replace cpi_code= "Dominican Republic" if cpi_code=="DOM_cpi"
replace cpi_code= "Ecuador" if cpi_code=="ECU_cpi"
replace cpi_code= "Egypt" if cpi_code=="EGY_cpi"
replace cpi_code= "El Salvador" if cpi_code=="SLV_cpi"
replace cpi_code= "Equatorial Guinea" if cpi_code=="GNQ_cpi"
replace cpi_code= "Estonia" if cpi_code=="EST_cpi"
replace cpi_code= "Eswatini" if cpi_code=="SWZ_cpi"
replace cpi_code= "Ethiopia" if cpi_code=="ETH_cpi"
replace cpi_code= "Fiji" if cpi_code=="FJI_cpi"
replace cpi_code= "Finland" if cpi_code=="FIN_cpi"
replace cpi_code= "France" if cpi_code=="FRA_cpi"
replace cpi_code= "Gabon" if cpi_code=="GAB_cpi"
replace cpi_code= "Gambia" if cpi_code=="GMB_cpi"
replace cpi_code= "Georgia" if cpi_code=="GEO_cpi"
replace cpi_code= "Germany" if cpi_code=="DEU_cpi"
replace cpi_code= "Ghana" if cpi_code=="GHA_cpi"
replace cpi_code= "Greece" if cpi_code=="GRC_cpi"
replace cpi_code= "Grenada" if cpi_code=="GRL_cpi"
replace cpi_code= "Guatemala" if cpi_code=="GTM_cpi"
replace cpi_code= "Guinea" if cpi_code=="GIN_cpi"
replace cpi_code= "Guinea-Bissau" if cpi_code=="GNB_cpi"
replace cpi_code= "Haiti" if cpi_code=="HTI_cpi"
replace cpi_code= "Honduras" if cpi_code=="HND_cpi"
replace cpi_code= "Hungary" if cpi_code=="HUN_cpi"
replace cpi_code= "Iceland" if cpi_code=="ISL_cpi"
replace cpi_code= "India" if cpi_code=="IND_cpi"
replace cpi_code= "Indonesia" if cpi_code=="IDN_cpi"
replace cpi_code= "Iran" if cpi_code=="IRN_cpi"
replace cpi_code= "Iraq" if cpi_code=="IRQ_cpi"
replace cpi_code= "Ireland" if cpi_code=="IRL_cpi"
replace cpi_code= "Israel" if cpi_code=="ISR_cpi"
replace cpi_code= "Italy" if cpi_code=="ITA_cpi"
replace cpi_code= "Jamaica" if cpi_code=="JAM_cpi"
replace cpi_code= "Japan" if cpi_code=="JPN_cpi"
replace cpi_code= "Jordan" if cpi_code=="JOR_cpi"
replace cpi_code= "Kazakhstan" if cpi_code=="KAZ_cpi"
replace cpi_code= "Kenya" if cpi_code=="KEN_cpi"
replace cpi_code= "Kiribati" if cpi_code=="KIR_cpi"
replace cpi_code= "Korea_Republic" if cpi_code=="KOR_cpi"
replace cpi_code= "Kosovo" if cpi_code=="KOS_cpi"
replace cpi_code= "Kuwait" if cpi_code=="KWT_cpi"
replace cpi_code= "Kyrgyzstan" if cpi_code=="KGZ_cpi"
replace cpi_code= "Lao People's Democratic Republic" if cpi_code=="LAO_cpi"
replace cpi_code= "Latvia" if cpi_code=="LVA_cpi"
replace cpi_code= "Lebanon" if cpi_code=="LBN_cpi"
replace cpi_code= "Liberia" if cpi_code=="LBR_cpi"
replace cpi_code= "Libya, State of" if cpi_code=="LBY_cpi"
replace cpi_code= "Lithuania" if cpi_code=="LTU_cpi"
replace cpi_code= "Luxembourg" if cpi_code=="LUX_cpi"
replace cpi_code= "Macedonia, North" if cpi_code=="MKD_cpi"
replace cpi_code= "Madagascar" if cpi_code=="MDG_cpi"
replace cpi_code= "Malawi" if cpi_code=="MWI_cpi"
replace cpi_code= "Malaysia" if cpi_code=="MYS_cpi"
replace cpi_code= "Maldives" if cpi_code=="MDV_cpi"
replace cpi_code= "Mali" if cpi_code=="MLI_cpi"
replace cpi_code= "Malta" if cpi_code=="MLT_cpi"
replace cpi_code= "Martinique" if cpi_code=="MTQ_cpi"
replace cpi_code= "Mauritania" if cpi_code=="MRT_cpi"
replace cpi_code= "Mauritius" if cpi_code=="MUS_cpi"
replace cpi_code= "Mexico" if cpi_code=="MEX_cpi"
replace cpi_code= "Moldova, Republic of" if cpi_code=="MDA_cpi"
replace cpi_code= "Mongolia" if cpi_code=="MNG_cpi"
replace cpi_code= "Montenegro" if cpi_code=="MNE_cpi"
replace cpi_code= "Montserrat" if cpi_code=="MSR_cpi"
replace cpi_code= "Morocco" if cpi_code=="MAR_cpi"
replace cpi_code= "Mozambique" if cpi_code=="MOZ_cpi"
replace cpi_code= "Myanmar" if cpi_code=="MMR_cpi"
replace cpi_code= "Namibia" if cpi_code=="NAM_cpi"
replace cpi_code= "Nepal" if cpi_code=="NPL_cpi"
replace cpi_code= "Netherlands" if cpi_code=="NLD_cpi"
replace cpi_code= "Netherlands Antilles" if cpi_code=="ANT_cpi"
replace cpi_code= "New Caledonia" if cpi_code=="NCL_cpi"
replace cpi_code= "New_Zealand" if cpi_code=="NZL_cpi"
replace cpi_code= "Nicaragua" if cpi_code=="NIC_cpi"
replace cpi_code= "Niger" if cpi_code=="NER_cpi"
replace cpi_code= "Nigeria" if cpi_code=="NGA_cpi"
replace cpi_code= "Norway" if cpi_code=="NOR_cpi"
replace cpi_code= "Oman" if cpi_code=="OMN_cpi"
replace cpi_code= "Pakistan" if cpi_code=="PAK_cpi"
replace cpi_code= "Panama" if cpi_code=="PAN_cpi"
replace cpi_code= "Paraguay" if cpi_code=="PRY_cpi"
replace cpi_code= "Peru" if cpi_code=="PER_cpi"
replace cpi_code= "Philippines" if cpi_code=="PHL_cpi"
replace cpi_code= "Poland" if cpi_code=="POL_cpi"
replace cpi_code= "Portugal" if cpi_code=="PRT_cpi"
replace cpi_code= "Qatar" if cpi_code=="QAT_cpi"
replace cpi_code= "Romania" if cpi_code=="ROU_cpi"
replace cpi_code= "Russia" if cpi_code=="RUS_cpi"
replace cpi_code= "Rwanda" if cpi_code=="RWA_cpi"
replace cpi_code= "Samoa" if cpi_code=="WSM_cpi"
replace cpi_code= "Saudi_Arabia" if cpi_code=="SAU_cpi"
replace cpi_code= "Senegal" if cpi_code=="SEN_cpi"
replace cpi_code= "Serbia" if cpi_code=="SRB_cpi"
replace cpi_code= "Singapore" if cpi_code=="SGP_cpi"
replace cpi_code= "Slovakia" if cpi_code=="SVK_cpi"
replace cpi_code= "Slovenia" if cpi_code=="SVN_cpi"
replace cpi_code= "South_Africa" if cpi_code=="ZAF_cpi"
replace cpi_code= "Spain" if cpi_code=="ESP_cpi"
replace cpi_code= "Sri Lanka" if cpi_code=="LKA_cpi"
replace cpi_code= "Sudan" if cpi_code=="SDN_cpi"
replace cpi_code= "Sweden" if cpi_code=="SWE_cpi"
replace cpi_code= "Switzerland" if cpi_code=="CHE_cpi"
replace cpi_code= "Syrian Arab Republic" if cpi_code=="SYR_cpi"
replace cpi_code= "Tajikistan" if cpi_code=="TJK_cpi"
replace cpi_code= "Taipei_Chinese" if cpi_code=="TWD_cpi"
replace cpi_code= "Tanzania, United Republic of" if cpi_code=="TZA_cpi"
replace cpi_code= "Thailand" if cpi_code=="THA_cpi"
replace cpi_code= "Timor-Leste" if cpi_code=="TLS_cpi"
replace cpi_code= "Togo" if cpi_code=="TGO_cpi"
replace cpi_code= "Tonga" if cpi_code=="TON_cpi"
replace cpi_code= "Trinidad and Tobago" if cpi_code=="TTO_cpi"
replace cpi_code= "Tunisia" if cpi_code=="TUN_cpi"
replace cpi_code= "Turkey" if cpi_code=="TUR_cpi"
replace cpi_code= "Turkmenistan" if cpi_code=="TKM_cpi"
replace cpi_code= "Uganda" if cpi_code=="UGA_cpi"
replace cpi_code= "Ukraine" if cpi_code=="UKR_cpi"
replace cpi_code= "United Arab Emirates" if cpi_code=="ARE_cpi"
replace cpi_code= "United_Kingdom" if cpi_code=="GBR_cpi"
replace cpi_code= "United_States" if cpi_code=="USA_cpi"
replace cpi_code= "Uruguay" if cpi_code=="URY_cpi"
replace cpi_code= "Uzbekistan" if cpi_code=="UZB_cpi"
replace cpi_code= "Venezuela, Bolivarian Republic of" if cpi_code=="VEN_cpi"
replace cpi_code= "Viet_Nam" if cpi_code=="VNM_cpi"
replace cpi_code= "Yemen" if cpi_code=="YEM_cpi"
replace cpi_code= "Zambia" if cpi_code=="ZMB_cpi"
replace cpi_code= "Zimbabwe" if cpi_code=="ZWE_cpi"
save cpi_long_format_ver2.dta, replace
***********************************************************************************

//Second output data
cd "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\20230727_results_for_publication\output_files"

clear all
import excel "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\raw_data\data_code_files\output_all.xlsx", sheet("Sheet1") firstrow
rename country source
drop terms_of_trade trade private_credits govt_spendings pop_growth population education gdp_per_captia gdp region
save "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\20230727_results_for_publication\output_all_countries.dta", replace

//Employment regulation rigidity index

cd "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\20230727_results_for_publication"
clear all
import excel "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\raw_data\sample_countries_employment_law_index.xlsx", sheet("Sheet1") firstrow
egen mean_rigidity= mean(employmentlawindex)
egen std_rigidity=sd(employmentlawindex)
gen rigidity_minus_mean=employmentlawindex-mean_rigidity
gen standarized_rigidity_index=rigidity_minus_mean/std_rigidity
drop rigidity_minus_mean employmentlawindex mean_rigidity std_rigidity

save emp_law_index1.dta, replace
**********************************************************************************************

clear all
import excel "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\raw_data\sample_countries_employment_law_index.xlsx", sheet("Sheet1") firstrow
drop if source=="Canada"

egen mean_rigidity= mean(employmentlawindex)
egen std_rigidity=sd(employmentlawindex)
gen rigidity_minus_mean=employmentlawindex-mean_rigidity
gen standarized_rigidity_index=rigidity_minus_mean/std_rigidity
drop rigidity_minus_mean employmentlawindex mean_rigidity std_rigidity

save emp_law_index2.dta, replace
**********************************************************************************************

//LAMRIG

clear all
import excel "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\raw_data\sample_countries_LAMRIG.xls", sheet("Sheet1") firstrow
rename name source

collapse (mean) lamrig=lamrig, by(source)
egen mean_rigidity= mean(lamrig)
egen std_rigidity=sd(lamrig)
gen rigidity_minus_mean=lamrig-mean_rigidity
gen standarized_rigidity_index=rigidity_minus_mean/std_rigidity
drop rigidity_minus_mean lamrig mean_rigidity std_rigidity

save LAMRIG_index1.dta, replace
***********************************************************************************************

clear all
import excel "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\raw_data\sample_countries_LAMRIG.xls", sheet("Sheet1") firstrow
rename name source
collapse (mean) lamrig=lamrig, by(source)
drop if source=="Bahrain" | source=="Canada" | source=="Luxembourg"
egen mean_rigidity= mean(lamrig)
egen std_rigidity=sd(lamrig)
gen rigidity_minus_mean=lamrig-mean_rigidity
gen standarized_rigidity_index=rigidity_minus_mean/std_rigidity
drop rigidity_minus_mean lamrig mean_rigidity std_rigidity
save LAMRIG_index2.dta, replace
***********************************************************************************************

clear all
import excel "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\raw_data\sample_countries_aggregate_LMR.xlsx", sheet("Sheet1") firstrow
egen mean_rigidity= mean(aggregaterigidityindex)
egen std_rigidity=sd(aggregaterigidityindex)
gen rigidity_minus_mean=aggregaterigidityindex-mean_rigidity
gen standarized_rigidity_index=rigidity_minus_mean/std_rigidity
drop rigidity_minus_mean aggregaterigidityindex mean_rigidity std_rigidity
save agg_rigidity_index1.dta, replace
*******************************************************************************************

clear all
import excel "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\raw_data\sample_countries_aggregate_LMR.xlsx", sheet("Sheet1") firstrow
drop if source=="Bahrain" | source=="Canada" | source=="Luxembourg"
egen mean_rigidity= mean(aggregaterigidityindex)
egen std_rigidity=sd(aggregaterigidityindex)
gen rigidity_minus_mean=aggregaterigidityindex-mean_rigidity
gen standarized_rigidity_index=rigidity_minus_mean/std_rigidity
drop rigidity_minus_mean aggregaterigidityindex mean_rigidity std_rigidity
save agg_rigidity_index2.dta, replace

*******************************************************************************************

clear all
cd "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\20230727_results_for_publication\output_files"
clear all
set more off

//expor-weighted real exchange rate

foreach y in Australia Austria Belgium Bahrain Belarus Brazil Bulgaria Chile China Colombia Costa_Rica Ecuador Egypt India Indonesia Iran Jordan Canada Czech_Republic Denmark Estonia Finland France Germany Greece Hungary Iceland Ireland Israel Italy Japan Latvia Lithuania Luxembourg Kazakhstan Korea_Republic Kuwait Kyrgyzstan Malaysia Mexico Netherlands New_Zealand Norway Poland Portugal Slovakia Slovenia Spain Sweden Switzerland Qatar Romania Russia Saudi_Arabia South_Africa Taipei_Chinese Thailand Turkey Ukraine United_Kingdom United_States Uruguay Viet_Nam{
foreach x in 22 24 27 38 40 42 44 48 49 53 61 72 83 84 85 87 94{ 
clear all
import excel "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\raw_data\all_excel_files\\`y'_export_sic_`x'.xlsx", sheet("Sheet1") firstrow

replace Importers="Costa_Rica" if Importers=="Costa Rica"
replace Importers="Iran" if Importers=="Iran, Islamic Republic of"
replace Importers="Egypt" if Importers=="Egypt, Arab Rep."
replace Importers="Korea_Republic" if Importers=="Korea, Republic of"
replace Importers="Russia" if Importers=="Russian Federation"
replace Importers="Saudi_Arabia" if Importers=="Saudi Arabia"
replace Importers="South_Africa" if Importers=="South Africa"
replace Importers="Taipei_Chinese" if Importers=="Taipei, Chinese"
replace Importers="Viet_Nam" if Importers=="Viet Nam"
replace Importers="United_States" if Importers=="United States of America"
replace Importers="United_Kingdom" if Importers=="United Kingdom"
replace Importers="Czech_Republic" if Importers=="Czech Republic"
replace Importers="New_Zealand" if Importers=="New Zealand"
replace Importers="Turkey" if Importers=="Türkiye"
drop if Importers=="Netherlands Antilles"
drop if Importers=="Ship stores and bunkers"
drop if Importers=="Area Nes"
drop if Importers=="New Caledonia"
drop if Importers=="Montserrat"
drop if Importers=="British Virgin Islands"

save temp_00.dta, replace

keep  Importers sic Exportedvaluein2001
rename Exportedvaluein2001 volume
gen export=1
gen year=2001
save temp1.dta, replace


clear all
use temp_00.dta
keep Importers sic Exportedvaluein2002
rename Exportedvaluein2002 volume
gen export=1
gen year=2002
save temp2.dta, replace

clear all
use temp_00.dta

keep Importers sic Exportedvaluein2003
rename Exportedvaluein2003 volume
gen export=1
gen year=2003
save temp3.dta, replace


clear all
use temp_00.dta

keep Importers sic Exportedvaluein2004
rename Exportedvaluein2004 volume
gen export=1
gen year=2004
save temp4.dta, replace


clear all
use temp1.dta

append  using temp2.dta temp3.dta temp4.dta
rename Importer target
gen source="`y'"

egen mean_volume=mean(volume), by (target)
drop volume
keep if year==2001

gsort -mean_volume


keep if _n<=5


egen total_volume=total(mean_volume)
gen weight=mean_volume/total_volume
gen ranking=_n
gsort -weight
drop year
rename target country
merge 1:1 country using currency_code.dta
keep if _merge==3
drop _merge
merge 1:1 country using cpi_code.dta
keep if _merge==3
drop _merge

merge 1:1 country using country_code_gdp.dta
keep if _merge==3
drop _merge

merge 1:m country using gdp_long_format_ver2.dta
keep if _merge==3
drop _merge

save temp0.dta, replace 


	
clear all
use exchaneg_long_format_ver2.dta
keep if currency_code=="`y'"
save `y'_exchrate.dta, replace 


clear all 
use cpi_long_format_ver2.dta
keep if cpi_code=="`y'"
save `y'_cpi.dta, replace 


clear all 
use temp0.dta
keep if ranking==1
merge 1:m currency_code year using exchaneg_long_format_ver2.dta
keep if _merge==3
drop _merge
rename exchange_rate target_one_exch
merge 1:1 year month using `y'_exchrate.dta
drop _merge
replace target_one_exch=1/target_one_exch
gen source_exch=1/exchange_rate
merge 1:1 cpi_code year month using cpi_long_format_ver2.dta
keep if _merge==3
drop _merge
rename cpi target_one_cpi
merge 1:1 year month using `y'_cpi.dta
drop _merge
rename cpi source_cpi
gen exchange_source=source_exch*source_cpi
gen exchange_target=target_one_exch*target_one_cpi
gen real_exchchangrate=exchange_target/exchange_source
gen weight_times_ex=real_exchchangrate*weight
gen weight_times_gdp=gdp_growth*weight
keep country sic export source weight currency_code cpi_code weight_times_gdp year month real_exchchangrate weight_times_ex
save temp6.dta, replace


clear all 
use temp0.dta
keep if ranking==2
merge 1:m currency_code year using exchaneg_long_format_ver2.dta
keep if _merge==3
drop _merge
rename exchange_rate target_two_exch
merge 1:1 year month using `y'_exchrate.dta
drop _merge
replace target_two_exch=1/target_two_exch
gen source_exch=1/exchange_rate
merge 1:1 cpi_code year month using cpi_long_format_ver2.dta
keep if _merge==3
drop _merge 
rename cpi target_two_cpi
merge 1:1 year month using `y'_cpi.dta
drop _merge 
rename cpi source_cpi
gen exchange_source=source_exch*source_cpi
gen exchange_target=target_two_exch*target_two_cpi
gen real_exchchangrate=exchange_target/exchange_source
gen weight_times_ex=real_exchchangrate*weight
gen weight_times_gdp=gdp_growth*weight
keep country sic export source weight currency_code cpi_code weight_times_gdp year month real_exchchangrate weight_times_ex
save temp7.dta, replace 



clear all 
use temp0.dta
keep if ranking==3
merge 1:m currency_code year using exchaneg_long_format_ver2.dta
keep if _merge==3
drop _merge
rename exchange_rate target_three_exch
merge 1:1 year month using `y'_exchrate.dta
drop _merge 
replace target_three_exch=1/target_three_exch
gen source_exch=1/exchange_rate
drop exchange_rate
merge 1:1 cpi_code year month using cpi_long_format_ver2.dta
keep if _merge==3
drop _merge 
rename cpi target_three_cpi
merge 1:1 year month using `y'_cpi.dta
drop _merge 
rename cpi source_cpi
gen exchange_source=source_exch*source_cpi
gen exchange_target=target_three_exch*target_three_cpi
gen real_exchchangrate=exchange_target/exchange_source
gen weight_times_ex=real_exchchangrate*weight
gen weight_times_gdp=gdp_growth*weight
keep country sic export source weight currency_code cpi_code weight_times_gdp year month real_exchchangrate weight_times_ex
save temp8.dta, replace 



clear all 
use temp0.dta
keep if ranking==4
merge 1:m currency_code year using exchaneg_long_format_ver2.dta
keep if _merge==3
drop _merge
rename exchange_rate target_four_exch
merge 1:1 year month using `y'_exchrate.dta
drop _merge 
replace target_four_exch=1/target_four_exch
gen source_exch=1/exchange_rate
merge 1:1 cpi_code year month using cpi_long_format_ver2.dta
keep if _merge==3
drop _merge 
rename cpi target_four_cpi
merge 1:1 year month using `y'_cpi.dta
drop _merge 
rename cpi source_cpi
gen exchange_source=source_exch*source_cpi
gen exchange_target=target_four_exch*target_four_cpi
gen real_exchchangrate=exchange_target/exchange_source
gen weight_times_ex=real_exchchangrate*weight
gen weight_times_gdp=gdp_growth*weight
keep country sic export source weight currency_code cpi_code weight_times_gdp year month real_exchchangrate weight_times_ex
save temp9.dta, replace 



clear all 
use temp0.dta
keep if ranking==5
merge 1:m currency_code year using exchaneg_long_format_ver2.dta
keep if _merge==3
drop _merge
rename exchange_rate target_five_exch
merge 1:1 year month using `y'_exchrate.dta
drop _merge 
replace target_five_exch=1/target_five_exch
gen source_exch=1/exchange_rate
merge 1:1 cpi_code year month using cpi_long_format_ver2.dta
keep if _merge==3
drop _merge 
rename cpi target_five_cpi
merge 1:1 year month using `y'_cpi.dta
drop _merge 
rename cpi source_cpi
gen exchange_source=source_exch*source_cpi
gen exchange_target=target_five_exch*target_five_cpi
gen real_exchchangrate=exchange_target/exchange_source
gen weight_times_ex=real_exchchangrate*weight
drop target_five_exch target_five_cpi
gen weight_times_gdp=gdp_growth*weight
keep country sic export source weight currency_code cpi_code weight_times_gdp year month real_exchchangrate weight_times_ex
save temp10.dta, replace 


clear all
use temp6.dta
merge 1:1 year month currency_code using temp7.dta
drop _merge
merge 1:1 year month currency_code using temp8.dta
drop _merge
merge 1:1 year month currency_code using temp9.dta
drop _merge
merge 1:1 year month currency_code using temp10.dta
drop _merge
save temp_raw_temp1.dta, replace


collapse (mean) weighted_exchange_rate=weight_times_ex (mean) gdp_growth=weight_times_gdp, by (year month )
gen one=1
save exchange_rate_weighted_data.dta, replace



clear all
use temp_raw_temp1.dta
keep sic export source 

gen one=1
keep if _n==1
merge 1:m one using exchange_rate_weighted_data.dta
drop _merge
save C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\20230727_results_for_publication\export_weighted_real_exchrate\real_exchange_`y'_`x'.dta, replace 
sleep 5000
}
}

********************************************************************************
 
//Appending the weighted time real exchange rate data

clear all 
set more off 
cd "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\20230727_results_for_publication\export_weighted_real_exchrate"

clear all
set more off

//appending all files of export-weighted real exchange rate

local flist : dir . files "*.dta"
dis `"`flist'"'

gen export_sources = .
local i 0
foreach f in `flist' {
    append using "`f'"
    replace export_sources = `++i' if mi(export_sources)
    label def export_sources `i' "`f'", add
}

* attach the value labels to the source variable

label value export_sources export_sources
tab export_sources
rename weighted_exchange_rate export_weighted_exchange_rate

save C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\20230727_results_for_publication\export_weighted_exchange_rate.dta, replace 
*/
********************************************************************************

cd "C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\20230727_results_for_publication"

clear all
use export_weighted_exchange_rate.dta, clear
encode source, gen(country)
**Setting Time variable
//making century month code
sort source sic year month
gen cmc=(year-1960)*12+month
sort country sic 
egen panel_var=group(country sic)

set obs 179928
xtset panel_var cmc
gen lnEWR_exchange_rate=ln(export_weighted_exchange_rate)
bysort panel_var: gen diff_lnewrer=lnEWR_exchange_rate-lnEWR_exchange_rate[_n-1]
gen dif_lnewrer_lag1=l1.diff_lnewrer
gen dif_lnewrer_lag2=l2.diff_lnewrer
gen dif_lnewrer_lag3=l3.diff_lnewrer

//loop command
levelsof country, local(sources)
levelsof sic, local(groups)
foreach source of local sources{
	foreach group of local groups{
	set more off
		capture{
qui reghdfe diff_lnewrer dif_lnewrer_lag1 dif_lnewrer_lag2 dif_lnewrer_lag3 if country==`source' & sic==`group', absorb(source sic year) residuals (resid_ewrer_`source'_`group')
collapse (sd) (resid_ewrer_1_22-resid_ewrer_63_94) (mean) level_EWRER= export_weighted_exchange_rate (mean) trade_partner_gdp= gdp_growth (mean) , by(source sic year)	
		}
	}
}


gen vol_resid_ewrer=.
set more off
foreach var of varlist resid_ewrer_1_22-resid_ewrer_63_94{
replace vol_resid_ewrer= `var' if vol_resid_ewrer==.

}

//keep sic year source level_EWRER vol_resid_ewrer trade_partner_gdp

save C:\Users\shafi\Desktop\Dropbox\research_projects\data\Data_Cleaning_ERV\20230727_results_for_publication\vol_resid_lnewrer.dta, replace 

**************************************************************************************
	