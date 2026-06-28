USE Ecommerce;

Select CASE
		WHEN Price<=200 THEN 'Low Ticket'
        ELSE 'High Ticket'
	END AS Ticket_Size,
Payment_method,
COUNT(*) AS Total_Orders,
ROUND(SUM(Price),2) AS Total_Sales
FROM ecommerce 
GROUP BY 
CASE 
	WHEN Price<=200 THEN 'Low Ticket'
    ELSE 'High Ticket'
END,
Payment_Method
ORDER BY Ticket_Size DESC, Total_Orders