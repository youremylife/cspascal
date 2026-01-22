PROGRAM listtest;
USES csp;
VAR
  i : INTEGER;
 myList : LIST;

 BEGIN
    Writeln('Length of list is ', Length(myList));
    Append(myList, 5);
    Append(myList, 10);
    Append(myList, -50);
     Append(myList, 16);
    Writeln('Now length is ', Length(myList));
    FOR i := 1 TO Length(myList) DO
    Writeln('Element #', i, ' = ', myList[i]);
    Readln(i);
    Append(myList, 20);
    Append(myList, 90);
    Writeln('Element #', i, ' = ', myList[i]);
     Readln(i)
 END.