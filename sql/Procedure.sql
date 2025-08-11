DELIMITER //
CREATE PROCEDURE get_leave_summary()
BEGIN
  SELECT e.name,
         SUM(DATEDIFF(l.end_date, l.start_date) + 1) AS total_days,
         CASE
           WHEN SUM(DATEDIFF(l.end_date, l.start_date) + 1) > 30 THEN 'Red Zone'
           ELSE 'Green Zone'
         END AS zone
  FROM employees e
  JOIN leave_requests l ON e.emp_id = l.emp_id
  GROUP BY e.name;
END //
DELIMITER ;
