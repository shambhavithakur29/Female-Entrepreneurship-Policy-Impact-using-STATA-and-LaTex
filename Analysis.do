clear all
set more off
log close _all
cd "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Log and do files"
log using "Analysis.smcl", replace

* Finding the proportion of female owned enterprises by state

use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\Merged Data.dta"

gen weight = mlt/100
tab Type_ownership
label define Type_ownership 1 Male 2 Female 3 Transgender 4 Same_hh 5 not_all_same_hh 6 SHG 7 Trust_etc 8 Co_op 9 Others
destring Type_ownership, replace
label values Type_ownership Type_ownership
tab Type_ownership [iw = weight]

gen female_owned = (Type_ownership==2)
collapse (mean) female_owned [iw = weight], by (StateName statecode)
list statecode StateName female_owned 



* Top 5 states in terms of female owned enterprises

gsort -female_owned 
list statecode StateName female_owned  
ssc install estout, replace
list statecode StateName female_owned in 1/5

graph hbar female_owned, over(StateName, sort(1) descending label(labsize(tiny))) title("Proportion of Female-owned enterprises by state") ytitle("Average proportion of female-owned enterprises")

clear



* Plotting the average proportion of female owned enterprises by enterprise size (size ranging from 1 to upto 10 workers)
* Here, Total workers is taken as a measure for the enterprise size

use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\Merged Data.dta"
describe b8q9
tab b8q9
rename (b8q9) (Avg_Total_Workers)
gen female_owned = (Type_ownership==2)
collapse (mean) female_owned [iw=weight], by(Avg_Total_Workers)
keep if Avg_Total_Workers<=10
list female_owned Avg_Total_Workers

twoway line female_owned Avg_Total_Workers, title("Female-owned enterprises by enterprise size") xtitle("Enterprise size (Total workers)") ytitle("Average Proportion of female-owned enterprises")

clear



* To check if the proportion of female-owned enterprises varies significantly by Enterprise size

use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\Merged Data.dta"
rename (b8q9) (Avg_Total_Workers)
gen female_owned = (Type_ownership==2)
collapse (mean) female_owned [iw=weight], by(Avg_Total_Workers)

histogram Avg_Total_Workers, normal
summarize Avg_Total_Workers, detail
histogram female_owned, normal
summarize female_owned, detail
gen lfemale_owned = log(female_owned + 0.001)
histogram lfemale_owned, normal
gen lAvg_Total_Workers = log(Avg_Total_Workers + 0.001)
histogram lAvg_Total_Workers, normal

eststo reg1: regress lfemale_owned lAvg_Total_Workers, vce(robust)
esttab reg1 using "reg1.tex"

clear



* Constructing the monthly (31 day) average profit at the enterprise level (across all activities undertaken by the enterprise)

use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\Merged Data.dta"
tab b2pt2265 [iw = weight]
rename (b2pt2265)(Type_ref_per)
label define Type_ref_per 1 Last_30_days 2 Last_calender_month 3 Last_acc_year 4 Last_30_days_lockdown 
destring Type_ref_per, replace
label values Type_ref_per Type_ref_per
tab Type_ref_per [iw = weight]

gen Total_receipts = (b5q4 + b6q3)
gen Total_expenses = (b3q4 + b4q3)
gen profit = Total_receipts - Total_expenses
gen profit_monthly = .
destring Type_ref_per, replace
replace profit_monthly = profit * (31/30) if Type_ref_per == 1 
replace profit_monthly = profit if Type_ref_per == 2
replace profit_monthly = profit / 12 if Type_ref_per == 3
destring b2pt2266, replace
replace profit_monthly = profit * (31 / (31 - b2pt2266)) if Type_ref_per == 4

collapse (sum) profit_monthly, by(id)

clear



* To check if the average monthly profit is statistically different for male and female owned enterprises

use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\Merged Data.dta"
tab b2pt2265 [iw = weight]
rename (b2pt2265)(Type_ref_per)
label define Type_ref_per 1 Last_30_days 2 Last_calender_month 3 Last_acc_year 4 Last_30_days_lockdown 
destring Type_ref_per, replace
label values Type_ref_per Type_ref_per
tab Type_ref_per [iw = weight]

gen Total_receipts = (b5q4 + b6q3)
gen Total_expenses = (b3q4 + b4q3)
gen profit = Total_receipts - Total_expenses
gen profit_monthly = .
destring Type_ref_per, replace
replace profit_monthly = profit * (31/30) if Type_ref_per == 1 
replace profit_monthly = profit if Type_ref_per == 2
replace profit_monthly = profit / 12 if Type_ref_per == 3
destring b2pt2266, replace
replace profit_monthly = profit * (31 / (31 - b2pt2266)) if Type_ref_per == 4

eststo ttest: ttest profit_monthly if inlist(Type_ownership, 1, 2), by(Type_ownership)
esttab ttest using "ttest.tex"



* To compute average monthly profit by caste in tabular form

tab b2207
rename (b2207)(social_grp)
label define social_grp 1 ST 2 SC 3 OBC 4 Others 9 Not_Known
destring social_grp, replace
label values social_grp social_grp
tab social_grp [iw=weight]

eststo table: table social_grp [iw=weight], c(mean profit_monthly sd profit_monthly n profit_monthly)
esttab table using "table1.tex"

clear



* A policy to provide small loans for women at subsidized interest rates was introduced in 2015 by the state governments of Assam, Bihar, Delhi, Karnataka, Rajasthan, Punjab, and Manipur. Our data includes the initial year of operation under the current owner. Keeping only years after 2000, estimate the impact of this policy on the probability that a new enterprise is female-owned, controlling for unobserved heterogeneity at the district level and across years. Write and discuss the estimation equation and comment on whether the policy has made a difference in the entry of female-owned unincorporated enterprises. 

use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\Merged Data.dta"
tab b2215
rename (b2215)(Year_of_initial_op)
keep if Year_of_initial_op >= 2000
tab Year_of_initial_op

gen policy = 0 
replace policy = 1 if Year_of_initial_op >= 2015 & inlist(StateName, "Assam","Bihar","Delhi","Karnataka","Rajasthan","Punjab","Manipur")
gen female = 0
replace female = 1 if Type_ownership == 2
encode district, gen(district_code)

eststo logit0: reg female policy i.Year_of_initial_op i.district_code, vce(robust)
eststo logit1: logit female policy i.district_code
esttab logit1 using "logit1.tex"

margins, dydx(policy)

clear










