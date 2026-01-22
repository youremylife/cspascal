PROGRAM graphics;
USES Graph;
VAR
 gd, gm : INTEGER;
 BEGIN
 gd:= Detect;
 InitGraph(gd, gm, 'C:\TPWDB\BGI');

 SetColor(8);
 Rectangle(400, 400, 100, 85);

  SetColor(6);
 Rectangle(300, 400, 200, 250);

  SetColor(6);
  line(250, 20, 400, 85);

  SetColor(6);
  line(250, 20, 100, 85);

   SetColor(5);
 Rectangle(300, 200, 200, 100);

  SetColor(7);
  line(250, 100, 250, 200);

   SetColor(7);
  line(300, 150, 200, 150);

 Readln(gd);
 CloseGraph;
 END.
