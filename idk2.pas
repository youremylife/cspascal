PROGRAM teststrings;
USES csp;
VAR
 s : STRING;
BEGIN
  IF Prefix(' hello', 10) = 'Hello' THEN Writeln('pass')
  ELSE Writeln('fail');
  IF substring('hello', 3, 10) = 'llo' THEN Writeln('pass')
  ELSE Writeln('fail');
  IF substring('hello', 7, 3) = 'l' THEN Writeln('pass')
  ELSE Writeln('fail');
  Readln(s);
  End.