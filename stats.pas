PROGRAM stats;
USES csp;
VAR
 myList : LIST;
 n : INTEGER;
 BEGIN
 REPEAT
 Writeln('How long should your line be');
 Readln(n);
 IF (n <= 0) or (n > SIZE) THEN
  Writeln('your number must be in between 1 and ', SIZE);
 UNTIL (n > 0) AND (n <= SIZE);
 RandomList(myList, n);
     BubbleSort(myList);
 PrintList(myList);
 IF IsIncreasing(myList) = true THEN
 Writeln('The list in increasing')
 ELSE
 Writeln('The line is decreasing');

 Writeln('The average = ', Average(myList):3:2 );
 Writeln(' The median = ', Median(myList) :3:2);
 Readln;


 END.