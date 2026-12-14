USE [Olist Practice];
GO

DROP TABLE IF EXISTS dbo.sellers;
CREATE TABLE dbo.sellers (
    seller_id              nvarchar(50) NOT NULL PRIMARY KEY,
    seller_zip_code_prefix nvarchar(10) NOT NULL,
    seller_city            nvarchar(50),
    seller_state           nvarchar(50)
);
GO

DROP TABLE IF EXISTS dbo.customers;
CREATE TABLE dbo.customers (
    customer_id              nvarchar(50) NOT NULL,
    customer_unique_id       nvarchar(50) NOT NULL,
    customer_zip_code_prefix nvarchar(10),
    customer_city            nvarchar(100),
    customer_state           nvarchar(10)
);
GO

DROP TABLE IF EXISTS dbo.orders;
CREATE TABLE dbo.orders (
    order_id                      nvarchar(50) NOT NULL,
    customer_id                   nvarchar(50) NOT NULL,
    order_status                  nvarchar(50),
    order_purchase_timestamp      datetime2,
    order_approved_at             datetime2,
    order_delivered_carrier_date  datetime2,
    order_delivered_customer_date datetime2,
    order_estimated_delivery_date datetime2
);
GO

DROP TABLE IF EXISTS dbo.orderitems;
CREATE TABLE dbo.orderitems (
    order_id            nvarchar(50) NOT NULL,
    order_item_id       int          NOT NULL,
    product_id          nvarchar(50) NOT NULL,
    seller_id           nvarchar(50) NOT NULL,
    shipping_limit_date datetime2,
    price               decimal(10,2),
    freight_value       decimal(10,2)
);
GO

DROP TABLE IF EXISTS dbo.orderpayments;
CREATE TABLE dbo.orderpayments (
    order_id             nvarchar(50) NOT NULL,
    payment_sequential   int,
    payment_type         nvarchar(50),
    payment_installments int,
    payment_value        decimal(10,2)
);
GO

DROP TABLE IF EXISTS dbo.orderreviews;
CREATE TABLE dbo.orderreviews (
    review_id               nvarchar(50) NOT NULL,
    order_id                nvarchar(50) NOT NULL,
    review_score            int,
    review_comment_title    nvarchar(200),
    review_comment_message  nvarchar(1000),  -- longest comment in the data is 208 chars
    review_creation_date    datetime2,
    review_answer_timestamp datetime2
);
GO

DROP TABLE IF EXISTS dbo.products;
CREATE TABLE dbo.products (
    product_id                 nvarchar(50) NOT NULL,
    product_category_name      nvarchar(100),
    product_name_lenght        int,   -- sic: the CSV spells it "lenght"
    product_description_lenght int,
    product_photos_qty         int,
    product_weight_g           int,
    product_length_cm          int,
    product_height_cm          int,
    product_width_cm           int
);
GO

DROP TABLE IF EXISTS dbo.categorytranslation;
CREATE TABLE dbo.categorytranslation (
    product_category_name         nvarchar(100) NOT NULL,
    product_category_name_english nvarchar(100)
);
GO
