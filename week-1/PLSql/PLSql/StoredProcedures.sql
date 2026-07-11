-- SCENARIO 1:

CREATE OR REPLACE PROCEDURE ProcessMonthlyInterest
AS
BEGIN

    UPDATE Accounts

    SET Balance = Balance + (Balance * 0.01)

    WHERE AccountType='Savings';

    DBMS_OUTPUT.PUT_LINE('Monthly interest processed.');

END;
/

-- EXECUTE : 

BEGIN
    ProcessMonthlyInterest;
END;
/

-- SCENARIO 2:

CREATE OR REPLACE PROCEDURE UpdateEmployeeBonus(

    p_department IN VARCHAR2,

    p_bonus IN NUMBER

)

AS

BEGIN

    UPDATE Employees

    SET Salary = Salary + (Salary * p_bonus / 100)

    WHERE Department = p_department;

    DBMS_OUTPUT.PUT_LINE('Bonus Updated Successfully.');

END;
/

-- EXECUTE :

BEGIN

    UpdateEmployeeBonus('IT',10);

END;
/

-- SCENARIO 3:

CREATE OR REPLACE PROCEDURE TransferFunds(

    p_fromAccount IN NUMBER,

    p_toAccount IN NUMBER,

    p_amount IN NUMBER

)

AS

    v_balance NUMBER;

BEGIN

    SELECT Balance
    INTO v_balance
    FROM Accounts
    WHERE AccountID = p_fromAccount;

    IF v_balance >= p_amount THEN

        UPDATE Accounts

        SET Balance = Balance - p_amount

        WHERE AccountID = p_fromAccount;

        UPDATE Accounts

        SET Balance = Balance + p_amount

        WHERE AccountID = p_toAccount;

        DBMS_OUTPUT.PUT_LINE('Transfer Successful');

    ELSE

        DBMS_OUTPUT.PUT_LINE('Insufficient Balance');

    END IF;

END;
/

-- EXECUTE :

BEGIN

    TransferFunds(1,2,500);

END;
/