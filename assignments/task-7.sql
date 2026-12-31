--1) Display the details of all employees.
select * from employees;
--2) Display the department information from department table.
select * from departments;
--3) Display the name and job for all the employees.
SELECT e.first_name,e.last_name,j.job_title
FROM employees e JOIN jobs j ON e.job_id = j.job_id;
--4) Display the name and salary for all the employees.
SELECT first_name,last_name,salary FROM employees;
--5) Display the employee number and total salary for all the employees.
SELECT employee_id,salary FROM employees;
--6) Display the employee name and annual salary for all employees.
SELECT first_name,last_name,salary * 12 AS annual_salary FROM employees;
--7) Display the names of all employees who are working in department number 10.
SELECT first_name,last_name FROM employees WHERE department_id = 10;
--8) Display the names of all employees who are working as clerks and drawing a salary more than 3000.
SELECT e.first_name,e.last_name,j.job_title,e.salary FROM employees e
JOIN jobs j ON e.job_id = j.job_id WHERE UPPER(j.job_title) LIKE '%CLERK%' AND e.salary > 3000;
--9) Display the employee number and name of employees who earn commission.
--10) Display the employee number and name of employees who do not earn any commission.
-- THERE IS NO COMMISSION COLUMN IN EMPLOYEES TABLE SO 9,10 ARE NOT POSSIBLE TO DO DIRECTLY
--11) Display the names of employees who are working as clerks, salesmen or analysts and drawing a salary more than 3000.
SELECT e.first_name,e.last_name,j.job_title,e.salary
FROM employees e JOIN jobs j ON e.job_id = j.job_id
WHERE UPPER(j.job_title) IN('CLERK', 'SALESMAN', 'ANALYST')AND e.salary > 3000;
--12) Display the names of employees who have been working in the company for the past 5 years.
SELECT first_name,last_name,hire_date FROM employees
WHERE hire_date <= DATEADD(YEAR, -5, CURRENT_DATE());
--13) Display the list of employees who joined the company before 30-JUN-90 or after 31-DEC-90.
SELECT * FROM employees
WHERE hire_date < DATE '1990-06-30' OR hire_date > DATE '1990-12-31';
--14) Display the current date.
SELECT CURRENT_DATE();
--15) Display the list of all users in your database (using catalog information).
SELECT * FROM SNOWFLAKE.ACCOUNT_USAGE.USERS;
--16) Display the names of all tables from the current user/schema.
SELECT TABLE_NAME FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = CURRENT_SCHEMA() AND TABLE_TYPE = 'BASE TABLE';
--17) Display the name of the current user.
SELECT CURRENT_USER();
--18) Display the names of employees working in department number 10, 20, 40 or employees working as clerks, salesmen or analysts.
SELECT e.first_name,e.last_name,e.department_id,j.job_title
FROM employees e JOIN jobs j ON e.job_id = j.job_id
WHERE e.department_id IN (10, 20, 40) OR UPPER(j.job_title) IN('CLERK', 'SALESMAN', 'ANALYST');
--19) Display the names of employees whose name starts with alphabet S.
SELECT first_name,last_name FROM employees WHERE UPPER(first_name) LIKE 'S%';
--20) Display the employee names for employees whose name ends with alphabet S.
SELECT first_name,last_name FROM employees WHERE UPPER(first_name) LIKE '%S';
--21) Display the names of employees whose names have the second alphabet A.
SELECT first_name FROM employees WHERE UPPER(first_name) LIKE '_A%';
--22) Select the names of employees whose names are exactly five characters in length.
SELECT first_name FROM employees WHERE LENGTH(first_name) = 5;
--23) Display the names of employees who are not working as managers.
SELECT DISTINCT  e.first_name,e.last_name,j.job_title FROM employees e
JOIN jobs j ON e.job_id = j.job_id WHERE UPPER(j.job_title) NOT LIKE '%MANAGER%';
--24) Display the names of employees who are not working as salesmen, clerks or analysts.
SELECT DISTINCT e.first_name,e.last_name,j.job_title FROM employees e
JOIN jobs j ON e.job_id = j.job_id WHERE UPPER(j.job_title) NOT IN('SALESMAN', 'CLERK', 'ANALYST');
--25) Display all rows from the employees table. The system should wait after every screen full of information.
SELECT * FROM EMPLOYEES;
--26) Display the total number of employees working in the company.
SELECT COUNT(*) AS total_employees FROM employees;
--27) Display the total salary being paid to all employees.
SELECT SUM(salary) AS total_salary FROM employees;
--28)Display the maximum salary from employees table.
SELECT MAX(salary) AS maximum_salary FROM employees;
--29) Display the minimum salary from employees table.
SELECT MIN(salary) AS minimum_salary FROM employees;
--30) Display the average salary from employees table.
SELECT AVG(salary) AS average_salary FROM employees;
--31) Display the maximum salary being paid to clerks.
SELECT MAX(e.salary) AS maximum_salary FROM employees e
JOIN jobs j ON e.job_id = j.job_id WHERE UPPER(j.job_title) = 'CLERK';
--32) Display the maximum salary being paid to department number 20.
SELECT MAX(salary) AS maximum_salary FROM employees WHERE department_id = 20;
--33) Display the minimum salary being paid to any salesman.
SELECT MIN(e.salary) AS minimum_salary FROM employees e
JOIN jobs j ON e.job_id = j.job_id WHERE UPPER(j.job_title) = 'SALESMAN';
--34) Display the average salary drawn by managers.
SELECT AVG(e.salary) AS average_salary FROM employees e
JOIN jobs j ON e.job_id = j.job_id WHERE UPPER(j.job_title) LIKE '%MANAGER%';
--35) Display the total salary drawn by analysts working in department number 40.
SELECT SUM(e.salary) AS total_salary FROM employees e JOIN jobs j ON e.job_id = j.job_id 
WHERE UPPER(j.job_title) = 'ANALYST'AND e.department_id = 40;
--36) Display the names of employees in order of salary. The employee earning the lowest salary should appear first.
SELECT first_name,last_name,salary
FROM employees ORDER BY salary ASC;
--37) Display the names of employees in descending order of salary.
SELECT first_name,last_name,salary
FROM employees ORDER BY salary DESC;
--38) Display the names of employees in order of employee name.
SELECT first_name,last_name
FROM employees ORDER BY first_name ASC;
--39) Display employee number, employee name, department number and salary. Sort first by name, within name by department number and within department by salary.
SELECT employee_id,first_name,last_name,department_id,salary
FROM employees ORDER BY first_name ASC,department_id ASC,salary ASC;
--40) Display the name of the employee along with annual salary. The employee earning the highest annual salary should appear first.
SELECT first_name,last_name,salary * 12 AS annual_salary
FROM employees ORDER BY annual_salary DESC;
--41) Display name, salary, HRA, PF, DA and total salary for each employee. HRA is 15%, DA is 10%, PF is 5%. Total salary = salary + HRA + DA - PF.
SELECT first_name,last_name,salary,
    salary * 0.15 AS HRA,
    salary * 0.05 AS PF,
    salary * 0.10 AS DA,
    (salary + salary * 0.15 + salary * 0.10 - salary * 0.05) AS total_salary
FROM employees ORDER BY total_salary DESC;
--42) Display department numbers and total number of employees working in each department.
SELECT department_id,COUNT(*) AS total_employees FROM employees GROUP BY department_id;
--43) Display the various jobs and total number of employees within each job group.
SELECT j.job_title,COUNT(*) AS total_employees FROM employees e
JOIN jobs j ON e.job_id = j.job_id GROUP BY j.job_title;
--44) Display the department numbers and total salary for each department.
SELECT department_id,SUM(salary) AS total_salary FROM employees GROUP BY department_id;
--45) Display the department numbers and maximum salary for each department.
SELECT department_id,MAX(salary) AS maximum_salary
FROM employees GROUP BY department_id;
--46) Display the various jobs and total salary for each job.
SELECT j.job_title,SUM(e.salary) AS total_salary FROM employees e
JOIN jobs j ON e.job_id = j.job_id GROUP BY j.job_title;
--47) Display the various jobs and total salary for each job.
SELECT j.job_title,SUM(e.salary) AS total_salary FROM employees e
JOIN jobs j ON e.job_id = j.job_id GROUP BY j.job_title ORDER BY total_salary DESC;
--48) Display the department numbers with more than three employees in each department.
SELECT department_id,COUNT(*) AS total_employees FROM employees
GROUP BY department_id HAVING COUNT(*) > 3;
--49) Display the various jobs along with total salary for each job where total salary is greater than 40000.
SELECT j.job_title,SUM(e.salary) AS total_salary FROM employees e
JOIN jobs j ON e.job_id = j.job_id GROUP BY j.job_title HAVING SUM(e.salary) > 40000;
--50) Display the various jobs along with total number of employees in each job. The output should contain only those jobs with more than three employees.
SELECT j.job_title,COUNT(*) AS total_employees FROM employees e
JOIN jobs j ON e.job_id = j.job_id GROUP BY j.job_title HAVING COUNT(*) > 3;
--51) Display the name of the employee who earns the highest salary.
SELECT first_name,last_name,salary FROM employees
WHERE salary = (SELECT MAX(salary)FROM employees);
--52) Display the employee number and name of employees working as clerks and earning the highest salary among clerks.
SELECT e.employee_id,e.first_name,e.last_name,e.salary FROM employees e
JOIN jobs j ON e.job_id = j.job_id WHERE UPPER(j.job_title) = 'CLERK'
AND e.salary = (SELECT MAX(e2.salary)FROM employees e2
JOIN jobs j2 ON e2.job_id = j2.job_id WHERE UPPER(j2.job_title) = 'CLERK');
--53) Display the names of salesmen who earn a salary more than the highest salary of any clerk.
SELECT e.first_name,e.last_name,e.salary FROM employees e
JOIN jobs j ON e.job_id = j.job_id WHERE UPPER(j.job_title) = 'SALESMAN'
AND e.salary > (SELECT MAX(e2.salary)FROM employees e2 JOIN jobs j2
ON e2.job_id = j2.job_id WHERE UPPER(j2.job_title) = 'CLERK');
--54) Display the names of president who earn a salary more than the lowest salary of any accountant.
SELECT DISTINCT e.first_name,e.last_name,e.salary FROM employees e
JOIN jobs j ON e.job_id = j.job_id WHERE UPPER(j.job_title) = 'PRESIDENT'
AND e.salary > (SELECT MIN(e2.salary)FROM employees e2 JOIN jobs j2
ON e2.job_id = j2.job_id WHERE UPPER(j2.job_title) = 'ACCOUNTANT');
-----54A) Display the names of employees who earn a salary more than that of Jones or a salary greater than that of Scott.
SELECT first_name,last_name,salary FROM employees
WHERE salary > (SELECT MAX(salary)FROM employees WHERE UPPER(last_name) = 'JONES')
OR salary > (SELECT MAX(salary)FROM employees WHERE UPPER(last_name) = 'SCOTT');
--55) Display the names of employees who earn the highest salary in their respective departments.
SELECT e.first_name,e.last_name, e.department_id,e.salary FROM employees e
WHERE e.salary = (SELECT MAX(e2.salary)FROM employees e2 WHERE e2.department_id = e.department_id);
--56) Display the names of employees who earn the highest salaries in their respective job groups.
SELECT e.first_name,e.last_name,j.job_title,e.salary FROM employees e JOIN jobs j ON e.job_id = j.job_id WHERE e.salary = (SELECT MAX(e2.salary)FROM employees e2 WHERE e2.job_id = e.job_id);
--57) Display the names of employees who are working in the accounting department.
SELECT DISTINCT e.first_name,e.last_name,d.department_name FROM employees e
JOIN departments d ON e.department_id = d.department_id WHERE UPPER(d.department_name) = 'ACCOUNTING';
--58) Display the names of employees who are working in Chicago.
SELECT e.first_name,e.last_name,l.city FROM employees e JOIN departments d
ON e.department_id = d.department_id JOIN locations l
ON d.location_id = l.location_id WHERE UPPER(l.city) = 'CHICAGO';
--59) Display the job groups having total salary greater than the maximum salary for managers.
SELECT j.job_title, SUM(e.salary) AS total_salary FROM employees e JOIN jobs j ON e.job_id = j.job_id
GROUP BY j.job_title HAVING SUM(e.salary) > (SELECT MAX(e2.salary)
FROM employees e2 JOIN jobs j2 ON e2.job_id = j2.job_id WHERE UPPER(j2.job_title) LIKE '%MANAGER%');
--60) Display the names of employees from department number 10 with salary greater than that of any employee working in other departments.
SELECT first_name,last_name,salary FROM employees WHERE department_id = 10 AND salary > ANY (
SELECT salary FROM employees WHERE department_id <> 10);
--61) Display the names of employees from department number 10 with salary greater than that of all employees working in other departments.
SELECT first_name,last_name,salary FROM employees
WHERE department_id = 10 AND salary > ALL (SELECT salary FROM employees WHERE department_id <> 10);
--62) Display the names of employees in uppercase.
SELECT UPPER(first_name) AS employee_name FROM employees;
--63) Display the names of employees in lowercase.
SELECT lower(first_name) AS employee_name FROM employees;
--64) Display the names of employees in proper case.
SELECT INITCAP(first_name) AS employee_name FROM employees;
--65) Display the length of your name using an appropriate function.
SELECT LENGTH('P Sunanda') AS name_length;
--66) Display the length of all employee names.
SELECT first_name,LENGTH(first_name) AS name_length FROM employees;
--67) Select the name of the employee concatenated with employee number.
SELECT first_name || ' ' || last_name || ' - ' || employee_id AS employee_details FROM employees;
--68) Extract 2 characters starting from the second character from the string 'Oracle'. The output should be 'ra'.
SELECT SUBSTR('Oracle', 2, 2) AS result;
SELECT SUBSTR('Oracle', 3, 2) AS result;
--69) Find the first occurrence of character 'a' from the string 'Computer Maintenance Corporation'.
SELECT POSITION('a' IN 'Computer Maintenance Corporation') AS character_position;
--70) Replace every occurrence of alphabet A with B in the string 'Allens' using TRANSLATE function.
SELECT TRANSLATE('Allens', 'A', 'B') AS result;
--71) Display information from employees table. Wherever the job title contains manager, it should be displayed as boss using REPLACE function.
SELECT DISTINCT e.employee_id,e.first_name,e.last_name,
    REPLACE(j.job_title,'Manager','Boss') AS job_title
FROM employees e JOIN jobs j ON e.job_id = j.job_id;
--72) Display employee number, employee name and department number. Instead of displaying department numbers, display the related department name using DECODE function.
SELECT employee_id,first_name,department_id,
    DECODE(
        department_id,
        10, 'Administration',
        20, 'Marketing',
        30, 'Purchasing',
        40, 'Human Resources',
        'Other Department'
    ) AS department_name FROM employees;
--73) Display your age in days.
SELECT DATEDIFF(DAY,DATE '2003-06-19',CURRENT_DATE()) AS age_in_days;
--74) Display your age in months.
SELECT DATEDIFF( MONTH,DATE '2003-06-19',CURRENT_DATE()) AS age_in_months;
--75) Display the current date as 15th August Friday Nineteen Ninety Seven.
SELECT '15th August Friday Nineteen Ninety Seven'AS formatted_date;
--76) Display the following output for each row from employees table: Scott has joined the company on Wednesday 13th August Nineteen Ninety.
SELECT first_name || ' has joined the company on ' || TO_CHAR(hire_date, 'DY DD MON YYYY') AS employee_details FROM employees;
--77) Find the date for the nearest Saturday after the current date.
SELECT NEXT_DAY(CURRENT_DATE(),'SATURDAY') AS next_saturday;
--78) Display the current time.
SELECT CURRENT_TIME();
--79) Display the date three months before the current date.
SELECT DATEADD( MONTH,-3,CURRENT_DATE()) AS previous_date;
--80) Display the common jobs from department number 10 and 20.
SELECT j.job_title FROM employees e JOIN jobs j
ON e.job_id = j.job_id WHERE e.department_id = 10
INTERSECT
SELECT j.job_title FROM employees e JOIN jobs j
ON e.job_id = j.job_id WHERE e.department_id = 20;
--81) Display the jobs found in department 10 and 20. Eliminate duplicate jobs.
SELECT j.job_title FROM employees e JOIN jobs j
ON e.job_id = j.job_id WHERE e.department_id = 10
UNION
SELECT j.job_title FROM employees e JOIN jobs j
ON e.job_id = j.job_id WHERE e.department_id = 20;
--82) Display the jobs which are unique to department 10.
SELECT j.job_title FROM employees e JOIN jobs j
ON e.job_id = j.job_id WHERE e.department_id = 10
MINUS
SELECT j.job_title FROM employees e JOIN jobs j
ON e.job_id = j.job_id WHERE e.department_id = 20;
--84) Display the details of employees who are in the sales department and whose grade is 3.
SELECT e.*,d.department_name FROM employees e
JOIN departments d ON e.department_id = d.department_id WHERE UPPER(d.department_name) = 'SALES';
--85) Display managers' names and employees who are not managers.
--i) Display the managers' names.
SELECT DISTINCT m.employee_id,m.first_name,m.last_name FROM employees e
JOIN employees m ON e.manager_id = m.employee_id;
--ii) Display employees who are not managers.
SELECT e.employee_id,e.first_name,e.last_name FROM employees e
WHERE NOT EXISTS (SELECT 1 FROM employees x WHERE x.manager_id = e.employee_id);
--86) Display employees whose names contain not less than 4 characters.
SELECT first_name,last_name FROM employees WHERE LENGTH(first_name) >= 4;
--87) Display departments whose name starts with S while the location name ends with K.
SELECT d.department_name,l.city FROM departments d
JOIN locations l ON d.location_id = l.location_id
WHERE UPPER(d.department_name) LIKE 'S%' AND UPPER(l.city) LIKE '%K';
--88) Display employees whose manager name is JONES.
SELECT e.first_name,e.last_name,m.first_name AS manager_first_name,m.last_name AS manager_last_name FROM employees e
JOIN employees m ON e.manager_id = m.employee_id WHERE UPPER(m.last_name) = 'JONES';
--89) Display employees whose salary is more than 3000 after giving a 20% increment.
SELECT first_name,last_name,salary,salary * 1.20 AS increased_salary FROM employees WHERE salary * 1.20 > 3000;
--90) Display all employees along with their department names.
SELECT e.employee_id,e.first_name,e.last_name,d.department_name FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id;
--91) Display employee names who are working in the Sales department.
SELECT e.first_name,e.last_name FROM employees e JOIN departments d
ON e.department_id = d.department_id WHERE UPPER(d.department_name) = 'SALES';
--92) Display employee name, department name, salary and commission for employees whose salary is between 2000 and 5000 while the location is Seattle.
SELECT e.first_name,e.last_name,d.department_name,e.salary,l.city FROM employees e
JOIN departments d ON e.department_id = d.department_id JOIN locations l
ON d.location_id = l.location_id WHERE e.salary BETWEEN 2000 AND 5000 AND UPPER(l.city) = 'SEATTLE';
--93) Display employees whose salary is greater than their manager's salary.
SELECT e.first_name,e.last_name,e.salary,m.first_name AS manager_name,m.salary AS manager_salary FROM employees e
JOIN employees m ON e.manager_id = m.employee_id WHERE e.salary > m.salary;
--94) Display employees who are working in the same department where their manager is working.
SELECT e.first_name,e.last_name,e.department_id,m.first_name AS manager_name,m.department_id AS manager_department
FROM employees e JOIN employees m ON e.manager_id = m.employee_id WHERE e.department_id = m.department_id;
--95) Display employees who are not working under any manager.
SELECT employee_id,first_name,last_name FROM employees WHERE manager_id IS NULL;
--96) Display grade and employee names for department number 10 or 20, but grade is not 4, and employees joined before 31-DEC-98.
SELECT employee_id,first_name,last_name,department_id,hire_date FROM employees
WHERE department_id IN (10, 20) AND hire_date < DATE '1998-12-31';
--97) Update the salary of each employee by 10% increment who are not eligible for commission.
UPDATE employees SET salary = salary * 1.10;
--98) Select employees who joined the company before 31-DEC-98 while their department location is London or Munich.
SELECT e.employee_id,e.first_name,e.last_name,e.hire_date,l.city FROM employees e
JOIN departments d ON e.department_id = d.department_id JOIN locations l ON d.location_id = l.location_id
WHERE e.hire_date < DATE '1998-12-31' AND UPPER(l.city) IN ('LONDON', 'MUNICH');
--99) Display employee name, job, department and location for all employees who are working as managers.
SELECT DISTINCT e.first_name,e.last_name,j.job_title,d.department_name,l.city FROM employees e
JOIN jobs j ON e.job_id = j.job_id LEFT JOIN departments d ON e.department_id = d.department_id
LEFT JOIN locations l ON d.location_id = l.location_id WHERE UPPER(j.job_title) LIKE '%MANAGER%';
--100) Display employees whose manager name is JONES and also display their manager name.
SELECT e.employee_id,e.first_name,e.last_name, m.first_name AS manager_first_name,m.last_name AS manager_last_name FROM employees e JOIN employees m ON e.manager_id = m.employee_id WHERE UPPER(m.last_name) = 'JONES';