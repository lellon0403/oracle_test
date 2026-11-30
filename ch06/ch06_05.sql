SELECT a.department_id, a.department_name
  FROM departments a
 WHERE EXISTS ( SELECT 1
                  FROM job_history b
                 WHERE a.department_id = b.department_id );

SELECT a.department_id, a.department_name
  FROM departments a
 WHERE a.department_id IN ( SELECT department_id
                              FROM job_history );
