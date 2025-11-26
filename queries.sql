-- Використання бази даних
USE `goit-rdb-hw-03`;

-- Запит 1: Підзапит в SELECT для отримання customer_id з таблиці orders
SELECT
    od.*,
    (SELECT o.customer_id
     FROM orders o
     WHERE o.id = od.order_id) AS customer_id
FROM order_details od;

-- Запит 2: Підзапит в WHERE для фільтрації записів з shipper_id=3
SELECT od.*
FROM order_details od
WHERE od.order_id IN (
    SELECT o.id
    FROM orders o
    WHERE o.shipper_id = 3
);

-- Запит 3: Підзапит в FROM для вибірки записів з quantity>10 та обчислення середнього
SELECT
    order_id,
    AVG(quantity) AS avg_quantity
FROM (
    SELECT order_id, quantity
    FROM order_details
    WHERE quantity > 10
) AS filtered_details
GROUP BY order_id;

-- Запит 4: Використання WITH для створення тимчасової таблиці temp (аналог запиту 3)
WITH temp AS (
    SELECT order_id, quantity
    FROM order_details
    WHERE quantity > 10
)
SELECT
    order_id,
    AVG(quantity) AS avg_quantity
FROM temp
GROUP BY order_id;

-- Запит 5: Створення функції для ділення двох FLOAT чисел з перевіркою на нуль
DROP FUNCTION IF EXISTS divide_float;

DELIMITER $$

CREATE FUNCTION divide_float(numerator FLOAT, denominator FLOAT)
RETURNS FLOAT
DETERMINISTIC
BEGIN
    IF denominator = 0 THEN
        RETURN NULL;
    ELSE
        RETURN numerator / denominator;
    END IF;
END$$

DELIMITER ;

-- Застосування функції до стовпця quantity (приклад: ділення на 2)
SELECT
    id,
    order_id,
    product_id,
    quantity,
    divide_float(quantity, 2.0) AS quantity_divided_by_2
FROM order_details;
