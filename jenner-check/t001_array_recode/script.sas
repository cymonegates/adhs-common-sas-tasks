data practice;
set sashelp.cars(obs=100);

/********************
 Example 1
*********************/
*array to change character variables make, model, type and origin to all uppercase letters;
array miss make model type origin;
	do i=1 to dim(miss);
		miss[i]=upcase(miss[i]);
	end;drop i;

/********************
 Example 2
*********************/
*array to add 10 to numeric variables msrp, invoice and weight if they are not missing;
array up msrp invoice weight;
	do i=1 to dim(up);
		if up[i] ^=. then up[i]= up[i]+10;
	end;drop i;

/********************
 Example 3
*********************/
*array to multiply variables weight to length by 2;
array z weight -- length;
	do i=1 to dim(z);
		z[i]= z[i] * 2;
	end;drop i;

/********************
 Example 4
*********************/
*new variable for counting how many fiels have value greater than 3, per car;
var_cnt=0;

*array to count the number of fields with values greater than 3;
array r enginesize cylinders ;
	do i=1 to dim(r);
		if r[i] >3 then var_cnt+1;
	end; drop i;

/********************
 Example 5
*********************/

*array to recode all character fields with missing data to the word "Unknown"
*doing this to ALL of one type of variable could be very heavy on SAS processing so only do so if required;
array b _character_ ;
	do i=1 to dim(b);
		if b[i]="" then b[i]="Unknown";
	end; drop i;


run;
