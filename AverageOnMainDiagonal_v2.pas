program AverageOnMainDiagonal_Random;

var
  a: array[1..5, 1..5] of integer;
  n, i, j, sum, count: integer;
  avg: real;

begin
  randomize;
  n := 5;
  writeln('Згенерована матриця ', n, 'x', n, ' (діапазон від -100 до 100):');

  for i := 1 to n do
  begin
    for j := 1 to n do
    begin
      a[i, j] := random(201) - 100; // діапазон [-100..100]
      write(a[i, j]:5);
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

  if count > 0 then
  begin
    avg := sum / count;
    writeln('Середнє арифметичне елементів на головній діагоналі: ', avg:0:2);
  end
  else
    writeln('Немає елементів на головній діагоналі.');
end.
