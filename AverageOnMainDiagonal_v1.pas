program AverageOnMainDiagonal;

var
  a: array[1..5, 1..5] of integer;
  n, i, j, sum, count: integer;
  avg: real;

begin
  n := 5;
  writeln('Введіть елементи матриці ', n, 'x', n, ':');
  for i := 1 to n do
    for j := 1 to n do
      read(a[i, j]);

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
