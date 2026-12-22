*keep
keep V001 V101 V025 B19 B4 V151 V106 V120 V121 V136 V113 M15 V190 V511 V027 B11 V701 V201 V704A STRU_CODE V005 V414G V414H V414I V414J V414K V414L V414M V414N V414O V414P



* Identify anyone who was missing ANY data
egen miss_row = rowmiss( V414G V414H V414I V414J V414K V414M V414N V414O V414P V190 V106 V013 )
gen group = (miss_row > 0)
* Compare them by Region

mdesc dv wealth_quantile V101 V025 V106

alpha V414G V414H V414I V414J V414K V414L V414M V414N V414O V414P


*Dv generation
gen dv=.
replace dv=0 if V414G==1
replace dv=0 if V414H==1
replace dv=0 if V414I==1
replace dv =0 if V414J==1
replace dv =0 if V414K==1
replace dv =0 if V414L==1
replace dv =0 if V414M==1
replace dv =0 if V414N==1
replace dv =0 if V414O==1
replace dv =0 if V414P==1
replace dv = 1 if dv == .
tab dv
 label define dv 0 "Adequate"  1 "inadequate"
label values dv dv
tab dv	

* water source
gen water_source = .
replace water_source = 0 if inlist(V113, 11, 12, 13,14, 21, 31, 41, 51, 61,71,72,91)
replace water_source = 1 if inlist(V113, 32,42,81, 96)
label define water_source_labels 0 "improved" 1 "unimproved"
label values water_source  water_source_labels
tab water_source


* --- 1. Create a new variable for parity groups ---
gen parity_group = .

* --- 2. Replace values for the two groups ---
replace parity_group = 1 if inrange(V201, 0, 4)  // Correctly specify V201 here
replace parity_group = 2 if V201 >= 5  // Using '< .' to handle missing values

* --- 3. Label the new variable and its values ---
label variable parity_group "Number of Children Ever Born"
label define parity_lbl 1 "1-4 children" 2 "5+ children"
label values parity_group parity_lbl

* --- 4. Verify the result ---
tabulate parity_group

* place of delivery
gen delivery = .
replace  delivery= 1 if inlist(M15, 11, 12, 96)
replace delivery = 0 if inlist(M15, 21, 22,23, 24,25, 26, 31, 36)
label define delivery 0 "Health facility" 1 "Home"
label values delivery delivery
tab delivery
* Birth interval
gen birthint_cat = .
replace birthint_cat = 1 if B11 < 24   // short interval
replace birthint_cat = 2 if B11 >= 24  // optimal interval

label define birthint_lbl 1 "Short (<24 months)" 2 "Optimal (24+ months)"
label values birthint_cat birthint_lbl

tab birthint_cat
* --- 1. Age Under five --
gen agecat = .
replace agecat = 1 if inrange( B19 ,0,12)
replace agecat = 2 if inrange( B19 ,13,36)
replace agecat = 3 if inrange( B19 ,37,60)
tab agecat
label define agecatlbl 1 "0-12m" 2 "13–36m" 3 "37–60m" 
label values agecat agecatlbl
tab agecat
 rename agecat under_five_children

* --- 1. Age Groups (age_group) ---
* Recodes V013 into three groups: 15-19, 20-34, and 35-49.
recode V013(1=1 "15-19") (2/4=2 "20-34") (5/7=3 "35-49"), gen(age_group)
label variable age_group "Mother's Age Group"
tab  age_group 

* age at first marraige
gen ageat_marriage = .
replace ageat_marriage = 1 if V511 <= 15
replace ageat_marriage = 2 if V511 >= 16 & V511 <= 25
replace ageat_marriage = 3 if V511 >=26
label define age_mar_lbl 1 "≤15" 2 "16–25" 3 "26+"
label values ageat_marriage age_mar_lbl
tab ageat_marriage

* number household memb
gen hhsize_cat = .
replace hhsize_cat = 1 if V136 <= 3
replace hhsize_cat = 2 if inrange(V136,4,6)
replace hhsize_cat = 3 if V136 >= 7

label define hhsize_lbl 1 "Small (≤3)" 2 "Medium (4–6)" 3 "Large (7+)"
label values hhsize_cat hhsize_lbl

tab hhsize_cat
* ANC Visit
gen visit_cat = .
replace visit_cat = 1 if V027 == 1       // single visit
replace visit_cat = 2 if V027 > 1        // multiple visits

label define visitlbl 1 "1 visit" 2 "2+ visits"
label values visit_cat visitlbl

tab visit_cat
rename visit_cat ANC_Visit


* --- 2. Wealth Index Groups (wealth_group) ---
* Recodes V190 (quintiles) into three groups: Poor, Middle, and Rich.
recode V190 (1/2=1 "Poor") (3=2 "Middle") (4/5=3 "Rich"), gen(wealth_quantile)
label variable wealth_quantile "Wealth Status"
tab wealth_quantile

* --- 4. Media Exposure (media_exposure) ---
gen media_exposure = .
replace media_exposure = 1 if V120 == 1 | V121 == 1   // exposed to radio or TV
replace media_exposure = 0 if V120 == 2 & V121 == 2   // not exposed to either
label define medialbl 0 "No" 1 "Yes"
label values media_exposure medialbl

tab media_exposure


* --- 4. Media Exposure (media_exposure) ---
** Define communities with both indicators above a certain threshold as high media exposure
egen com_prop_low = mean(V120 < 2 | V121 < 2), by(V001)  // This would change the classification
* Store the median value in a local macro
local median_value = r(p50)
* Display the median value to verify
display "`median_value'"
* Classify community media exposure level
gen community_media_level = 0  // Initialize to 0
replace community_media_level = 1 if com_prop_low > `median_value'  // Update to 1 if above median
* Label the values
label define media_lbl 1 "High" 0 "Low"
label values community_media_level media_lbl
label variable community_media_level "Community Media Exposure Level"

* Check the distribution of the new variable
tab community_media_level

* --- 1. Community Poverty Level ---
egen com_prop_pov = mean(wealth_quantile == 1), by(V001)
summarize com_prop_pov, detail
gen community_poverty_level = (com_prop_pov > r(p50))
label define pov_lbl 1 "High Poverty Community" 0 "Low Poverty Community"
label values community_poverty_level pov_lbl
label variable community_poverty_level "Community Poverty Level"




* --- 3. Community Education Level ---
* Note: V106=1 is assumed to be "No Education".
egen com_prop_edu = mean(V106 == 1), by(V001)
summarize com_prop_edu, detail
gen community_education_level = (com_prop_edu > r(p50))
* Note the reversed labeling: High proportion of "No Education" means "Low Education Community".
label define edu_lbl 1 "Low Education Community" 0 "High Education Community"
label values community_education_level edu_lbl
label variable community_education_level "Community Education Level"


* --- 2. Community Media Exposure Level ---
* Define communities with both indicators above a certain threshold as high media exposure
egen com_prop_low = mean(V120 < 2 | V121 < 2), by(V001)  // This would change the classification
* Check the new classification
* Store the median value in a local macro
local median_value = r(p50)
* Display the median value to verify
display "`median_value'"
* Classify community media exposure level
gen community_media_level = 0  // Initialize to 0
replace community_media_level = 1 if com_prop_low > `median_value'  // Update to 1 if above median

* Label the values
label define media_lbl 1 "High" 0 "Low"
label values community_media_level media_lbl
label variable community_media_level "Community Media Exposure Level"
tab community_media_level



* 4. weighting
gen wt = V005
 svyset V001 [pweight=wt], strata(STRU_CODE)

 *** Multivaraible logistic regresion***
logistic dv i.V025 i.V101 i.V106 i.V151 i.V701 i.V704A i.B4 i.water_source i.parity_group i.delivery i.birthint_cat i.age_group i.wealth_quantile i.hhsize_cat i.under_five_children i.ageat_marriage i.ANC_Visit i.media_exposure





**Multi level Analysis **
* model 0 - Empty Model 
melogit dv || V001: , or
* intra -class correlation (ICC)
estat ic
* intra-class correlation (ICC)
// Note: You probably meant estat icc for Intraclass Correlation
estat icc



*********************************

* model 1- individual level factors
 melogit dv i.V106 i.V151 i.V701 i.V704A i.B4 i.water_source i.parity_group i.delivery i.birthint_cat i.age_group i.wealth_quantile i.hhsize_cat i.under_five_children i.ageat_marriage i.ANC_Visit i.media_exposure|| V001:, or

* intra-class correlation (ICC)
// Note: You probably meant estat icc for Intraclass Correlation
estat icc

* model comparison values (AIC/BIC)
estat ic


**************************
*model 2 - community level factors 
melogit dv i.V025 i.V101 i.community_education_level i.community_poverty_level i.V025 i.V101 || V001: , or
* intra -class correlation (ICC)
estat icc
* model comparison values
estat ic





***************************
*model 3
melogit dv i.V025 i.V101 i.V106 i.V151 i.V701 i.V704A i.B4 i.water_source i.parity_group i.delivery i.birthint_cat i.age_group i.wealth_quantile i.hhsize_cat i.under_five_children i.ageat_marriage i.ANC_Visit i.media_exposure i.community_education_level i.community_poverty_level || V001: , or

	* intra -class correlation (ICC)
estat icc
* model comparison values
estat ic











// =============================================================================
// --- FINAL CORRECTED SCRIPT (Version 2) ---
// This script runs all models and exports the correct table to a Word file.
// =============================================================================

// --- STEP 1: INSTALL THE NECESSARY PACKAGE (runs only if needed) ---
ssc install estout, replace


// --- STEP 2: RUN EACH MODEL AND STORE THE RESULTS IN MEMORY ---
// (Your models from the previous run are likely still in memory,
// but running this again is the safest way to ensure it works.)

*-- Model 0: The Null Model --*
quietly melogit Dv || V001: , or
estimates store m0

*-- Model 1: Individual Level Factors --*
quietly melogit Dv i.residence i.education i.marital i.worked i.pregnancy i.regions i.contraceptive_use i.age_group i.parity_group i.barrier || V001:, or
estimates store m1

*-- Model 2: Community Level Factors --*
quietly melogit Dv i.community_media_level i.community_education_level i.residence i.regions || V001: , or
estimates store m2

*-- Model 3: The Full/Combined Model --*
quietly melogit Dv i.residence i.education i.marital i.worked i.pregnancy i.regions i.contraceptive_use i.age_group i.parity_group i.barrier i.community_media_level i.community_education_level || V001:, or
estimates store m3


// --- STEP 3: CREATE THE FINAL TABLE AND EXPORT TO WORD ---
// ** THE ONLY CHANGE IS HERE: The 'odds' option has been removed. **

esttab m1 m2 m3 using "Final_Multilevel_Table.rtf", replace ///
    cells("b(fmt(3) star) ci(par fmt(3))") ///
    label nonumbers ///
    title("Table 2. Multilevel logistics regression analysis of factors associated with healthcare barriers") ///
    mtitles("Model 1" "Model 2" "Model 3") ///
    collabels("AOR (95%CI)" "AOR (95%CI)" "AOR (95%CI)") ///
    star(* 0.05 ** 0.01 *** 0.001) ///
    addnote("AOR: Adjusted Odds Ratio; CI: Confidence Interval. * p<0.05, ** p<0.01, *** p<0.001. Reference categories are the first category of each variable.")


// --- STEP 4: SCRIPT FINISHED ---
display " "
display "SUCCESS: Your table has been created!"
display "Please find the file 'Final_Multilevel_Table.rtf' in your current Stata directory."
display "You can find your directory by typing 'pwd' in the command window."

// =============================================================================
// --- END OF SCRIPT ---
// 




















// =============================================================================
// --- THE DEFINITIVE SCRIPT FOR YOUR REGRESSION TABLE ---
// This version uses the 'eform' option, which is the correct and robust
// method for getting Odds Ratios from melogit models.
// =============================================================================

// --- STEP 1: INSTALL THE NECESSARY PACKAGE (runs only if needed) ---
ssc install estout, replace


// --- STEP 2: RUN MODELS AND STORE THE RAW LOG-ODDS ---
// This part is correct and should be run again to be safe.

*-- Model 1: Individual Level Factors --*
quietly melogit Dv i.residence i.education i.marital i.worked i.pregnancy i.regions i.contraceptive_use i.age_group i.parity_group i.barrier || V001:
estimates store m1

*-- Model 2: Community Level Factors --*
quietly melogit Dv i.community_media_level i.community_education_level i.residence i.regions || V001:
estimates store m2

*-- Model 3: The Full/Combined Model --*
quietly melogit Dv i.residence i.education i.marital i.worked i.pregnancy i.regions i.contraceptive_use i.age_group i.parity_group i.barrier i.community_media_level i.community_education_level || V001:
estimates store m3


// --- STEP 3: CREATE THE FINAL, CLEAN TABLE WITH 'eform' ---
// ** 'odds' has been replaced with 'eform'. This is the solution. **

esttab m1 m2 m3 using "Final_Correct_Table.rtf", replace ///
    eform compress label ///
    cells("b(fmt(3) star) ci(par fmt(3))") ///
    title("Table 2. Multilevel logistics regression analysis of factors associated with healthcare barriers") ///
    mtitles("Model 1" "Model 2" "Model 3") ///
    collabels("AOR (95%CI)" "AOR (95%CI)" "AOR (95%CI)") ///
    star(* 0.05 ** 0.01 *** 0.001) ///
    stats(N, fmt(%9.0f) labels("Observations")) ///
    addnote("AOR: Adjusted Odds Ratio; CI: Confidence Interval. * p<0.05, ** p<0.01, *** p<0.001.")


// --- STEP 4: SCRIPT FINISHED ---
display " "
display "SUCCESS: Your final, correct table has been created!"
display "Please find the file 'Final_Correct_Table.rtf' in your current Stata directory."
display "You can find your directory by typing 'pwd' in the command window."

// =============================================================================
// --- END OF SCRIPT ---

