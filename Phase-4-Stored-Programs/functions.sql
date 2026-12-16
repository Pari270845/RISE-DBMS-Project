
DELIMITER $$

CREATE FUNCTION fn_company_stock_count(
    p_company_id INT
)
RETURNS INT
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_count INT DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error while counting company stocks';
    END;

    SELECT COUNT(*)
    INTO v_count
    FROM STOCK
    WHERE Company_ID = p_company_id;

    RETURN v_count;
END $$

DELIMITER ;


DELIMITER $$

CREATE FUNCTION fn_average_closing_price(
    p_stock_id INT,
    p_start_date DATETIME,
    p_end_date DATETIME
)
RETURNS DECIMAL(15,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_avg_price DECIMAL(15,2) DEFAULT 0;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Error while calculating average closing price';
    END;

    SELECT IFNULL(AVG(Close_Price), 0)
    INTO v_avg_price
    FROM MARKET_DATA
    WHERE Stock_ID = p_stock_id
      AND Data_DateTime BETWEEN p_start_date AND p_end_date;

    RETURN v_avg_price;
END $$

DELIMITER ;

