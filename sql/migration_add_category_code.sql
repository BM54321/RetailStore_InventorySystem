-- ============================================================
--  Adds the "code prefix" to categories, so product codes can be
--  generated automatically (Beverages = BEV -> BEV-001, BEV-002 ...).
--  Run this ONCE in MySQL Workbench on your existing database.
--  Your products and sales are not touched.
-- ============================================================
USE retail_store_db;

SET SQL_SAFE_UPDATES = 0;

ALTER TABLE categories ADD COLUMN category_code VARCHAR(5) NULL AFTER category_name;

UPDATE categories SET category_code = 'BEV' WHERE category_name = 'Beverages';
UPDATE categories SET category_code = 'SNK' WHERE category_name = 'Snacks';
UPDATE categories SET category_code = 'CAN' WHERE category_name = 'Canned Goods';
UPDATE categories SET category_code = 'PRC' WHERE category_name = 'Personal Care';
UPDATE categories SET category_code = 'HSE' WHERE category_name = 'Household';

-- Any category you added yourself gets a temporary code such as C06.
-- Change it to something meaningful on the Categories screen.
UPDATE categories SET category_code = CONCAT('C', LPAD(category_id, 2, '0')) WHERE category_code IS NULL;

ALTER TABLE categories
    MODIFY category_code VARCHAR(5) NOT NULL,
    ADD CONSTRAINT uq_category_code UNIQUE (category_code);

SET SQL_SAFE_UPDATES = 1;

SELECT category_id, category_name, category_code FROM categories;
