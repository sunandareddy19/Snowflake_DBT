CREATE DATABASE HR1;
USE HR1;
CREATE TABLE regions (
    region_id INT PRIMARY KEY,
    region_name VARCHAR(50)
);
INSERT INTO regions VALUES
(1,'Asia'),
(2,'Europe'),
(3,'North America'),
(4,'South America'),
(5,'Africa'),
(6,'Australia'),
(7,'Central Asia'),
(8,'East Asia'),
(9,'South Asia'),
(10,'West Asia'),
(11,'Eastern Europe'),
(12,'Western Europe'),
(13,'Northern Europe'),
(14,'Southern Europe'),
(15,'Central America'),
(16,'Caribbean'),
(17,'North Africa'),
(18,'East Africa'),
(19,'West Africa'),
(20,'Southern Africa');
SELECT * FROM REGIONS;

CREATE TABLE countries (
    country_id CHAR(2) PRIMARY KEY,
    country_name VARCHAR(50),
    region_id INT,
    FOREIGN KEY (region_id)
    REFERENCES regions(region_id)
);
INSERT INTO countries VALUES
('IN','India',1),
('US','United States',3),
('UK','United Kingdom',2),
('FR','France',2),
('DE','Germany',2),
('JP','Japan',8),
('CN','China',8),
('AU','Australia',6),
('CA','Canada',3),
('BR','Brazil',4),
('ZA','South Africa',20),
('SG','Singapore',1),
('AE','UAE',10),
('IT','Italy',14),
('ES','Spain',14),
('KR','South Korea',8),
('RU','Russia',11),
('MX','Mexico',15),
('EG','Egypt',17),
('NZ','New Zealand',6);
SELECT * FROM COUNTRIES;

CREATE TABLE locations (
    location_id INT PRIMARY KEY,
    street_address VARCHAR(100),
    postal_code VARCHAR(20),
    city VARCHAR(50),
    state_province VARCHAR(50),
    country_id CHAR(2),
    FOREIGN KEY (country_id)
    REFERENCES countries(country_id)
);
INSERT INTO locations VALUES
(1,'MG Road','560001','Bangalore','Karnataka','IN'),
(2,'Park Street','700016','Kolkata','West Bengal','IN'),
(3,'Anna Salai','600002','Chennai','Tamil Nadu','IN'),
(4,'Connaught Place','110001','Delhi','Delhi','IN'),
(5,'Bandra Road','400050','Mumbai','Maharashtra','IN'),
(6,'Wall Street','10005','New York','New York','US'),
(7,'Market Street','94103','San Francisco','California','US'),
(8,'Oxford Street','W1D 1BS','London','England','UK'),
(9,'Champs Elysees','75008','Paris','Ile-de-France','FR'),
(10,'Alexanderplatz','10178','Berlin','Berlin','DE'),
(11,'Shinjuku Street','1600022','Tokyo','Tokyo','JP'),
(12,'Nanjing Road','200001','Shanghai','Shanghai','CN'),
(13,'George Street','2000','Sydney','NSW','AU'),
(14,'King Street','M5V 1M1','Toronto','Ontario','CA'),
(15,'Paulista Avenue','01310','Sao Paulo','Sao Paulo','BR'),
(16,'Main Road','8001','Cape Town','Western Cape','ZA'),
(17,'Orchard Road','238823','Singapore','Singapore','SG'),
(18,'Sheikh Zayed Road','00000','Dubai','Dubai','AE'),
(19,'Roma Street','00184','Rome','Lazio','IT'),
(20,'Gran Via','28013','Madrid','Madrid','ES');
SELECT * FROM LOCATIONS;

CREATE TABLE jobs (
    job_id INT PRIMARY KEY,
    job_title VARCHAR(50),
    min_salary DECIMAL(10,2),
    max_salary DECIMAL(10,2)
);
INSERT INTO jobs VALUES
(1,'Software Developer',30000,80000),
(2,'Data Analyst',25000,70000),
(3,'HR Manager',35000,90000),
(4,'Accountant',20000,60000),
(5,'Project Manager',40000,100000),
(6,'Database Administrator',35000,85000),
(7,'Web Developer',25000,65000),
(8,'Business Analyst',30000,75000),
(9,'System Engineer',30000,80000),
(10,'Sales Executive',20000,50000),
(11,'Marketing Manager',35000,85000),
(12,'Network Engineer',30000,75000),
(13,'Data Scientist',40000,100000),
(14,'Software Tester',25000,60000),
(15,'Technical Support',18000,45000),
(16,'Finance Manager',40000,95000),
(17,'Team Leader',35000,80000),
(18,'Cloud Engineer',40000,95000),
(19,'Cyber Security Analyst',35000,90000),
(20,'Operations Manager',35000,85000);
SELECT * FROM JOBS;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50),
    location_id INT,
    FOREIGN KEY (location_id)
    REFERENCES locations(location_id)
);
INSERT INTO departments VALUES
(1,'IT',1),
(2,'HR',2),
(3,'Finance',3),
(4,'Marketing',4),
(5,'Sales',5),
(6,'Development',6),
(7,'Testing',7),
(8,'Administration',8),
(9,'Research',9),
(10,'Support',10),
(11,'Networking',11),
(12,'Security',12),
(13,'Analytics',13),
(14,'Operations',14),
(15,'Cloud Computing',15),
(16,'Training',16),
(17,'Quality Assurance',17),
(18,'Business Intelligence',18),
(19,'Customer Service',19),
(20,'Management',20);
SELECT * FROM DEPARTMENTS;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone_number VARCHAR(20),
    hire_date DATE,
    job_id INT,
    salary DECIMAL(10,2),
    manager_id INT,
    department_id INT,

    FOREIGN KEY (job_id)
    REFERENCES jobs(job_id),

    FOREIGN KEY (manager_id)
    REFERENCES employees(employee_id),

    FOREIGN KEY (department_id)
    REFERENCES departments(department_id)
);
INSERT INTO employees VALUES
(1,'Rahul','Sharma','rahul@gmail.com','9876500001','2022-01-10',1,60000,NULL,1),
(2,'Priya','Kumar','priya@gmail.com','9876500002','2022-02-15',3,70000,NULL,2),
(3,'Amit','Verma','amit@gmail.com','9876500003','2022-03-20',2,45000,NULL,3),
(4,'Sneha','Reddy','sneha@gmail.com','9876500004','2022-04-12',4,35000,NULL,4),
(5,'Arjun','Patel','arjun@gmail.com','9876500005','2022-05-18',5,85000,NULL,5),
(6,'Divya','Rao','divya@gmail.com','9876500006','2022-06-25',6,65000,NULL,6),
(7,'Kiran','Das','kiran@gmail.com','9876500007','2022-07-14',7,40000,NULL,7),
(8,'Ananya','Singh','ananya@gmail.com','9876500008','2022-08-09',8,55000,NULL,8),
(9,'Vikram','Gupta','vikram@gmail.com','9876500009','2022-09-11',9,60000,NULL,9),
(10,'Meena','Nair','meena@gmail.com','9876500010','2022-10-17',10,30000,NULL,10),
(11,'Rohit','Mishra','rohit@gmail.com','9876500011','2023-01-05',11,75000,NULL,11),
(12,'Pooja','Shetty','pooja@gmail.com','9876500012','2023-02-08',12,55000,NULL,12),
(13,'Sanjay','Rao','sanjay@gmail.com','9876500013','2023-03-13',13,90000,NULL,13),
(14,'Neha','Joshi','neha@gmail.com','9876500014','2023-04-19',14,42000,NULL,14),
(15,'Manoj','Kumar','manoj@gmail.com','9876500015','2023-05-21',15,28000,NULL,15),
(16,'Swathi','Reddy','swathi@gmail.com','9876500016','2023-06-16',16,80000,NULL,16),
(17,'Ajay','Mehta','ajay@gmail.com','9876500017','2023-07-23',17,65000,NULL,17),
(18,'Kavya','Rao','kavya@gmail.com','9876500018','2023-08-14',18,85000,NULL,18),
(19,'Nikhil','Shah','nikhil@gmail.com','9876500019','2023-09-10',19,70000,NULL,19),
(20,'Lakshmi','Devi','lakshmi@gmail.com','9876500020','2023-10-05',20,75000,NULL,20);
SELECT * FROM EMPLOYEES;

CREATE TABLE dependents (
    dependent_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    relationship VARCHAR(30),
    employee_id INT,

    FOREIGN KEY (employee_id)
    REFERENCES employees(employee_id)
);
INSERT INTO dependents VALUES
(1,'Aarav','Sharma','Son',1),
(2,'Anaya','Sharma','Daughter',1),
(3,'Riya','Kumar','Daughter',2),
(4,'Aditya','Kumar','Son',2),
(5,'Aman','Verma','Son',3),
(6,'Diya','Reddy','Daughter',4),
(7,'Ishaan','Patel','Son',5),
(8,'Meera','Rao','Daughter',6),
(9,'Kabir','Das','Son',7),
(10,'Tara','Singh','Daughter',8),
(11,'Arnav','Gupta','Son',9),
(12,'Anika','Nair','Daughter',10),
(13,'Vihaan','Mishra','Son',11),
(14,'Saanvi','Shetty','Daughter',12),
(15,'Reyansh','Rao','Son',13),
(16,'Myra','Joshi','Daughter',14),
(17,'Aarohi','Kumar','Daughter',15),
(18,'Vivaan','Reddy','Son',16),
(19,'Ira','Mehta','Daughter',17),
(20,'Advait','Rao','Son',18);
SELECT * FROM DEPENDENTS;

UPDATE employees
SET manager_id = CASE
    WHEN employee_id BETWEEN 2 AND 5 THEN 1
    WHEN employee_id BETWEEN 6 AND 10 THEN 2
    WHEN employee_id BETWEEN 11 AND 15 THEN 5
    WHEN employee_id BETWEEN 16 AND 20 THEN 10
    ELSE NULL
END;
SELECT * FROM EMPLOYEES;

SELECT 'regions' AS table_name, COUNT(*) AS total_records
FROM regions

UNION ALL

SELECT 'countries', COUNT(*) FROM countries

UNION ALL

SELECT 'locations', COUNT(*) FROM locations

UNION ALL

SELECT 'jobs', COUNT(*) FROM jobs

UNION ALL

SELECT 'departments', COUNT(*) FROM departments

UNION ALL

SELECT 'employees', COUNT(*) FROM employees

UNION ALL

SELECT 'dependents', COUNT(*) FROM dependents;

SELECT e.first_name, e.last_name, j.job_title
FROM employees e
JOIN jobs j
ON e.job_id = j.job_id;

SELECT e.first_name, e.last_name,
d.department_name
FROM employees e
JOIN departments d
ON e.department_id = d.department_id;

SELECT * FROM employees
WHERE salary > 50000;

SELECT e.first_name AS employee,
       d.first_name AS dependent,
       d.relationship
FROM employees e
JOIN dependents d
ON e.employee_id = d.employee_id;

SELECT e.first_name AS employee,
       m.first_name AS manager
FROM employees e
LEFT JOIN employees m
ON e.manager_id = m.employee_id;

SELECT MAX(salary)
FROM employees;

SELECT AVG(salary)
FROM employees;

SELECT department_id, COUNT(*) AS total_employees
FROM employees
GROUP BY department_id;

SELECT c.country_name, r.region_name
FROM countries c
JOIN regions r
ON c.region_id = r.region_id;

SELECT * FROM employees
WHERE salary BETWEEN 30000 AND 70000;