-- SCENARIO 1 : 

SET SERVEROUTPUT ON;

BEGIN
    FOR cust IN (
        SELECT c.CustomerID,
               c.Name,
               FLOOR(MONTHS_BETWEEN(SYSDATE, c.DOB)/12) AS Age
        FROM Customers c
    )
    LOOP
        IF cust.Age > 60 THEN

            UPDATE Loans
            SET InterestRate = InterestRate - 1
            WHERE CustomerID = cust.CustomerID;

            DBMS_OUTPUT.PUT_LINE(
                cust.Name || ' is above 60. Interest rate reduced by 1%.'
            );

        END IF;
    END LOOP;
END;
/

-- SCENARIO 2:

SET SERVEROUTPUT ON;

BEGIN

    FOR cust IN (
        SELECT CustomerID,
               Name,
               Balance
        FROM Customers
    )
    LOOP

        IF cust.Balance > 10000 THEN

            UPDATE Customers
            SET IsVIP='Y'
            WHERE CustomerID=cust.CustomerID;

            DBMS_OUTPUT.PUT_LINE(
                cust.Name || ' promoted to VIP.'
            );

        END IF;

    END LOOP;

END;
/

-- SCENARIO 3:

SET SERVEROUTPUT ON;

BEGIN

    FOR loan IN (

        SELECT c.Name,
               l.EndDate

        FROM Customers c
        JOIN Loans l

        ON c.CustomerID=l.CustomerID

        WHERE l.EndDate BETWEEN SYSDATE
                            AND SYSDATE+30

    )

    LOOP

        DBMS_OUTPUT.PUT_LINE(
            'Reminder : '
            || loan.Name
            || ' Loan due on '
            || TO_CHAR(loan.EndDate,'DD-MON-YYYY')
        );

    END LOOP;

END;
/