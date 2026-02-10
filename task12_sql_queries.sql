create database task12_sql_queries;
use task12_sql_queries;
CREATE TABLE employees (
    emp_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    age INT CHECK (age >= 18 AND age <= 60),
    salary DECIMAL(10,2) CHECK (salary > 0),
    department VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
desc employees;
INSERT INTO employees (emp_name, email, age, salary, department)
VALUES ('Rahul', 'rahul@gmail.com', 25, 50000, 'IT');
select * from employees;
INSERT INTO employees (emp_name, email, age, salary, department)
VALUES ('Amit', 'amit@gmail.com', 16, 30000, 'HR');
select * from employees;
INSERT INTO employees (emp_name, email, age, salary, department)
VALUES ('Rohit', 'rohit@gmail.com', 30, 40000, 'Finance');
INSERT INTO employees (emp_name, email, age, salary, department)
VALUES ('Test', 'test@gmail.com', 28, -1000, 'IT');
desc employees;
ALTER TABLE employees DROP INDEX email;
desc employees;