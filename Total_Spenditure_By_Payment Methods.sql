USE Ecommerce;

Select * FROM Ecommerce;

Select Payment_Method,
ROUND(SUM(Final_Price),1) AS Total_Spenditure
FROM ecommerce
GROUP BY Payment_Method
ORDER BY Total_Spenditure DESC