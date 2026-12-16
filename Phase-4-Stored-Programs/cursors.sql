
DELIMITER $$

CREATE PROCEDURE sp_cursor_company_stock_count()
BEGIN
    DECLARE done INT DEFAULT 0;

    DECLARE v_company_id INT;
    DECLARE v_company_name VARCHAR(100);
    DECLARE v_stock_count INT;

    DECLARE company_cursor CURSOR FOR
        SELECT Company_ID, Company_Name
        FROM COMPANY;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'Error while fetching company stock details'
        AS Error_Message;
    END;

    DROP TEMPORARY TABLE IF EXISTS company_stock_summary;

    CREATE TEMPORARY TABLE company_stock_summary (
        Company_ID INT,
        Company_Name VARCHAR(100),
        Total_Stocks INT
    );

    OPEN company_cursor;

    read_loop: LOOP
        FETCH company_cursor
        INTO v_company_id, v_company_name;

        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        SELECT COUNT(*)
        INTO v_stock_count
        FROM STOCK
        WHERE Company_ID = v_company_id;

        INSERT INTO company_stock_summary
        VALUES (v_company_id, v_company_name, v_stock_count);
    END LOOP;

    CLOSE company_cursor;

    SELECT * FROM company_stock_summary;
END $$

DELIMITER ;


DELIMITER $$

CREATE PROCEDURE sp_cursor_index_stocks()
BEGIN
    DECLARE done INT DEFAULT 0;

    DECLARE v_index_name VARCHAR(100);
    DECLARE v_stock_symbol VARCHAR(20);
    DECLARE v_weight DECIMAL(6,3);

    DECLARE cur CURSOR FOR
        SELECT
            mi.Index_Name,
            s.Stock_Symbol,
            ic.Weight_Percentage
        FROM MARKET_INDEX mi
        JOIN INDEX_CONSTITUENT ic
            ON mi.Index_ID = ic.Index_ID
        JOIN STOCK s
            ON ic.Stock_ID = s.Stock_ID;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET done = 1;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        SELECT 'Error while fetching index stock details'
        AS Error_Message;
    END;

    DROP TEMPORARY TABLE IF EXISTS index_stock_summary;

    CREATE TEMPORARY TABLE index_stock_summary (
        Index_Name VARCHAR(100),
        Stock_Symbol VARCHAR(20),
        Weight_Percentage DECIMAL(6,3)
    );

    OPEN cur;

    read_loop: LOOP
        FETCH cur
        INTO v_index_name, v_stock_symbol, v_weight;

        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        INSERT INTO index_stock_summary
        VALUES (v_index_name, v_stock_symbol, v_weight);
    END LOOP;

    CLOSE cur;

    SELECT * FROM index_stock_summary;
END $$

DELIMITER ;
