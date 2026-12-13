CREATE TABLE EMPLOYEE_LAB (
    EMP_ID NUMBER PRIMARY KEY,
    EMP_NAME VARCHAR2(50),
    DEPT_ID NUMBER,
    SALARY NUMBER(10,2)
);

INSERT INTO EMPLOYEE_LAB VALUES (101, 'Ahmad', 10, 800);
INSERT INTO EMPLOYEE_LAB VALUES (102, 'Sara', 20, 650);
INSERT INTO EMPLOYEE_LAB VALUES (103, 'Omar', 10, 450);
INSERT INTO EMPLOYEE_LAB VALUES (104, 'Lina', 30, 900);
INSERT INTO EMPLOYEE_LAB VALUES (105, 'Khaled', 20, 550);

COMMIT;

SET SERVEROUTPUT ON;

/**
 *
 * Exercise 1
 *
 */
declare

    e_id number;
    v_e_name varchar2(50);
    v_s number;
    bonus number;

begin

    emp_id := 101;
    select EMP_NAME, SALARY into v_e_name, v_s from EMPLOYEE_LAB where EMP_ID = 101;
    bonus := s * 0.1;
    dbms_output.put_line('101'||', '||e_name||', '||s||', '||bonus);

end;


/**
 *
 * Exercise 2
 *
 */
declare

    v_d_id number;
    v_s number;

begin

    select DEPT_ID, SALARY into v_d_id, v_s from EMPLOYEE_LAB where EMP_ID = 102;
    if v_s >= 800 then
        dbms_output.put_line('High Salary');
    elsif v_s >= 500 then
        dbms_output.put_line('Medium Salary');
    else
        dbms_output.put_line('Low Salary');
    end if;
    
    case v_d_id
        when 10 then
            dbms_output.put_line('IT');
        when 20 then
            dbms_output.put_line('HR');
        when 30 then
            dbms_output.put_line('Finance');
        else
            dbms_output.put_line('lalala');
    end case;
    
    for i in 1..5 loop
        dbms_output.put_line(i);
    end loop;

end;



/**
 *
 * Exercise 3
 *
 */
declare

    n number := 1;
    emp_row EMPLOYEE_LAB%ROWTYPE;

begin

    select * into emp_row from EMPLOYEE_LAB where EMP_ID = 104;
    
    dbms_output.put_line(emp_row.emp_id||', '||emp_row.emp_name||', '||emp_row.dept_id||', '||emp_row.salary);
    
    while i <= 5 loop
        dbms_output.put_line(i);
    end loop;

end;



/**
 *
 * Exercise 4
 *
 */
declare

    v_n varchar2(50);
    v_s number;
    v_id number;
    
    cursor cur is select emp_id, emp_name, salary from employee_lab where salary > 500;

begin

    open cur;

    fetch cur into v_id, v_n, v_s;
    
    while cur%found loop
        dbms_output.put_line(v_id||' - '||v_n||' - '||v_s);
        fetch cur into v_id, v_n, v_s;
    end loop;

    dbms_output.put_line(cur%rowcount);

    close cur;

end;



/**
 *
 * Exercise 5
 *
 */
declare

    v_s number;

begin

    select salary into v_s from employee_lab where emp_id = 101;
--    select salary into v_s from employee_lab where emp_id = 999;

    dbms_output.put_line(1000 / v_s);

exception

    when NO_DATA_FOUND then
        dbms_output.put_line('Employee not found');
    when ZERO_DIVIDE then
        dbms_output.put_line('Cannot divide by zero');
    when OTHERS then
        dbms_output.put_line('An unexpected error occurred');

end;















