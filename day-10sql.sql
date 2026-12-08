use da9;
select department,avg(marks) as avg_marks from students where age>20 
group by department having avg_marks>70 order by avg_marks desc;
select*from students;
select city,count(*) as students_each_city from students where marks>70 group by city 
having students_each_city>1 order by city asc; 
select department , sum(marks) as total_marks from students where city in ('hyderabad','pune')
group by department having total_marks>100 order by total_marks asc;
select department,max(marks) as highest_marks from students where department='ece' group by department having highest_marks>70
order by highest_marks asc;
select department,avg(age) as avg_age from students where city is not null 
group by department having avg_age>20 order by name asc;
select city,count(*) as total_students from students where marks>70
group by city having total_students>1 order by total_students asc;
select department,sum(marks) as total_marks from students where city in ('hyderabad','pune')
group by department having total_marks>100 order by total_marks asc;
select city, max(marks) as highest_marks from students where department='ece'
group by city having highest_marks>70 order by highest_marks asc;
select department,avg(age) as avg_age from students where city is not null
group by department having avg_age>20 order by avg_age asc;
select*from students;


