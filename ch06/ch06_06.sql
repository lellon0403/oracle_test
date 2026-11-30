WITH emp_sale AS (
     SELECT SUBSTR(a.sales_month, 1, 4) AS years,
            a.employee_id,
            SUM(a.amount_sold)          AS amount_sold
       FROM sales a, customers b, countries c
      WHERE a.cust_id    = b.cust_id
        AND b.country_id = c.country_id
        AND c.country_name = 'Italy'
      GROUP BY SUBSTR(a.sales_month, 1, 4), a.employee_id
),
year_sale AS (
     SELECT years,
            MAX(amount_sold) AS max_sold,
            MIN(amount_sold) AS min_sold
       FROM emp_sale
      GROUP BY years
)
SELECT e.years,
       CASE WHEN e.amount_sold = y.max_sold THEN '최대매출' ELSE '최소매출' END AS 구분,
       e.employee_id,
       m.emp_name,
       e.amount_sold
  FROM emp_sale e, year_sale y, employees m
 WHERE e.years = y.years
   AND e.amount_sold IN (y.max_sold, y.min_sold)
   AND e.employee_id = m.employee_id(+)
 ORDER BY e.years, 구분;
