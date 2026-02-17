clear

cd "E:\رضا\اقتصاد\اقتصاد سنجی کاربردی\پروژه ها\2"


// Importing Data



odbc list
odbc query "heis98", dialog(complete)
odbc desc "R98P1"
odbc load, table("R98P1") clear


destring DYCOL01-DYCOL10 , replace force

rename DYCOL01 radif
rename DYCOL03 bastegi
rename DYCOL04 jens
rename DYCOL05 sen
rename DYCOL06 savad
rename DYCOL07 tahsil
rename DYCOL08 madrak
rename DYCOL09 faaliat
rename DYCOL10 zanashoey


save "R98P1" , replace
use "R98P1" , clear






odbc list
odbc query "heis98", dialog(complete)
odbc desc "U98P1"
odbc load, table("U98P1") clear


destring DYCOL01-DYCOL10 , replace force

rename DYCOL01 radif
rename DYCOL03 bastegi
rename DYCOL04 jens
rename DYCOL05 sen
rename DYCOL06 savad
rename DYCOL07 tahsil
rename DYCOL08 madrak
rename DYCOL09 faaliat
rename DYCOL10 zanashoey


save "U98P1" , replace
use "U98P1" , clear







odbc list
odbc query "heis98", dialog(complete)
odbc desc "R98P4S01"
odbc load, table("R98P4S01") clear

destring DYCOL01-DYCOL15 , replace force

rename DYCOL01 radif


rename DYCOL14 daramadkhales
rename DYCOL15 daramadkhales12


egen group=group(Address radif)
sort group
by group: egen daramadkhaleskol=sum(daramadkhales)
by group: egen daramadkhaleskol12=sum(daramadkhales12)

duplicates drop Address radif , force

drop group

save "R98P4S01" ,replace
use "R98P4S01" , clear








odbc list
odbc query "heis98", dialog(complete)
odbc desc "U98P4S01"
odbc load, table("U98P4S01") clear

destring DYCOL01-DYCOL15 , replace force

rename DYCOL01 radif


rename DYCOL14 daramadkhales
rename DYCOL15 daramadkhales12


egen group=group(Address radif)
sort group
by group: egen daramadkhaleskol=sum(daramadkhales)
by group: egen daramadkhaleskol12=sum(daramadkhales12)

duplicates drop Address radif , force

drop group

save "U98P4S01" ,replace
use "U98P4S01" , clear








odbc list
odbc query "heis98", dialog(complete)
odbc desc "R98P4S02"
odbc load, table("R98P4S02") clear

destring DYCOL01-DYCOL15 , replace force


rename DYCOL01 radif

rename DYCOL15 daramadkhalesazad

egen group=group(Address radif)
sort group
by group: egen daramadkhalesazadkol=sum(daramadkhalesazad)

duplicates drop Address radif , force

drop group

save "R98P4S02" ,replace
use "R98P4S02" , clear




odbc list
odbc query "heis98", dialog(complete)
odbc desc "U98P4S02"
odbc load, table("U98P4S02") clear

destring DYCOL01-DYCOL15 , replace force


rename DYCOL01 radif

rename DYCOL15 daramadkhalesazad

egen group=group(Address radif)
sort group
by group: egen daramadkhalesazadkol=sum(daramadkhalesazad)

duplicates drop Address radif , force

drop group

save "U98P4S02" ,replace
use "U98P4S02" , clear




odbc list
odbc query "heis98", dialog(complete)
odbc desc "R98P4S03"
odbc load, table("R98P4S03") clear

destring DYCOL01-DYCOL08 , replace force

rename DYCOL01 radif
rename DYCOL03 bazneshastegi
rename DYCOL04 ejare
rename DYCOL05 pasandaz
rename DYCOL06 komaktahsil
rename DYCOL07 masnoat
rename DYCOL08 enteghali

duplicates drop Address radif , force

replace bazneshastegi=0 if bazneshastegi==.
replace ejare=0 if ejare==.
replace pasandaz=0 if pasandaz==.
replace komaktahsil=0 if komaktahsil==.
replace masnoat=0 if masnoat==.
replace enteghali=0 if enteghali==.


gen motefarreghekol= bazneshastegi + ejare + pasandaz + komaktahsil + masnoat + enteghali


save "R98P4S03" ,replace
use "R98P4S03" , clear




odbc list
odbc query "heis98", dialog(complete)
odbc desc "U98P4S03"
odbc load, table("U98P4S03") clear

destring DYCOL01-DYCOL08 , replace force

rename DYCOL01 radif
rename DYCOL03 bazneshastegi
rename DYCOL04 ejare
rename DYCOL05 pasandaz
rename DYCOL06 komaktahsil
rename DYCOL07 masnoat
rename DYCOL08 enteghali

duplicates drop Address radif , force

replace bazneshastegi=0 if bazneshastegi==.
replace ejare=0 if ejare==.
replace pasandaz=0 if pasandaz==.
replace komaktahsil=0 if komaktahsil==.
replace masnoat=0 if masnoat==.
replace enteghali=0 if enteghali==.


gen motefarreghekol= bazneshastegi + ejare + pasandaz + komaktahsil + masnoat + enteghali

save "U98P4S03" ,replace
use "U98P4S03" , clear


// Combining Data


/*use "HHWeights98" , clear

rename HHID Address

save "HHWeights98" , replace*/


use "R98P1" , clear
merge 1:1 Address radif using "R98P4S01" , nogen
merge 1:1 Address radif using "R98P4S02" , nogen
merge 1:1 Address radif using "R98P4S03" , nogen
gen ur=0

save "rural98" , replace

use "U98P1" , clear
merge 1:1 Address radif using "U98P4S01" , nogen
merge 1:1 Address radif using "U98P4S02" , nogen
merge 1:1 Address radif using "U98P4S03" , nogen

save "urban98" , replace


********
// نهایی کردن داده

use "urban98" , clear

append using "rural98" 

replace ur=1 if ur==.

merge n:1 Address using "HHWeights98" , nogen




gen group=1 if jens==2 & sen<=60 & zanashoey==1 & bastegi==2
egen group2= group (Address group)
sort Address
by Address: fillmissing group2
drop if group2==.

// تا اینجا خانوارهای با ویژگی زنان متاعل مشخص شده اند)

//دستمزد مرد

egen daramadmard=rowtotal(daramadkhaleskol12 daramadkhalesazadkol) if bastegi==1
fillmissing daramadmard ,by(Address)


//ثروت

gen servat= motefarreghekol

replace servat=. if bastegi!=2

fillmissing servat , by(Address)

replace servat=0 if servat==.

//تعداد بچه های زیر شش سال

egen farzandzir6=count(bastegi) if bastegi==3 & sen<=6 , by(Address)
fillmissing farzandzir6 , by(Address)
replace farzandzir6=0 if farzandzir6==.


// تعداد بچه های بالای شش سال
egen farzandbalay6=count(bastegi) if bastegi==3 & sen>=6 , by(Address)
fillmissing farzandbalay6 , by(Address)
replace farzandbalay6=0 if farzandbalay6==.


//مدرک

replace madrak=0 if madrak==. & savad==2
replace madrak=. if madrak==9

gen faal=1 if (faaliat==1 |faaliat==2) & sen>=15
replace faal=0 if faal==.

sum faal if jens==2 [aw=Weight]

keep if sen<=60 & bastegi==2 & jens==2 & zanashoey==1 & servat!=. & madrak!=.

save "DATA98" , replace




**************************************
****//// STARTING THE PROGRAM


// خلاصه ی داده

use "DATA98" , clear

asdoc sum madrak daramadkhaleskol12 servat farzandzir6 farzandbalay6 sen ur [aw=Weight] replace


asdoc sum faal [aw=Weight]

asdoc corr faal madrak daramadkhaleskol12 servat farzandzir6 farzandbalay6 sen ur [pw=Weight]


global x "i.madrak servat i.ur farzandbalay6 farzandbalay6 farzandzir6 c.sen##c.sen"
asdoc logit faal $x , title(logit regression)

asdoc margins , dydx (i.madrak servat farzandbalay6 farzandzir6 daramadmard sen) title(logit margins)

asdoc prob faal $x ,  title(probit regression) difficult
asdoc margins , dydx (i.madrak servat farzandbalay6 farzandzir6 daramadmard sen) title(probit margins)

asdoc hetprob faal $x , het(i.madrak) difficult
asdoc margins , dydx (i.madrak servat farzandbalay6 farzandzir6 daramadmard sen)




















/*
// Importing 88 Data

odbc list
odbc query "heis88", dialog(complete)
odbc desc "R88P1"
odbc load, table("R88P1") clear


destring DYCOL01-DYCOL10 , replace force

rename DYCOL01 radif
rename DYCOL03 bastegi
rename DYCOL04 jens
rename DYCOL05 sen
rename DYCOL06 savad
rename DYCOL07 tahsil
rename DYCOL08 madrak
rename DYCOL09 faaliat
rename DYCOL10 zanashoey


save "R88P1" , replace
use "R88P1" , clear







odbc list
odbc query "heis88", dialog(complete)
odbc desc "U88P1"
odbc load, table("U88P1") clear


destring DYCOL01-DYCOL10 , replace force

rename DYCOL01 radif
rename DYCOL03 bastegi
rename DYCOL04 jens
rename DYCOL05 sen
rename DYCOL06 savad
rename DYCOL07 tahsil
rename DYCOL08 madrak
rename DYCOL09 faaliat
rename DYCOL10 zanashoey

save "U88P1" ,replace
use "U88P1" , clear





odbc list
odbc query "heis88", dialog(complete)
odbc desc "R88P4S01"
odbc load, table("R88P4S01") clear

destring DYCOL01-DYCOL15 , replace force

rename DYCOL01 radif


rename DYCOL14 daramadkhales
rename DYCOL15 daramadkhales12


egen group=group(Address radif)
sort group
by group: egen daramadkhaleskol=sum(daramadkhales)
by group: egen daramadkhaleskol12=sum(daramadkhales12)

duplicates drop Address radif , force

drop group

save "R88P4S01" ,replace
use "R88P4S01" , clear




odbc list
odbc query "heis88", dialog(complete)
odbc desc "U88P4S01"
odbc load, table("U88P4S01") clear

destring DYCOL01-DYCOL15 , replace force


rename DYCOL01 radif


rename DYCOL14 daramadkhales
rename DYCOL15 daramadkhales12

egen group=group(Address radif)
sort group
by group: egen daramadkhaleskol=sum(daramadkhales)
by group: egen daramadkhaleskol12=sum(daramadkhales12)

duplicates drop Address radif , force

drop group

save "U88P4S01" ,replace
use "U88P4S01" , clear





odbc list
odbc query "heis88", dialog(complete)
odbc desc "R88P4S02"
odbc load, table("R88P4S02") clear

destring DYCOL01-DYCOL15 , replace force


rename DYCOL01 radif

rename DYCOL15 daramadkhalesazad

egen group=group(Address radif)
sort group
by group: egen daramadkhalesazadkol=sum(daramadkhalesazad)

duplicates drop Address radif , force

drop group

save "R88P4S02" ,replace
use "R88P4S02" , clear




odbc list
odbc query "heis88", dialog(complete)
odbc desc "U88P4S02"
odbc load, table("U88P4S02") clear

destring DYCOL01-DYCOL15 , replace force


rename DYCOL01 radif

rename DYCOL15 daramadkhalesazad

egen group=group(Address radif)
sort group
by group: egen daramadkhalesazadkol=sum(daramadkhalesazad)

duplicates drop Address radif , force

drop group

save "U88P4S02" ,replace
use "U88P4S02" , clear




odbc list
odbc query "heis88", dialog(complete)
odbc desc "R88P4S03"
odbc load, table("R88P4S03") clear

destring DYCOL01-DYCOL08 , replace force

rename DYCOL01 radif
rename DYCOL03 bazneshastegi
rename DYCOL04 ejare
rename DYCOL05 pasandaz
rename DYCOL06 komaktahsil
rename DYCOL07 masnoat
rename DYCOL08 enteghali

duplicates drop Address radif , force

save "R88P4S03" ,replace
use "R88P4S03" , clear




odbc list
odbc query "heis88", dialog(complete)
odbc desc "U88P4S03"
odbc load, table("U88P4S03") clear

destring DYCOL01-DYCOL08 , replace force

rename DYCOL01 radif
rename DYCOL03 bazneshastegi
rename DYCOL04 ejare
rename DYCOL05 pasandaz
rename DYCOL06 komaktahsil
rename DYCOL07 masnoat
rename DYCOL08 enteghali

duplicates drop Address radif , force

save "U88P4S03" ,replace
use "U88P4S03" , clear



//Combining the DATA

use "R88P1" , clear
merge 1:1 Address radif using "R88P4S01" , nogen
merge 1:1 Address radif using "R88P4S02" , nogen
merge 1:1 Address radif using "R88P4S03" , nogen
merge n:1 Address using "R88weight" , nogen


save "rural88" , replace

use "U88P1" , clear
merge 1:1 Address radif using "U88P4S01" , nogen
merge 1:1 Address radif using "U88P4S02" , nogen
merge 1:1 Address radif using "U88P4S03" , nogen
merge n:1 Address using "U88weight" , nogen

save "urban88" , replace


use "urban88" , clear
append using "rural88" 


gen group=1 if jens==2 & sen<=60 & zanashoey==1 & bastegi==2
egen group2= group (Address group)
sort Address
by Address: fillmissing group2
drop if group2==.*/


