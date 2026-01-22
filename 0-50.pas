PROGRAM userinput;
VAR
  n : INTEGER;
  times : INTEGER;
  i :INTEGER;
FUNCTION GetValue :INTEGER;
 VAR
  num : INTEGER;
   FUNCTION Valid(a : INTEGER) : Boolean ;
  BEGIN
    Valid := (num >= 0) AND (num <= 50)
  END;
  BEGIN
   REPEAT
   Write('Enter a number between 0 and 50: ');
   Read(num);
   IF NOT Valid(num) THEN Writeln('Try again')
   UNTIL Valid(num);
   GetValue := num;

 END;


BEGIN
Writeln('How many numbers will you enter???');
Read(times);
FOR i := 1 TO times DO
BEGIN
 n := GetValue;
 END;
END.