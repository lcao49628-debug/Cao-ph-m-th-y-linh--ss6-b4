SELECT 
    hotel_id,
    COUNT(*) AS completed_count,
    AVG(total_price) AS avg_price
FROM bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
HAVING 
    COUNT(*) >= 50
    AND AVG(total_price) > 3000000;