PROGRAM testinsert;
USES csp;
VAR
 myList : LIST;
 BEGIN

 Append(myList, 5);
 Append(mylist, 8);
 Append(myList, 12);
 Append(myList, 20);
 Insert(myList, 2, -3);
 PrintList(myList);
 Readln(myList[1]);


 END.
