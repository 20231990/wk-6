-- ============================================
-- 
-- Task: Get firstName, lastName, email, and officeCode of all employees.
-- Requirement: Use INNER JOIN to combine employees and offices on officeCode.
-- Explanation: INNER JOIN only returns rows where the officeCode exists in both tables.
-- ============================================
SELECT 
    e.firstName,       -- Employee's first name
    e.lastName,        -- Employee's last name
    e.email,           -- Employee's email
    e.officeCode       -- The office code linked to the employee
FROM employees e
INNER JOIN offices o 
    ON e.officeCode = o.officeCode;  -- Join condition based on officeCode


-- ============================================

-- Task: Get productName, productVendor, and productLine from products table.
-- Requirement: Use LEFT JOIN between products and productlines on productLine.
-- Explanation: LEFT JOIN returns all products, even if they don’t have a matching productLine.
-- ============================================
SELECT 
    p.productName,     -- Name of the product
    p.productVendor,   -- Vendor supplying the product
    p.productLine      -- The product line to which this product belongs
FROM products p
LEFT JOIN productlines pl 
    ON p.productLine = pl.productLine;  -- Join condition based on productLine


-- ============================================

-- Task: Retrieve orderDate, shippedDate, status, and customerNumber for the first 10 orders.
-- Requirement: Use RIGHT JOIN between customers and orders on customerNumber.
-- Explanation: RIGHT JOIN ensures all orders are shown, even if some customers don’t match.
-- Note: LIMIT 10 restricts the result to only 10 rows.
-- ============================================
SELECT 
    o.orderDate,        -- Date when the order was placed
    o.shippedDate,      -- Date when the order was shipped
    o.status,           -- Current status of the order
    o.customerNumber    -- The customer linked to the order
FROM customers c
RIGHT JOIN orders o 
    ON c.customerNumber = o.customerNumber  -- Join condition based on customerNumber
LIMIT 10;  -- Show only the first 10 orders
