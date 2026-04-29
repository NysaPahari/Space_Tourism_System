CONNECT appuser/appuser123@//localhost/XEPDB1;
SELECT 
    sa.AgencyName,
    tp.PackageName,
    COUNT(b.BookingID) AS Total_Bookings,
    SUM(CASE WHEN p.PaymentType != 'REFUND' THEN p.Amount ELSE 0 END) AS Total_Revenue,
    SUM(CASE WHEN p.PaymentType = 'REFUND' THEN p.Amount ELSE 0 END) AS Total_Refunded,
    (SUM(CASE WHEN p.PaymentType != 'REFUND' THEN p.Amount ELSE 0 END) - 
     SUM(CASE WHEN p.PaymentType = 'REFUND' THEN p.Amount ELSE 0 END)) AS Net_Income
FROM space_agencies sa
JOIN travel_packages tp ON sa.AgencyID = tp.AgencyID
LEFT JOIN bookings b ON tp.PackageID = b.PackageID
LEFT JOIN payments p ON b.BookingID = p.BookingID
GROUP BY sa.AgencyName, tp.PackageName
ORDER BY Net_Income DESC;


SELECT 
    tp.PackageName,
    tp.MaxSeats,
    COUNT(b.BookingID) AS Seats_Booked,
    (tp.MaxSeats - COUNT(b.BookingID)) AS Seats_Available,
    ROUND((COUNT(b.BookingID) / tp.MaxSeats) * 100, 2) || '%' AS Utilization_Rate,
    CASE 
        WHEN COUNT(b.BookingID) >= tp.MaxSeats THEN 'SOLD OUT'
        WHEN (COUNT(b.BookingID) / tp.MaxSeats) > 0.8 THEN 'High Demand'
        ELSE 'Open Slots'
    END AS Demand_Status
FROM travel_packages tp
LEFT JOIN bookings b ON tp.PackageID = b.PackageID AND b.Status != 'CANCELLED'
GROUP BY tp.PackageName, tp.MaxSeats
ORDER BY Seats_Booked DESC;

SELECT 
    b.BookingID,
    c.Name AS Customer_Name,
    b.CancelledDate,
    b.RefundProcessedDate,
    TRUNC(b.RefundProcessedDate - b.CancelledDate) AS Days_To_Process_Refund,
    b.RefundAmount
FROM bookings b
JOIN customers c ON b.CustomerID = c.CustomerID
WHERE b.Status = 'REFUNDED'
  AND b.CancelledDate IS NOT NULL
  AND b.RefundProcessedDate IS NOT NULL;

SELECT 
    c.Name AS Astronaut_Name,
    c.Phone,
    c.Email,
    tp.PackageName,
    tp.Destination,
    sa.AgencyName
FROM bookings b
JOIN customers c ON b.CustomerID = c.CustomerID
JOIN travel_packages tp ON b.PackageID = tp.PackageID
JOIN space_agencies sa ON tp.AgencyID = sa.AgencyID
WHERE b.Status = 'READY FOR TRAVEL'
ORDER BY tp.Destination;