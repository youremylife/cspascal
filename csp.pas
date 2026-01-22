UNIT csp;

INTERFACE
{List data type}
CONST
 SIZE = 255;

 TYPE
  List = ARRAY[0..SIZE] OF INTEGER;

  {List functions/Procedures}
FUNCTION Length(aList : LIST) : INTEGER;
PROCEDURE Append(VAR aList : LIST; value: INTEGER);
PROCEDURE Insert( VAR aList : LIST; i, value: INTEGER);
PROCEDURE Remove(VAR aList : LIST; i : INTEGER);
PROCEDURE PrintList(aList : LIST);
PROCEDURE RandomList(VAR aList : LIST; n : INTEGER);

FUNCTION Sum(aList : LIST) : INTEGER;
FUNCTION Average(aList : LIST) : REAL;
FUNCTION Median(aList : LIST) : REAL;
FUNCTION Smallest(aList : LIST) : INTEGER;
FUNCTION IsIncreasing(aList : LIST) : BOOLEAN;
FUNCTION LinearSearch(aList : LIST; value : INTEGER) : BOOLEAN;
FUNCTION BinarySearch(aList : LIST; value : INTEGER) : BOOLEAN;
PROCEDURE Swap(VAR a, b : INTEGER);
PROCEDURE BubbleSort(VAR aList : LIST);
PROCEDURE SelectionSort(VAR aList : LIST);
PROCEDURE InsertionSort(VAR aList : LIST);

FUNCTION Len(s : STRING) : INTEGER;
FUNCTION Concat(s1, s2 : STRING) : STRING;
FUNCTION Reverse(s : STRING) : STRING;
FUNCTION Prefix(s : STRING; n : INTEGER) : STRING;
FUNCTION Substring(s : STRING; start, n : INTEGER) : STRING;

IMPLEMENTATION

{List functions/procedures}

FUNCTION Length(alist : LIST) : INTEGER;
BEGIN
 Length := aList[0];
END;

PROCEDURE Append(VAR aList : LIST; value : INTEGER);
BEGIN
   aList[0] := Length(aList) + 1;
   aList[Length(aList) ] := value;

END;

PROCEDURE Insert(VAR aList : LIST; i, value : INTEGER);
VAR index : INTEGER;

BEGIN

 BEGIN
 IF i > Length(alist) THEN Append(alist, value)
 Else


 aList[0] := Length(aList) + 1;
 FOR index := Length(aList)  downto i do
   aList[index] := aList[index-1];



 aList[i] := index;
END;

END;

PROCEDURE Remove(VAR aList : LIST; i : INTEGER);
VAR
 index : INTEGER;
 BEGIN
 FOR Index := i TO Length(alist) DO
 alist[index] := alist[index +1];
 alist[0] := Length(alist)-1;


 END;


PROCEDURE PrintList(aList : LIST);
VAR
 i : INTEGER;
BEGIN
 FOR i := 1 TO Length(aList) DO
 Writeln('Element #', i , ' = ', aList[i]);
END;

PROCEDURE RandomList(VAR aList : LIST; n : INTEGER);
 VAR
   i : INTEGER;
   BEGIN
   Randomize;
   FOR i := 1 TO n DO
   Append(aList, Random(100));
  end;

  FUNCTION Sum(aList : LIST) : INTEGER;
VAR
 i, total : INTEGER;
 BEGIN
 total := 0;
 FOR i := 1 TO Length(aList) Do
 total := total + alist[i];
 sum := total;

 END;

 FUNCTION Average(aList : LIST) : REAL;
 BEGIN
 Average := Sum(aList)/Length(aList);
 END;

 FUNCTION Median(aList : LIST) : REAL;

  BEGIN
  IF length(aList) mod 2 = 0 then
  Median := (aList[Length(aList) DIV 2] + aList [Length(aList) DIV 2 + 1]) / 2;

  IF Length(aList) MOD 2 = 1 then
  Median := aList[Length(aList) DIV 2 + 1];
 END;

 FUNCTION Smallest(aList : LIST) : INTEGER;
 VAR
 i, min :INTEGER;
 BEGIN
 min := aList[1];
 FOR i := 2 to Length(aList) DO
 IF aList[i] < min THEN min  := aList[i];
 smallest := min;
 END;

  FUNCTION LinearSearch(aList : LIST; value : INTEGER) : BOOLEAN;
 VAR
 i : INTEGER;
 Found : BOOLEAN;
 BEGIN
 found:=false;
 FOR i := 1 TO Length(aList) DO
 IF aList[i] = value THEN
 BEGIN
 Found := TRUE;
 BREAK;
 END;
 LinearSearch := Found;
 END;


Function BinarySearch(aList : LIST; value : INTEGER) : BOOLEAN;
VAR
 l, r, mid : INTEGER;
 Found : BOOLEAN;
BEGIN
 Found := FALSE;
 l := 1;
 r := Length(aList);
 REPEAT
  mid := (l + r) DIV 2;
  IF aList[mid] = value THEN
  BEGIN
    Found := TRUE;
    Break;
  end
  ELSE IF aList[mid] < value THEN l := mid + 1
  ELSE r := mid -1;
 UNTIL l > r;
 BinarySearch := Found;
END;

PROCEDURE Swap(VAR a, b : INTEGER);
VAR
  temp : INTEGER;
  BEGIN
  temp := a;
  a := b;
  b :=temp
  END;


PROCEDURE BubbleSort(VAR aList : LIST);
VAR
 i, j, temp : INTEGER;
BEGIN

 FOR i := 1 TO Length(aList) - 1 DO
 FOR j := 1 TO Length(aList) - i DO
 IF aList[j] > aList[j + 1] THEN
 BEGIN
  temp := aList[j];
  aList[j] := aList[j + 1];
  aList[j + 1] := temp;
  END;
END;

PROCEDURE SelectionSort(VAR aList : LIST);
VAR
 i, j, min : INTEGER;
 BEGIN
  FOR i := 1 TO LENGTH(aList) - 1 DO
   BEGIN
    min := i;
    FOR j := i + 1 TO Length(aList) DO
    BEGIN
     IF aList[j] < aList[min] THEN min := j;
     END;
     swap(aList[i], aList[min]);
     END;

END;




 FUNCTION IsIncreasing(aList : List) : BOOLEAN;
 VAR
 i : INTEGER;
 Stillincreasing : BOOLEAN;
 BEGIN
  FOR i := 2 to Length(aList) DO
   IF aList[i] >= aList[i-1] THEN
    Stillincreasing := true
   else
   BEGIN
    Stillincreasing := false;
    Break;
   End;
  IsIncreasing := StillIncreasing;
 END;








Function Concat(s1,s2 : STRING) : STRING;
VAR
 temps : STRING;
 i : INTEGER;

 BEGIN
  temps[0] := chr(len(s1) + Len(s2));
  FOR i := 1 TO Len(s1) DO
  Temps[i]:=s1[i];
  FOR i := 1 TO Len(s2) DO
  temps[len(s1) + i] := s2[i];
  Concat := temps;
 END;
 PROCEDURE InsertionSort(VAR aList : LIST);
 VAR
  i, j : INTEGER;
  BEGIN
   FOR i:=2 to Length(aList) DO
   FOR j := i DOWNTO 2 DO
    IF aList[j] < aList[j - 1] THEN
    Swap(aList[j], aList[j - 1])
    ELSE
    Break;
    END;


 FUNCTION Prefix(s : STRING; n : INTEGER) : STRING;
 VAR i : INTEGER;
 temps: STRING;
   BEGIN
  FOR i := 1 TO n DO
  temps[i] := s[i];
  temps[0] := Chr(n);
  Prefix := temps;
   END;


FUNCTION len(s : STRING) : INTEGER;
 BEGIN
  Len := ord(s[0]);
  END;


FUNCTION Pow(n,  p : INTEGER) : INTEGER;
   VAR prod, i  : INTEGER;
   BEGIN
   IF p < 0 THEN prod := 0
   ELSE
   BEGIN
   prod := 1;
   FOR i := 1 TO p DO
     prod := prod*n;

   END;
  Pow := prod;
  END;


FUNCTION Reverse(s : STRING) : STRING;
   VAR
   I : INTEGER;
   temps : STRING;

   BEGIN
   FOR i := 1 TO Len(s) DO
   temps[i] := s[len(s) -i + 1 ];

   Reverse := temps;
   END;

FUNCTION Substring(s : string; start, n : INTEGER) : STRING;
var
 i : integer;
 temps : string;
 begin
  if n > len(s) - start + 1 then n := len(s) - start + 1;

  for i := 1 to n do
    temps[i] := s[start + i - 1];
  temps[0] := chr(n);
  END;



END.