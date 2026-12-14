/* Simulated rows with the same variable names as new.analysis' inputs (c1 = number of smokers in the family). */
data sim;
  call streaminit(2021);
  do i = 1 to 90;
    r = rand('uniform');
    if r < 0.30 then c1 = 0;
    else if r < 0.45 then c1 = 991;
    else c1 = ceil(rand('uniform')*10);
    output;
  end;
  drop r;
run;

proc sql;
  title 'As written: c1 in (1-10)';
  select case when c1 in (991, 0) then 0
              when c1 in (1-10) then 1
              else . end as famsmoker, count(*) as n
  from sim group by calculated famsmoker;

  title 'With a range: 1<=c1<=10';
  select case when c1 in (991, 0) then 0
              when 1<=c1<=10 then 1
              else . end as famsmoker, count(*) as n
  from sim group by calculated famsmoker;
quit;
