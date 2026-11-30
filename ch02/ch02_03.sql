CREATE TABLE promotions (
    promo_id    NUMBER(6,0),
    promo_name  VARCHAR2(20),
    CONSTRAINT pk_promotions PRIMARY KEY (promo_id)
);

SELECT CAST(column_name AS VARCHAR2(15)) AS col_name,
       data_type, data_length, data_precision, data_scale
  FROM user_tab_columns
 WHERE table_name = 'PROMOTIONS'
 ORDER BY column_id;

SELECT CAST(constraint_name AS VARCHAR2(20)) AS cons_name,
       constraint_type
  FROM user_constraints
 WHERE table_name = 'PROMOTIONS';
