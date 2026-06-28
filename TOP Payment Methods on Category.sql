USE Ecommerce;

WITH Category_Purchase AS (
Select Category,
Payment_Method,
ROUND(SUM(Final_Price),1) AS Total_Sales,
DENSE_RANK() OVER(partition by Category ORDER BY SUM(Final_Price) DESC) AS Payment_Rank
FROM Ecommerce
GROUP BY Category,Payment_Method
ORDER BY Category, Total_Sales DesC

)

Select Category,
Payment_Method,
Total_Sales
FROM Category_Purchase
WHERE Payment_Rank<=3
GROUP BY Payment_Method,Category