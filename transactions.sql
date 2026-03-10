--Transactions  (commit,rollback)

BEGIN;

INSERT INTO orders(user_id,total_amount)
VALUES(3,500);

SAVEPOINT sp1;

INSERT INTO payments(order_id,payment_method,payment_status)
VALUES(3,'UPI','Completed');

COMMIT;

--rollback 
ROLLBACK TO sp1;