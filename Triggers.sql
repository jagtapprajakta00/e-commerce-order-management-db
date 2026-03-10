--Trigger function for reduce stock

CREATE OR REPLACE FUNCTION reduce_stock()
RETURNS TRIGGER AS $$
BEGIN

UPDATE products
SET stock = stock - NEW.quantity
WHERE product_id = NEW.product_id;

RETURN NEW;

END;
$$ LANGUAGE plpgsql;

--Trigger creation

CREATE TRIGGER update_stock
AFTER INSERT ON order_items
FOR EACH ROW
EXECUTE FUNCTION reduce_stock();