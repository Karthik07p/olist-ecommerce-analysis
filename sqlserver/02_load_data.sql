USE [Olist Practice];
GO

TRUNCATE TABLE dbo.sellers;
BULK INSERT dbo.sellers
FROM 'C:\olist_data\olist_sellers_dataset.csv'
WITH (
    FORMAT       = 'CSV',    -- real CSV rules: quoted values may contain commas
    FIRSTROW     = 2,        -- row 1 is the header
    FIELDQUOTE   = '"',      -- zip codes like "09790" are wrapped in quotes
    CODEPAGE     = '65001',  -- UTF-8
    ROWTERMINATOR = '0x0a' 
    );
Go

-- customers
TRUNCATE TABLE dbo.customers;
BULK INSERT dbo.customers
FROM 'C:\olist_data\olist_customers_dataset.csv'
WITH (
    FORMAT       = 'CSV',    -- real CSV rules: quoted values may contain commas
    FIRSTROW     = 2,        -- row 1 is the header
    FIELDQUOTE   = '"',      -- zip codes like "09790" are wrapped in quotes
    CODEPAGE     = '65001',  -- UTF-8
    ROWTERMINATOR = '0x0a'   -- the files end lines with LF
);
GO

-- orders (LF line endings; blank dates load as NULL)
TRUNCATE TABLE dbo.orders;
BULK INSERT dbo.orders
FROM 'C:\olist_data\olist_orders_dataset.csv'
WITH (FORMAT='CSV', FIRSTROW=2, FIELDQUOTE='"', CODEPAGE='65001', ROWTERMINATOR='0x0a');
GO

-- order items
TRUNCATE TABLE dbo.orderitems;
BULK INSERT dbo.orderitems
FROM 'C:\olist_data\olist_order_items_dataset.csv'
WITH (FORMAT='CSV', FIRSTROW=2, FIELDQUOTE='"', CODEPAGE='65001', ROWTERMINATOR='0x0a');
GO

-- order payments
TRUNCATE TABLE dbo.orderpayments;
BULK INSERT dbo.orderpayments
FROM 'C:\olist_data\olist_order_payments_dataset.csv'
WITH (FORMAT='CSV', FIRSTROW=2, FIELDQUOTE='"', CODEPAGE='65001', ROWTERMINATOR='0x0a');
GO

-- order reviews (comments contain commas and line breaks inside quotes)
TRUNCATE TABLE dbo.orderreviews;
BULK INSERT dbo.orderreviews
FROM 'C:\olist_data\olist_order_reviews_dataset.csv'
WITH (FORMAT='CSV', FIRSTROW=2, FIELDQUOTE='"', CODEPAGE='65001');
GO

-- products (blank values load as NULL)
TRUNCATE TABLE dbo.products;
BULK INSERT dbo.products
FROM 'C:\olist_data\olist_products_dataset.csv'
WITH (FORMAT='CSV', FIRSTROW=2, FIELDQUOTE='"', CODEPAGE='65001', ROWTERMINATOR='0x0a');
GO

-- category translation (file starts with a hidden BOM; FIRSTROW=2 skips the header)
TRUNCATE TABLE dbo.categorytranslation;
BULK INSERT dbo.categorytranslation
FROM 'C:\olist_data\product_category_name_translation.csv'
WITH (FORMAT='CSV', FIRSTROW=2, FIELDQUOTE='"', CODEPAGE='65001');
GO

-- load check: all tables in one result
SELECT 'sellers'             AS tbl, COUNT(*) AS rows_loaded FROM dbo.sellers
UNION ALL SELECT 'customers',           COUNT(*) FROM dbo.customers
UNION ALL SELECT 'orders',              COUNT(*) FROM dbo.orders
UNION ALL SELECT 'orderitems',          COUNT(*) FROM dbo.orderitems
UNION ALL SELECT 'orderpayments',       COUNT(*) FROM dbo.orderpayments
UNION ALL SELECT 'orderreviews',        COUNT(*) FROM dbo.orderreviews
UNION ALL SELECT 'products',            COUNT(*) FROM dbo.products
UNION ALL SELECT 'categorytranslation', COUNT(*) FROM dbo.categorytranslation;