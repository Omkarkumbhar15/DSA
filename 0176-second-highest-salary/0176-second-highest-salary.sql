# Write your MySQL query statement below
with Secondhigh as (
    select salary, dense_rank() over (order by salary desc ) as rnk from Employee 
)
select  max(salary) as SecondHighestSalary from Secondhigh where rnk =2