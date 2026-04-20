-- 1
SELECT COUNT(*)
FROM order_details od
INNER JOIN orders o ON od.order_id = o.id
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN products p ON od.product_id = p.id
INNER JOIN categories cat ON p.category_id = cat.id
INNER JOIN employees e ON o.employee_id = e.employee_id
INNER JOIN shippers sh ON o.shipper_id = sh.id
INNER JOIN suppliers s ON p.supplier_id = s.id;

-- 2
SELECT COUNT(*)
FROM order_details od
INNER JOIN orders o ON od.order_id = o.id
LEFT JOIN customers c ON o.customer_id = c.id
INNER JOIN products p ON od.product_id = p.id
INNER JOIN categories cat ON p.category_id = cat.id
RIGHT JOIN employees e ON o.employee_id = e.employee_id
INNER JOIN shippers sh ON o.shipper_id = sh.id
INNER JOIN suppliers s ON p.supplier_id = s.id;

/*
При заміні INNER JOIN на LEFT JOIN кількість рядків може збільшитися або залишитися незмінною. 
INNER JOIN виключає рядки, для яких немає збігів в обох таблицях. LEFT JOIN залишає всі рядки з 
лівої таблиці (те саме і для RIGHT JOIN тільки виводяться всі записи з правої таблиці), навіть якщо 
в правій немає відповідності (підставляючи NULL), тому ми бачимо більше даних, які раніше 
"відфільтровувалися" через відсутність зв'язків.
*/

-- 3
SELECT *
FROM order_details od
INNER JOIN orders o ON od.order_id = o.id
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN products p ON od.product_id = p.id
INNER JOIN categories cat ON p.category_id = cat.id
INNER JOIN employees e ON o.employee_id = e.employee_id
INNER JOIN shippers sh ON o.shipper_id = sh.id
INNER JOIN suppliers s ON p.supplier_id = s.id
WHERE o.employee_id > 3 AND o.employee_id <= 10;


-- 4
SELECT 
    cat.name AS category_name,
    COUNT(*) AS rows_in_group,
    AVG(od.quantity) AS avg_quantity
FROM order_details od
INNER JOIN orders o ON od.order_id = o.id
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN products p ON od.product_id = p.id
INNER JOIN categories cat ON p.category_id = cat.id
INNER JOIN employees e ON o.employee_id = e.employee_id
INNER JOIN shippers sh ON o.shipper_id = sh.id
INNER JOIN suppliers s ON p.supplier_id = s.id
WHERE o.employee_id > 3 AND o.employee_id <= 10
GROUP BY cat.name;

-- 5
SELECT 
    cat.name AS category_name,
    COUNT(*) AS rows_in_group,
    AVG(od.quantity) AS avg_quantity
FROM order_details od
INNER JOIN orders o ON od.order_id = o.id
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN products p ON od.product_id = p.id
INNER JOIN categories cat ON p.category_id = cat.id
INNER JOIN employees e ON o.employee_id = e.employee_id
INNER JOIN shippers sh ON o.shipper_id = sh.id
INNER JOIN suppliers s ON p.supplier_id = s.id
WHERE o.employee_id > 3 AND o.employee_id <= 10
GROUP BY cat.name
HAVING avg_quantity > 21;

-- 6
SELECT 
    cat.name AS category_name,
    COUNT(*) AS rows_in_group,
    AVG(od.quantity) AS avg_quantity
FROM order_details od
INNER JOIN orders o ON od.order_id = o.id
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN products p ON od.product_id = p.id
INNER JOIN categories cat ON p.category_id = cat.id
INNER JOIN employees e ON o.employee_id = e.employee_id
INNER JOIN shippers sh ON o.shipper_id = sh.id
INNER JOIN suppliers s ON p.supplier_id = s.id
WHERE o.employee_id > 3 AND o.employee_id <= 10
GROUP BY cat.name
HAVING avg_quantity > 21
ORDER BY rows_in_group DESC;

-- 7
SELECT 
    cat.name AS category_name,
    COUNT(*) AS rows_in_group,
    AVG(od.quantity) AS avg_quantity
FROM order_details od
INNER JOIN orders o ON od.order_id = o.id
INNER JOIN customers c ON o.customer_id = c.id
INNER JOIN products p ON od.product_id = p.id
INNER JOIN categories cat ON p.category_id = cat.id
INNER JOIN employees e ON o.employee_id = e.employee_id
INNER JOIN shippers sh ON o.shipper_id = sh.id
INNER JOIN suppliers s ON p.supplier_id = s.id
WHERE o.employee_id > 3 AND o.employee_id <= 10
GROUP BY cat.name
HAVING avg_quantity > 21
ORDER BY rows_in_group DESC
LIMIT 4 OFFSET 1;
