program AverageOnMainDiagonal_MinMaxDiag;

var
  a: array[1..5, 1..5] of integer;
  n, i, j, sum, count, minDiag, maxDiag: integer;
  avg: real;

begin
  randomize;
  n := 5;
  writeln('Згенерована матриця ', n, 'x', n, ' (діапазон від -100 до 100):');

  for i := 1 to n do
  begin
    for j := 1 to n do
    begin
      a[i, j] := random(201) - 100;
      write(a[i, j]:5);
    end;
    writeln;
  end;

  sum := 0;
  count := 0;
  minDiag := a[1, 1];
  maxDiag := a[1, 1];

  for i := 1 to n do
  begin
    sum := sum + a[i, i];
    count := count + 1;
    if a[i, i] < minDiag then
      minDiag := a[i, i];
    if a[i, i] > maxDiag then
      maxDiag := a[i, i];
  end;

  avg := sum / count;
  writeln('Мінімальний елемент на головній діагоналі: ', minDiag);
  writeln('Максимальний елемент на головній діагоналі: ', maxDiag);
  writeln('Середнє арифметичне елементів на головній діагоналі: ', avg:0:2);
end.
