/**
 * 
 * ========================================
 * 
 * LAB 7
 * 
 * ========================================
 * 
 */

/* setup */

set serveroutput on;

/**
 * ========================================
 * Part 1
 * ========================================
 */


/**
 * Exercise 1
 */
/* Package Specification Creation */

create or replace package EMPLOYEE_PKG is
    
    function CALCULATE_BONUS( sal number) return number;
    
    procedure DISPLAY_EMPLOYEE( id char );

end EMPLOYEE_PKG;
/

/* Package Body Creation */

create or replace package body EMPLOYEE_PKG is

    bonus number := 0;
    
    function CALCULATE_BONUS( sal number) return number is
    begin
        bonus := sal * 0.1;
        return bonus;
    end CALCULATE_BONUS;
    
    procedure DISPLAY_EMPLOYEE( id char) is
        s number;
        d varchar2;
    begin
        select salary, dsc into s, d from employee where EMPLOYEE.SSN = id;
        dbms_output.put_line(id||' - '||s||' - '||d);
    end DISPLAY_EMPLOYEE;

end EMPLOYEE_PKG;
/

/**
 * Exercise 2
 */
/* execute */

begin

    dbms_output.put_line(employee_pkg.calculate_bonus(102));

    employee_pkg.display_employee(102);

end;

/**
 * Exercise 3
 */
/* 

1. Is V_TAX_RATE a Public or Private element?

    - private

2. Can this variable be accessed directly from outside the Package?

    - no

3. What is the difference between declaring an element in the Package Specification and declaring it
only in the Package Body?

    - in specification, variables are public (can be accessed from outside the package)
    - in body, variables are private (can be accessed from inside the package only)

*/


/**
 * ========================================
 * Part 2
 * ========================================
 */

/* modified package */



















