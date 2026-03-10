--index creation (performance optimization)

CREATE INDEX idx_user_email
ON users(email);

CREATE INDEX idx_product_category
ON products(category_id);

CREATE INDEX idx_order_user
ON orders(user_id);