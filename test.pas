PROGRAM test;
USES csp;
VAR
 s : STRING;
BEGIN
   Writeln('Add3(1,2,3) = ', Add3(1,2,3));
   Writeln('Add3(4,5,6) = ', Add3(4,5,6));
   Writeln('pow(2,2) = ', Pow(2,2));
   Writeln('pow(3,3) = ', Pow(3,3));
   Writeln('pow(5,1) = ', Pow(5,1));
   Writeln('pow(4,2) = ', Pow(4,2));

  Readln(s);
END.