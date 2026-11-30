CREATE TABLE orders (
    order_id      NUMBER(12,0),
    order_date    DATE,
    order_mode    VARCHAR2(8 BYTE),
    customer_id   NUMBER(6,0),
    order_status  NUMBER(2,0),
    order_total   NUMBER(8,2) DEFAULT 0,
    sales_rep_id  NUMBER(6,0),
    promotion_id  NUMBER(6,0),
    CONSTRAINT pk_orders PRIMARY KEY (order_id),
    CONSTRAINT ck_order_mode CHECK (order_mode IN ('direct', 'online'))
);

SELECT column_name, data_type, data_length, data_precision, data_scale, data_default
  FROM user_tab_columns
 WHERE table_name = 'ORDERS'
 ORDER BY column_id;

SELECT constraint_name, constraint_type, search_condition_vc
  FROM user_constraints
 WHERE table_name = 'ORDERS';
