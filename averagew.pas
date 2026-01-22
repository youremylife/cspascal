PROGRAM AverageWeigh;
CONST
 MAXSIZE = 20;

TYPE
 List = ARRAY[1..MAXSIZE] OF REAL;
VAR
 weights : List;
 teamSize : INTEGER;
 average : REAL;
 sum : REAL;
 i : INTEGER;
 BEGIN
 Writeln('How many players are on the team?');
 Read(teamSize);
 FOR i := 1 to teamSize DO
 BEGIN
  Writeln('What is the weight of player #', i, ':');
  Readln(weights[i]);
  END;
  sum := 0;
  FOR i := 1 TO teamSize DO Writeln(weights[i]);
  sum
  Read(i);
END.


 END.
