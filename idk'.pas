PROGRAM RandList;
USES csp;
VAR
 myList : List;
 i : INTEGER;

 BEGIN
  Randomize;
  FOR i := 1 TO 20 DO
    Append(myList, Random(67) + 1);
    PrintList(myList);

    FOR i := 1 to 20 do
    IF myList[i] = 67 THEN
    writeln('67!');



    Readln;

  END.
