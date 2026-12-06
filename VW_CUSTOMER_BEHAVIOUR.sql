CREATE VIEW vw_CustomerBehaviour AS
WITH Order_Stats AS (
    SELECT C.CustomerID, C.CustomerName, O.OrderID, O.OrderDate,
           SUM(OD.Quantity * OD.UnitPrice) AS Total_Amount,

           MAX(CASE WHEN P.Category = 'Electronics' THEN 1 ELSE 0 END) AS Ordered_Electronics,

           CASE WHEN COUNT(DISTINCT OD.ProductID) > 3 THEN 1 ELSE 0 END AS BoughtMoreThan3DifferentItems

    FROM Customers C
    JOIN Orders O         ON C.CustomerID = O.CustomerID
    JOIN OrdersDetails OD ON OD.OrderID = O.OrderID
    JOIN Products P       ON P.ProductID = OD.ProductID
    GROUP BY C.CustomerID, C.CustomerName, O.OrderID, O.OrderDate
)
SELECT C.CustomerID, C.CustomerName,
       COUNT(OS.OrderID)                                   AS Total_Orders,
       SUM(OS.Total_Amount)                                AS Total_Amount,
       CAST(MAX(OS.Ordered_Electronics) AS BIT)            AS Ordered_Electronics,
       CAST(MAX(OS.BoughtMoreThan3DifferentItems) AS BIT)  AS BoughtMoreThan3DifferentItems,
       MIN(OS.OrderDate)                                   AS FirstOrder,
       AVG(OS.Total_Amount)                                AS AvgAmount
FROM Customers C
LEFT JOIN Order_Stats OS ON C.CustomerID = OS.CustomerID
GROUP BY C.CustomerID, C.CustomerName;





