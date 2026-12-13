
/**
 *
 * Fatima Maaita
 * Lab 6
 *
 */


/**
 *
 * Lab setup
 *
 */

CREATE TABLE EMPLOYEE (
    SSN CHAR(9),
    Salary NUMBER(8,2),
    Dsc VARCHAR2(20)
);

INSERT INTO EMPLOYEE (SSN, Salary, Dsc)
VALUES ('101', 1200, NULL);
INSERT INTO EMPLOYEE (SSN, Salary, Dsc)
VALUES ('102', 800, NULL);
INSERT INTO EMPLOYEE (SSN, Salary, Dsc)
VALUES ('103', 450, NULL);
INSERT INTO EMPLOYEE (SSN, Salary, Dsc)
VALUES ('104', 300, NULL);
INSERT INTO EMPLOYEE (SSN, Salary, Dsc)
VALUES ('105', 1500, NULL);

COMMIT;

SELECT * FROM EMPLOYEE;

set serveroutput on;

/**
 *
 * Exercise 1
 *
 */

/* function creation */

create or replace function CALCULATE_BONUS( P_SALARY /* in (default is in) */ number )
RETURN number
is

    res number;
    sal number;

begin
    
    select Salary into sal from Employee where SSN = P_SALARY;
    
    res := sal * 0.1;

    return res;

end;

/* function call */

declare
    
    ssn number := 102;
    
begin

    dbms_output.put_line( calculate_bonus(ssn) );

end;


/**
 *
 * Exercise 2
 *
 */

/* procedure creation */

create or replace procedure DISPLAY_EMPLOYEE(e_id number)
as

    s NUMBER;
    d VARCHAR2;
    
begin
    
    select Salary, Dsc into s, d from EMPLOYEE where SSN = e_id;
    
    dbms_output.put_line(e_id||' - '||s||' - '||d);
    
end;
/

/* procedure call */

exec DISPLAY_EMPLOYEE(101);

update employee set Dsc = 'skjfhsldfs' where SSN = 101;

