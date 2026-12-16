
DELIMITER //

CREATE TRIGGER trg_validate_market_data
BEFORE INSERT ON MARKET_DATA
FOR EACH ROW
BEGIN
    IF NEW.Open_Price <= 0
       OR NEW.High_Price <= 0
       OR NEW.Low_Price <= 0
       OR NEW.Close_Price <= 0 THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Stock prices must be greater than zero';
    END IF;

    IF NEW.High_Price < NEW.Low_Price
       OR NEW.High_Price < GREATEST(NEW.Open_Price, NEW.Close_Price)
       OR NEW.Low_Price > LEAST(NEW.Open_Price, NEW.Close_Price) THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid market price range';
    END IF;
END //

DELIMITER ;


DELIMITER //

CREATE TRIGGER trg_update_current_price
AFTER INSERT ON MARKET_DATA
FOR EACH ROW
BEGIN
    UPDATE STOCK
    SET Current_Price = NEW.Close_Price
    WHERE Stock_ID = NEW.Stock_ID;
END //

DELIMITER ;
