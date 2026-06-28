USE Ecommerce;

SELECT 
	case
    WHEN Discount<30 THEN 'High Discount'
    ELSE 'Low Discount'
END AS Discounts, Category,
ROUND(SUM(Final_Price),1) AS Total_Sales
FROM Ecommerce 
GROUP BY Discounts,Category
ORDER BY Total_Sales DESC