CREATE SEQUENCE orders_seq
    INCREMENT BY 1
    START WITH 1000
    MINVALUE 1
    MAXVALUE 99999999
    NOCYCLE
    NOCACHE;

SELECT CAST(sequence_name AS VARCHAR2(15)) AS seq_name,
       min_value, max_value, increment_by, last_number
  FROM user_sequences
 WHERE sequence_name = 'ORDERS_SEQ';

SELECT orders_seq.NEXTVAL FROM dual;
