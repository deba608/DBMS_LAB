-- Assignment_4 - Question 10
USE assignment4_db;

-- 10. Insert a sample record into DEPARTMENT and EMPLOYEE.
INSERT INTO DEPARTMENT (Dnumber, Dname, Mgrssn, Mgr_start_date, Dlocation)
VALUES (1, 'Research', '12345678', '2024-01-01', 'East Block');

INSERT INTO EMPLOYEE (SSN, Name, Bdate, Address, Sex, Salary, Superssn, Dno, Mobile_number)
VALUES (12345678, 'John Doe', '1990-05-10', '123 Main St', 'M', 50000.00, NULL, 1, 9876543210);

SELECT * FROM DEPARTMENT;
SELECT * FROM EMPLOYEE;
