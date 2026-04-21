SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;


-- Vì sao sai?
-- Thứ tự thực thi của SQL là:

-- FROM
-- WHERE
-- GROUP BY
-- HAVING
-- SELECT

-- SUM() là hàm tổng hợp (aggregate function), chỉ được tính sau khi GROUP BY chạy xong.

-- Nhưng WHERE chạy trước GROUP BY, nên tại thời điểm đó:

-- Database chưa biết SUM(total_price) là gì
-- gây lỗi cú pháp