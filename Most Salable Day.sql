USE Ecommerce;

Select dayname(Str_to_Date(Purchase_Date, '%d-%m-%Y')) AS Purchase_Day,
ROUND(SUM(Final_Price),1) AS Total_Sales
FROM Ecommerce
GROUP BY Purchase_Day
ORDER BY Total_Sales DESC