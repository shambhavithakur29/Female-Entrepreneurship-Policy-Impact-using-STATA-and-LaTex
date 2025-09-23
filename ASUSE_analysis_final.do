* -----EXTRACTING THE RELEVANT LEVELS TO STATA AND GIVING A COMMON ID----- 

cd "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Log File and Do File"
log using ASUSE_21_22_analysis.log, replace text
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 01(Block 1 & item 1403, 1408 of Block 14).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
br id
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 02(Block 2).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
br id
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 03 (Block 2.1, 2.2 & 2.3).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
br id
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 04 (Block 3 - section 3.1 to 3.13).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
br id
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 05 (Block 4).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 06 (Block 5 - section 5.1 to 5.13).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 07 (Block 6).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 08 (Block 7).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 09 (Block 8).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 10 (Block 9).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 11 (Block 10).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 12 (Block 10.1).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
br id
save, replace
clear

* -----MERGING THE DATA-----

use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 01(Block 1 & item 1403, 1408 of Block 14).dta"

merge 1:1 id using "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 02(Block 2).dta"
drop _merge

merge 1:1 id using "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 03 (Block 2.1, 2.2 & 2.3).dta"
drop _merge

merge 1:1 id using "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 12 (Block 10.1).dta"
drop _merge

save "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\merged_base.dta", replace

use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\merged_base.dta"
merge 1:m id using "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 04 (Block 3 - section 3.1 to 3.dta"
drop _merge
merge m:m id using "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 05 (Block 4).dta"
drop _merge
merge m:m id using "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 06 (Block 5 - section 5.1 to 5.13).dta"
drop _merge
merge m:m id using "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 07 (Block 6).dta"
br
drop _merge
merge m:m id using "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 08 (Block 7).dta"
drop _merge
merge m:m id using "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 09 (Block 8).dta"
drop _merge
merge m:m id using "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 10 (Block 9).dta"
drop _merge
merge m:m id using "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\LEVEL - 11 (Block 10).dta"
drop _merge
save "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\merged_data.dta", replace
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\merged_data.dta"
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\merged_base.dta"
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\merged_data.dta"
br
br
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\state_codes.dta"
br
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\merged_data.dta"
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\state_codes.dta"
br
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\merged_data.dta"
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\merged_data.dta"
gen statecode = real(substr(nss_region, 1, 2))
tab statecode
describe statecode
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\state_codes.dta"
describe
rename StateCode statecode
describe
save, replace
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\merged_data.dta"
gen statecode = real(substr(nss_region, 1, 2))
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\state_codes.dta"
destring statecode, replace
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\merged_data.dta"
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\merged_data.dta"
gen statecode = real(substr(nss_region, 1, 2))
save, replace
merge m:1 statecode using "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\state_codes.dta"
save, replace

* ----- SOLVING QUESTION 1 -----

tab b2204
 label define b2204 1 male 2 female 3 transgender 4 same_hh 5 not_all_same_hh 6 SHG 7 trust_etc 8 co_op 9 others
destring b2204, replace
label values b2204 b2204
tab b2204
tab statecode
tab statecode StateName
gen weight = mlt/100
save, replace
tab b2204 [iw=weight]
tab statecode b2204
br
tab b1q10
label define b1q10 1 owner 2 manager 9 others
destring b1q10, replace
label values b1q10 b1q10
tab b1q10 [iw=weight]
tab b1q10 b2204
tab b1q10 b2204 [iw=weight]
tab statecode b1q10 b2204
sort statecode
by statecode: tab b1q10 b2204 [iw=weight], nof col
tab statecode if b2204==2 [iw=weight]
sort StateName
tab StateName b1q10 if b2204==2 [iw=weight], col
tab StateName b2204 [iw=weight], col
tab StateName b2204 if b2204==2 [iw=weight], col
gen female = (b2204==2)
collapse (mean) prop_female=female [pweight=weight], by(StateName)
gsort -prop_female
list StateName prop_female in 1/5
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\merged_data.dta"
gen female = (b2204==2)
collapse (mean) prop_female=female [pweight=weight], by(statecode StateName)
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\merged_data.dta"
gen female = (b2204==2)
collapse (mean) prop_female=female [iw=weight], by(statecode StateName)
graph bar prop_female, over(statecode, sort(1) descending) title("Female-owned enterprises by state (share)")
gsort -prop_female
list StateName prop_female in 1/5
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\merged_data.dta"
tab b8q9
tab b8q4
gen female_owner = (b2204==2)
collapse (mean) prop_female=female_owner [iw=weight], by(b8q9)
keep if b8q9<=10
twoway line prop_female b8q9, title("Female-owned enterprises by enterprise size") xtitle("Enterprise size (Total workers)") ytitle("Proportion female-owned")
clear
use "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Raw Data\merged_data.dta"
gen female_owner = (b2204==2)
tab b8q9 female_owner, chi2

* ----- SOLVING QUESTION 2 -----

tab b2pt2265
gen profit = (b5q4 + b6q3) - (b3q4 + b4q3)
gen profit_monthly = .
destring b2pt2265, replace
replace profit_monthly = profit * (31/30) if b2pt2265 == 1
replace profit_monthly = profit if b2pt2265 == 2
replace profit_monthly = profit / 12 if b2pt2265 == 3
destring b2pt2266, replace
replace profit_monthly = profit * (31 / (31 - b2pt2266)) if b2pt2265 == 4
tab b2204
gen gender = .   
replace gender = 1 if b2204 == 1   
replace gender = 2 if b2204 == 2   
log using "C:\Users\soumy\Documents\STATA Projects\Ashoka University Project\Worksheet 2.smcl"
label define genderlbl 1 Male 2 Female
label values gender genderlbl
tab gender
ttest profit, by(gender)
tab b2207
tab b2207 [iw=weight]
label define b2207 1 ST 2 SC 3 OBC 4 Others 9 Not_Known
destring b2207, replace
label values b2207 b2207
tab b2207 [iw=weight]
table b2207, c(mean profit sd profit n profit)

* ----- SOLVING QUESTION 3 -----

tab b2215
keep if b2215 > 2000
gen policy = 0
replace policy = 1 if (StateName=="Assam" | StateName=="Bihar" | StateName=="Delhi" | StateName=="Karnataka" | StateName=="Rajasthan" | StateName=="Punjab" | StateName=="Manipur") & b2215 >= 2015
gen female = 0
replace female = 1 if gender == 1
encode district, gen(district_code)
reg female policy i.district_code i.b2215, vce(cluster district_code)