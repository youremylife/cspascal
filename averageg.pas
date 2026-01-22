PROGRAM  CalcAvg(intput, output);
CONST
 MAXGRADES = 20;
 TYPE
  List = ARRAY[1..MAXGRADES] OF REAL;

VAR
 grades : List;
 average, sum : REAL;
 numGrades, i : INTEGER;

 BEGIN
 sum := 0;
 Writeln('How many assignments do you have in this class?');
 Readln(numGrades);
 FOR i := 1 to numGrades DO
 BEGIN
 Writeln('What are your grades in assignment ', i, '?');
 Readln(grades[i]);
 sum := sum + grades[i];
 END;
 average := sum/numGrades;
 Writeln('The average of your assignments is ', average);
 Readln(i);

 END.