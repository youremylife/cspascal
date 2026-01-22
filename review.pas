PROGRAM review;
TYPE
fraction = record;
num, dem : INTEGER;
end;
VAR
f1, f2 : Fraction;
FUNCTION Frac2String(f : fraction) : STRING;
BEGIN
 Frac2String := str(f.num) + '/' +
END;
BEGIN
f1.num := 6;
f1.dem := 7;
f1.num := 4;
f2.dem := 1;

Writeln(Frac2String(f1));
END;
END.