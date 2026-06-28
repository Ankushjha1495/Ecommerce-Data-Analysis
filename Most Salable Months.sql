USE Ecommerce;

Select MONTHNAME(str_to_date(Purchase_Date, '%d-%m-%Y')) AS Purchase_Month,
ROUND(SUM(Final_Price),1) AS Total_Purchase
FROM Ecommerce
GROUP BY Purchase_Month
ORDER BY Total_Purchase DESC