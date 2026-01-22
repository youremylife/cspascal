PROGRAM circles;  { Draw 10 circles with random center and random radius on screen }
USES graph;
VAR
  gm, gd, i : INTEGER;
BEGIN
  gd := Detect;
  InitGraph(gd, gm, 'C:\TPWDB\BGI');
  Randomize;

 FOR i :=1 to 6000 DO
  BEGIN
  setcolor(4);
  Rectangle(random(640),random(450),random(60), random(100));

   setcolor(10);
  Rectangle(random(640),random(450),random(60), random(100));
  END;

  Read(i);

  CloseGraph;
END.
