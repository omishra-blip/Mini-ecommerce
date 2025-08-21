SELECT 
    o.id AS order_id,
    o.order_date,
    c.id AS customer_id,
    c.name AS customer_name,
    c.email AS customer_email,
    p.id AS product_id,
    p.prodname AS product_name,
    p.price AS product_price,
    oi.quantity
FROM orders o
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN order_items oi ON o.id = oi.order_id
INNER JOIN products p ON oi.product_id = p.id;
SELECT 
    c.id AS customer_id,
    c.name AS customer_name,
    SUM(oi.quantity * p.price) AS total_spent
FROM 
    customers c
JOIN 
    orders o ON c.id = o.customer_id
JOIN 
    order_items oi ON o.id = oi.order_id
JOIN 
    products p ON oi.product_id = p.id
GROUP BY 
    c.id, c.name
ORDER BY
    total_spent DESC;
	SELECT 
    p.id AS product_id,
    p.prodname AS product_name,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.quantity * p.price) AS total_sales
FROM 
    products p
JOIN 
    order_items oi ON p.id = oi.product_id
GROUP BY 
    p.id, p.prodname
ORDER BY
    total_sales DESC;

select *
from customers
where id in(
select customer_id
from orders
group by customer_id
having COUNT(*)>1);
BEGIN TRANSACTION;

BEGIN TRY
    DECLARE @orderId INT;

    -- Insert order
    INSERT INTO orders (customer_id, order_date) VALUES (2, GETDATE());
    SET @orderId = SCOPE_IDENTITY();

    -- Insert items
    INSERT INTO order_items (order_id, product_id, quantity) VALUES (@orderId, 1, 2);
    INSERT INTO order_items (order_id, product_id, quantity) VALUES (@orderId, 3, 1);

    COMMIT TRANSACTION;
END TRY
BEGIN CATCH
    ROLLBACK TRANSACTION;
    PRINT 'Transaction failed';
END CATCH;
