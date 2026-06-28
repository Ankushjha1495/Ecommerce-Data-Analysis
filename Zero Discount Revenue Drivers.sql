USE Ecommerce;

Select Category,
Round(SUM(Final_Price),2) AS Total_Sales
FROM Ecommerce
WHERE Discount = 0
GROUP BY Category
ORDER BY Total_Sales DESC