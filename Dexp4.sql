DECLARE
   v_num1 NUMBER := 20;
   v_num2 NUMBER := 0;
   v_result NUMBER;
BEGIN
   DBMS_OUTPUT.PUT_LINE('--- Program Started ---');

   -- Control Structure (IF-ELSE)
   IF v_num2 <> 0 THEN
      v_result := v_num1 / v_num2;
      DBMS_OUTPUT.PUT_LINE('Division Result: ' || v_result);
   ELSE
      DBMS_OUTPUT.PUT_LINE('Cannot divide by zero, changing value...');
      v_num2 := 5;
      v_result := v_num1 / v_num2;
      DBMS_OUTPUT.PUT_LINE('New Division Result: ' || v_result);
   END IF;

   DBMS_OUTPUT.PUT_LINE('--- Program Completed Successfully ---');

EXCEPTION
   WHEN ZERO_DIVIDE THEN
      DBMS_OUTPUT.PUT_LINE('Error: Division by zero is not allowed.');
   WHEN OTHERS THEN
      DBMS_OUTPUT.PUT_LINE('An unknown error occurred.');

END;
/