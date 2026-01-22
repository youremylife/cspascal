PROGRAM GradeClassifing(input, Output);
VAR
 Grade : INTEGER;
 Class : CHAR;
FUNCTION ClassifyGrade(grade : INTEGER) : CHAR;
 BEGIN
 IF (grade <= 59)  THEN classifyGrade := 'f'
 ELSE IF (grade >= 60) AND (grade <= 69) THEN ClassifyGrade := 'd'
 ELSE IF (grade >= 70) AND (grade <= 79) THEN ClassifyGrade := 'c'
 ELSE IF (grade >= 80) AND (grade <= 89) THEN ClassifyGrade := 'b'
 ELSE ClassifyGrade := 'a'
 END;

PROCEDURE PrintGrade(letter : CHAR);
 BEGIN
 IF letter = 'f' THEN writeln('You got an F you frickin idiot.')
 ELSE IF (letter = 'd') THEN writeln('You got a d. You need to lock in.')
 ELSE IF (letter = 'c') THEN writeln('You got a c. At least you passed.')
 ELSE IF (letter = 'b') THEN writeln('You got a b. Your starting to get it but try one more time.')
 ELSE IF (letter = 'a') THEN writeln('You got a a. You did it!')
 END;

BEGIN
REPEAT
 Writeln('Enter your grade');
 Read(grade);
 IF (grade > 100) OR (grade < 1) THEN Writeln('Please enter a number between 1-100')
 UNTIL (grade >= 0) AND (grade <= 100);

 class := ClassifyGrade(grade);
 PrintGrade(class);
 Read(grade);
END.
