CREATE DATABASE leave_db;
USE leave_db;

CREATE TABLE employees (
  emp_id INT PRIMARY KEY,
  name VARCHAR(50),
  department VARCHAR(50)
);

CREATE TABLE leave_requests (
  request_id INT PRIMARY KEY,
  emp_id INT,
  start_date DATE,
  end_date DATE,
  status VARCHAR(20),
  FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);
