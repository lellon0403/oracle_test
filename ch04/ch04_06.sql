SELECT cust_name,
       cust_year_of_birth,
       CASE WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 10 THEN '10세 미만'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 20 THEN '10대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 30 THEN '20대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 40 THEN '30대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 50 THEN '40대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 60 THEN '50대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 70 THEN '60대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 80 THEN '70대'
            WHEN TO_CHAR(SYSDATE, 'YYYY') - cust_year_of_birth < 90 THEN '80대'
            ELSE '90대 이상'
       END AS generation
  FROM customers;
