CREATE TABLE order_items (
    order_id      NUMBER(12,0),
    line_item_id  NUMBER(3,0),
    product_id    NUMBER(3,0),
    unit_price    NUMBER(8,2) DEFAULT 0,
    quantity      NUMBER(8,0) DEFAULT 0,
    CONSTRAINT pk_order_items PRIMARY KEY (order_id, line_item_id)
);

SELECT CAST(column_name AS VARCHAR2(15)) AS col_name,
       data_type, data_precision, data_scale,
       data_default
  FROM user_tab_columns
 WHERE table_name = 'ORDER_ITEMS'
 ORDER BY column_id;

SELECT CAST(a.constraint_name AS VARCHAR2(20)) AS cons_name,
       a.constraint_type,
       CAST(b.column_name AS VARCHAR2(15)) AS col_name
  FROM user_constraints a, user_cons_columns b
 WHERE a.constraint_name = b.constraint_name
   AND a.table_name = 'ORDER_ITEMS'
 ORDER BY b.position;
