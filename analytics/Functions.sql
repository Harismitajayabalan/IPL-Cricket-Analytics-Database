DELIMITER $$
CREATE FUNCTION fn_strike_rate(
    runs INT,
    balls INT
)
RETURNS DECIMAL(5,2)
DETERMINISTIC
BEGIN
    IF balls = 0 THEN
        RETURN 0;
    END IF;
    RETURN ROUND((runs / balls) * 100, 2);
END $$
DELIMITER ;


SELECT fn_strike_rate(75, 42);


DELIMITER $$

CREATE FUNCTION fn_run_rate(
    runs INT,
    overs DECIMAL(4,1)
)

RETURNS DECIMAL(5,2)

DETERMINISTIC

BEGIN

    IF overs = 0 THEN
        RETURN 0;
    END IF;

    RETURN ROUND((runs / overs), 2);

END $$

DELIMITER ;

SELECT fn_run_rate(210, 20);