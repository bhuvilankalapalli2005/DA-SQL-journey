use da9;
create table tab1(numid int);
create table tab2(numid int);
insert into tab1 values(10),(11),(12),(13);
insert into tab2 values(11),(12),(14),(15);
select*from tab1;
select*from tab2;

-- inner join ---->matched records
select*from tab1 inner join tab2
on tab1.numid=tab2.numid;

-- left join--->full left table+right table common records
select*from tab1 left join tab2 
on tab1.numid=tab2.numid;

-- right join --->full right table + common records from left table
select*from tab1 right join tab2
on tab1.numid=tab2.numid;

-- full join ---- left join union right join
select*from tab1 left join tab2 
on tab1.numid=tab2.numid
union
select*from tab1 right join tab2
on tab1.numid=tab2.numid;

-- cross join
select*from tab1 cross join tab2;


-- set opeartors
-- union
select numid from tab1 
union
select numid from tab2;

-- union all
select numid from tab1
union all
select numid from tab2;

-- intersect
select numid from tab1
intersect 
select numid from tab2;

-- expect or minus
select numid from tab1
except
select numid from tab2;

