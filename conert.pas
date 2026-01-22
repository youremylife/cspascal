PROGRAM convert;
VAR
   i : INTEGER;
   c : CHAR;
   s : STRING;

  FUNCTION isDigit(c : CHAR) : BOOLEAN;

  BEGIN
     IF  (c >= '0') AND (c <= '9') THEN isDigit := True
     ELSE isDigit := False;

  END;

   BEGIN
     Writeln(isDigit('3'));
     Writeln(isDigit('a'));
     Readln
   END.