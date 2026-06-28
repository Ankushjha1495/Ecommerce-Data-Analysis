USE Ecommerce;
select * FROM Ecommerce;

SET SQL_SAFE_UPDATES = 0;

ALTER TABLE Ecommerce
RENAME COLUMN `Final_Price(Rs.)` TO `Final_Price`;

Select Category,
ROUND(SUM(Price),2) AS Sales_Before_Discount,
ROUND(SUM(Final_Price),2) AS Sales_After_Discount
FROM Ecommerce
GROUP BY Category
ORDER BY Sales_After_Discount DESC
LIMIT 5;
