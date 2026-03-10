--stored procedure for order creation

CREATE OR REPLACE PROCEDURE create_order(
p_user_id INT,
p_total DECIMAL
)
LANGUAGE SQL
AS $$
INSERT INTO orders(user_id,total_amount)
VALUES(p_user_id,p_total);
$$;

--execution

CALL create_order(1,5000);

