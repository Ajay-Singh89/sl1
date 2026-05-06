-- Run these first
CREATE TABLE employees (
    emp_id NUMBER PRIMARY KEY,
    emp_name VARCHAR2(30),
    department VARCHAR2(20),
    salary NUMBER
);

INSERT INTO employees VALUES (1, 'Riya', 'HR', 30000);
INSERT INTO employees VALUES (2, 'Arjun', 'IT', 45000);
INSERT INTO employees VALUES (3, 'Meena', 'Finance', 40000);
INSERT INTO employees VALUES (4, 'Kiran', 'IT', 50000);
INSERT INTO employees VALUES (5, 'Rohit', 'Sales', 35000);

COMMIT;

/*implicit*/
SET SERVEROUTPUT ON;
DECLARE
    v_count NUMBER;
BEGIN
    UPDATE employees SET salary = salary + 1000 WHERE department = 'IT';
    v_count := SQL%ROWCOUNT;  -- Implicit cursor attribute
    DBMS_OUTPUT.PUT_LINE(v_count || ' rows updated using Implicit Cursor.');
END;
/

/*explicit*/
SET SERVEROUTPUT ON;
DECLARE
    CURSOR emp_cur IS
        SELECT emp_name, salary FROM employees WHERE department = 'IT';
    v_name employees.emp_name%TYPE;
    v_salary employees.salary%TYPE;
BEGIN
    OPEN emp_cur;
    LOOP
        FETCH emp_cur INTO v_name, v_salary;
        EXIT WHEN emp_cur%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Employee: ' || v_name || ' | Salary: ' || v_salary);
    END LOOP;
    CLOSE emp_cur;
END;
/

/*for loop*/
SET SERVEROUTPUT ON;
DECLARE
    CURSOR c1 IS
        SELECT emp_name, department, salary FROM employees;
BEGIN
    FOR rec IN c1 LOOP
        DBMS_OUTPUT.PUT_LINE('Name: ' || rec.emp_name || 
                             ', Dept: ' || rec.department || 
                             ', Salary: ' || rec.salary);
    END LOOP;
END;
/

/*parameterized*/
SET SERVEROUTPUT ON;
DECLARE
    CURSOR dept_cur(p_dept VARCHAR2) IS
        SELECT emp_name, salary FROM employees WHERE department = p_dept;
BEGIN
    DBMS_OUTPUT.PUT_LINE('--- Employees in IT Department ---');
    FOR rec IN dept_cur('IT') LOOP
        DBMS_OUTPUT.PUT_LINE(rec.emp_name || ' - ' || rec.salary);
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('--- Employees in HR Department ---');
    FOR rec IN dept_cur('HR') LOOP
        DBMS_OUTPUT.PUT_LINE(rec.emp_name || ' - ' || rec.salary);
    END LOOP;
END;
/
