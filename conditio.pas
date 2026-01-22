PROGRAM Conditional;
VAR
  num, guess, i : INTEGER;
BEGIN
  Randomize;
  num := Random(10001);



  REPEAT
  Write('Guess an number between 0 and 10000: ');
  Read(guess);

  IF guess < num THEN Writeln('Incorrect, too low')
  ELSE IF guess> num THEN Writeln(' Incorrect, too high')
  ELSE Writeln('Correct. Good Job!');
  UNTIL num=guess;

  Read(guess);
  END.
