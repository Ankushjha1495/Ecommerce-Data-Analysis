USE Ecommerce;

SELECT 
	case
    WHEN Discount<30 THEN 'High Discount'
    ELSE 'Low Discount'
END AS Discounts, Payment_Method,
ROUND(SUM(Final_Price),1) AS Total_Sales
FROM Ecommerce 
GROUP BY Discounts,Payment_Method
ORDER BY Total_Sales DESC