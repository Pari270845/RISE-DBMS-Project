
DELIMITER //

CREATE PROCEDURE sp_company_stock_details(
    IN p_company_id INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'Error occurred while fetching company details'
        AS Error_Message;
    END;

    IF NOT EXISTS (
        SELECT 1
        FROM COMPANY
        WHERE Company_ID = p_company_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Company does not exist';
    END IF;

    SELECT
        C.Company_ID,
        C.Company_Name,
        S.Stock_ID,
        S.Stock_Symbol,
        S.Current_Price
    FROM COMPANY C
    LEFT JOIN STOCK S
        ON C.Company_ID = S.Company_ID
    WHERE C.Company_ID = p_company_id;
END //

DELIMITER ;


DELIMITER //

CREATE PROCEDURE sp_update_stock_price(
    IN p_stock_id INT,
    IN p_new_price DECIMAL(15,2)
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Error occurred while updating stock price'
        AS Error_Message;
    END;

    START TRANSACTION;

    IF p_new_price <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Stock price must be greater than zero';
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM STOCK
        WHERE Stock_ID = p_stock_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Stock does not exist';
    END IF;

    UPDATE STOCK
    SET Current_Price = p_new_price
    WHERE Stock_ID = p_stock_id;

    COMMIT;

    SELECT 'Stock price updated successfully'
    AS Success_Message;
END //

DELIMITER ;
