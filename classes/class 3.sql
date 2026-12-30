SELECT * FROM EMPLOYEES;
select employee_id,first_name,email,salary,department_id from employees;
select employee_id,first_name,email,salary,department_id from employees order by salary asc;
select employee_id,first_name,email,salary,department_id from employees order by department_id desc;
select employee_id,first_name,email,salary,department_id from employees order by 4,5; -- 4,5 are column numbers
select employee_id,first_name,email,salary,department_id from employees order by first_name asc; -- alphabetical order
select employee_id,first_name,email,salary,department_id from employees order by first_name desc;
select top 5 employee_id,first_name,email,salary,department_id from employees order by salary asc ;
select top 5 employee_id,first_name,email,salary,department_id from employees order by salary desc;
select top 5 * from SNOWFLAKE_SAMPLE_DATA.TPCH_SF1000.ORDERS;
select * from SNOWFLAKE_SAMPLE_DATA.TPCH_SF1000.ORDERS limit 10;
select * from employees;
select * from employees where employee_id=105
                                    or 
                              employee_id=203;

select * from employees where employee_id in(105,178,200,202,205);
select * from employees where employee_id in(105,178,200,202,205) and salary >= 8000 and department_id=11;
select * from employees where salary >= 10000 and salary <=15000;
select * from employees where salary between 10000 and 15000;
select * from employees;
select * from employees where first_name like 'S%';                
select * from employees where first_name like 'Sh%';    
select * from employees where first_name like 'S%__%n';          
select * from employees where first_name like 'M%__%l';          
select salary from employees;
select max(salary) from employees;
select min(salary) from employees;
select avg(salary)from employees;
select sum(salary)from employees;
select count(salary)from employees;

---------------------OR-------------------

select max(salary),min(salary),sum(salary),avg(salary),count(salary) from employees;
select max(salary) as max_sal,min(salary) as min_sal,sum(salary) as sum_sal,avg(salary) as avg_sal ,count(salary) as cnt from employees;    --------alias names---------
select * from employees;
select first_name,upper(first_name),last_name,upper(last_name) from employees;
select first_name,lower(first_name),last_name,lower(last_name) from employees;
SELECT first_name, LENGTH(first_name) FROM employees;
SELECT CONCAT(first_name, ' ', last_name) as emp_name FROM employees;
select current_date();
select current_timestamp();
select year(current_timestamp());
select day(current_timestamp());
select month(current_timestamp());
select * from employees;
SELECT first_name,last_name, YEAR(hire_date)FROM employees;
SELECT first_name,last_name, month(hire_date)FROM employees;
SELECT first_name,last_name, day(hire_date)FROM employees;
SELECT first_name,last_name, dayname(hire_date)FROM employees;
SELECT first_name,last_name, monthname(hire_date)FROM employees;
SELECT first_name,last_name, dayofweek(hire_date)FROM employees;
SELECT first_name,last_name, DAYOFYEAR(hire_date)FROM employees;
SELECT first_name,last_name, week(hire_date)FROM employees;
SELECT first_name,last_name, quarter(hire_date)FROM employees;
SELECT
    FIRST_NAME,
    LAST_NAME,
    DATEDIFF(DAY, HIRE_DATE, CURRENT_DATE()) AS WORKING_DAYS
FROM EMPLOYEES;
SELECT
    first_name,
    TO_CHAR(hire_date, 'DD-MM-YYYY') AS formatted_date
FROM employees;






