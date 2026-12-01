program AverageOnMainDiagonal_PositiveOnly;

var
  a: array[1..6, 1..6] of integer;
  n, i, j, sum, count, posCount: integer;
  avg: real;

begin
  randomize;
  n := 6;
  posCount := 0;
  writeln('Згенерована матриця ', n, 'x', n, ' (діапазон від -100 до 100):');

  for i := 1 to n do
  begin
    for j := 1 to n do
    begin
      a[i, j] := random(201) - 100;
      write(a[i, j]:5);
      if a[i, j] > 0 then
        posCount := posCount + 1;
    end;
    writeln;
  end;

  sum := 0;
  count := 0;
  for i := 1 to n do
  begin
    sum := sum + a[i, i];
    count := count + 1;
  end;

  avg := sum / count;
  writeln('Кількість додатних елементів у всій матриці: ', posCount);
  writeln('Середнє арифметичне елементів на головній діагоналі: ', avg:0:2);
end.
