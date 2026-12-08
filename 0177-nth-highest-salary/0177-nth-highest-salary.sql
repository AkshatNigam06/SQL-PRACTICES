CREATE FUNCTION getNthHighestSalary(N INT)
RETURNS INT
DETERMINISTIC
BEGIN
    DECLARE result INT;
    DECLARE offsetValue INT;

    SET offsetValue = N - 1;

    SELECT DISTINCT salary
    INTO result
    FROM Employee
    ORDER BY salary DESC
    LIMIT offsetValue, 1;

    RETURN result;
END;