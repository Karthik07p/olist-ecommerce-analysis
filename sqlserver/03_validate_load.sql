SELECT COUNT(*) AS rows_with_hidden_cr
FROM dbo.categorytranslation
WHERE product_category_name_english LIKE '%' + CHAR(13) + '%';