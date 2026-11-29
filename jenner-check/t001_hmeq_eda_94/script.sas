/* Codigo SAS 9.4*/

/* bundle: the original reads data/hmeq.csv through FILENAME URL + PROC IMPORT;
   here a 40-row sample of that file is read inline so the run is self-contained */
data HMEQ;
	infile datalines dsd dlm=',' truncover;
	length REASON $7 JOB $7;
	input BAD LOAN MORTDUE VALUE REASON $ JOB $ YOJ DEROG DELINQ CLAGE NINQ CLNO DEBTINC;
datalines;
0,15200,87116,105971,HomeImp,Other,21,0,0,147.94667979,4,24,27.961550213
0,10100,,69451,,,,,,,,,22.519685436
0,17300,99064,156306,HomeImp,ProfExe,4,0,0,90.449522446,0,16,35.750060441
0,30000,109583,153132,DebtCon,ProfExe,10,0,0,162.3840072,1,16,33.760305236
0,6500,47949,53102,HomeImp,Office,9,,,180.84124987,,19,27.839006664
0,7500,57213,92458,HomeImp,Office,28,0,0,243.15711917,1,16,23.992353351
0,22800,52644,96376,DebtCon,Other,7,0,0,238.38014523,0,19,34.94670077
0,8400,80490,93028,DebtCon,ProfExe,0,,,,,,29.473761481
0,16400,81700,109025,DebtCon,ProfExe,10,0,0,155.26666667,3,19,
1,25000,132000,165000,DebtCon,ProfExe,10,0,0,196.83333333,1,29,
0,7000,81335,81018,HomeImp,Other,22,0,0,341.61057605,1,47,27.767299768
0,21700,29258,53807,DebtCon,Other,0,,,300.6792922,,24,35.698017435
0,12000,63589,75959,HomeImp,Office,14,1,0,253.61692796,1,31,43.15970058
1,6000,24600,30500,HomeImp,Other,4.5,0,1,116.1,8,34,
0,8100,26886,36527,HomeImp,ProfExe,12,0,0,188.41982641,0,13,24.865567185
0,18700,11886,63762,DebtCon,Sales,0,0,0,315.2604995,0,5,39.675833586
0,18100,62783,86066,DebtCon,Other,0,0,0,293.35858684,2,15,43.617714297
1,7500,,,HomeImp,Other,21,,,158.9,1,21,
0,12800,46043,62531,DebtCon,Other,4,0,0,183.98210054,0,13,26.100802572
0,8300,14601,66143,HomeImp,Office,24,0,0,320.23488221,1,12,40.015070568
0,23500,86144,138953,DebtCon,Other,13,0,0,110.05419832,3,15,41.841690898
0,18300,89455,124840,DebtCon,ProfExe,13,,,148.76466054,,24,29.962401502
1,7000,46000,66660,DebtCon,Office,1,0,1,138.23333333,0,9,
0,24300,,144123,,,,,,,,,15.529230143
0,9400,77410,116693,DebtCon,Office,0,0,0,245.08365185,0,37,17.176900657
0,12300,114457,144284,DebtCon,ProfExe,1,0,0,252.6592531,0,45,32.497145096
0,27700,141930,182516,DebtCon,ProfExe,0,0,0,235.63057648,2,19,41.958813501
0,27600,153063,202542,HomeImp,Other,10,0,0,266.93895601,2,33,42.829145821
1,25000,122000,151200,DebtCon,Office,1,1,6,262.33333333,3,30,
1,7100,39000,55000,,Other,12,0,1,192.76666667,2,31,
0,25000,136375,236250,HomeImp,ProfExe,29,0,0,354.1,1,19,
0,25100,,59783,DebtCon,Other,,0,0,307.74973593,0,19,39.277021984
0,17400,,48971,DebtCon,Other,,,,345.00991859,,17,32.474319466
0,6500,22789,35836,HomeImp,Office,1,0,0,110.56666667,2,30,
0,12200,86775,111572,DebtCon,ProfExe,0,1,1,138.61008049,1,33,34.351808356
0,6400,47251,58157,HomeImp,Other,0,0,,104.79246836,,13,36.416886965
0,23800,,55669,DebtCon,Other,,0,1,308.42512578,0,18,37.654075235
0,9800,53643,113161,DebtCon,ProfExe,5,0,1,230.30325656,0,9,23.773610404
0,14300,33261,41835,DebtCon,Other,9,,0,155.14316084,6,28,40.50295999
0,18100,23928,55734,DebtCon,ProfExe,17,0,0,175.89535449,0,19,37.945522273
;
run;


/* con proc contents podemos revisar la metadata de tablas SAS*/
proc contents data= work.hmeq out=hmeq_metadata;


/* analisis exploratorio*/ 
ods graphics / reset width=6.4in height=4.8in imagemap;


/* analisis univariado*/

/*Frecuencia "BAD"*/
proc sgplot data=WORK.HMEQ;
	title height=14pt "Frecuencia variable ""BAD""";
	vbar BAD / fillattrs=(color=CX33A3FF transparency=0.5) datalabel 
		fillType=gradient dataskin=sheen;
	yaxis grid;
run;


/*relación entre el valor del inmueble y monto adeudado*/
proc sgplot data=WORK.HMEQ;
	title height=14pt "Relación entre Valor del inmueble (Value) y monto adeudado de hipoteca(MortDue)";
	reg x=MORTDUE y=VALUE / nomarkers;
	scatter x=MORTDUE y=VALUE / markerattrs=(size=4);
	xaxis grid;
	yaxis grid;
run;


/* Box plot monto solicitud del prestamo (LOAN) x razón*/
proc sgplot data=WORK.HMEQ;
	title height=11pt "Box plot monto solicitud del prestamo (LOAN) x razón";
	footnote2 justify=left height=12pt "diamante = promedio";
	vbox LOAN / category=REASON boxwidth=0.3 fillattrs=(color=CX2C8AD6 
		transparency=0.25) capshape=line;
	yaxis grid;
run;
