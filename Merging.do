*********EXTRACTING THE RELEVANT LEVELS TO STATA AND GIVING A COMMON ID*********

clear all
set more off
log close _all
cd "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Log and do files"
log using "Merging Data.smcl"
use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 01(Block 1 & item 1403, 1408 of Block 14).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
br id
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 02(Block 2).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
br id
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 03 (Block 2.1, 2.2 & 2.3).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
br id
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 04 (Block 3 - section 3.1 to 3.13).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
br id
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 05 (Block 4).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
br id
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 06 (Block 5 - section 5.1 to 5.13).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
br id
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 07 (Block 6).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
br id
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 08 (Block 7).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
br id
save, replace
clear
use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 09 (Block 8).dta"
egen id = concat (fsu b1q3 b1q4 b1q5)
br id
save, replace
clear

*********************** MERGING THE RELEVANT LEVELS ***************************

use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 01(Block 1 & item 1403, 1408 of Block 14).dta"
merge 1:1 id using "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 02(Block 2).dta"
drop _merge
merge 1:1 id using "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 03 (Block 2.1, 2.2 & 2.3).dta"
drop _merge
merge 1:m id using "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 04 (Block 3 - section 3.1 to 3.13).dta"
drop _merge
merge m:m id using "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 05 (Block 4).dta"
drop _merge
merge m:m id using "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 06 (Block 5 - section 5.1 to 5.13).dta"
drop _merge
merge m:m id using "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 07 (Block 6).dta"
drop _merge
merge m:m id using "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 08 (Block 7).dta"
drop _merge
merge m:m id using "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\LEVEL - 09 (Block 8).dta"
drop _merge
save "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\Merged Data.dta", replace
use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\state_codes.dta"
describe
use "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\Merged Data.dta"
gen statecode = real(substr(nss_region, 1, 2))
save, replace
merge m:1 statecode using "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\state_codes.dta"
drop _merge
save "C:\Users\soumy\Documents\STATA Projects\Female Entrepreneurship Patterns STATA Analysis\Raw Data\Merged Data.dta", replace
log close 