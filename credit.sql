CREATE DATABASE ccdb;
USE ccdb;

ALTER TABLE cc_detail
RENAME COLUMN ï»¿Client_Num TO Client_Num;

ALTER TABLE customer_detail
RENAME COLUMN ï»¿Client_Num TO Client_Num;

DESCRIBE cc_detail;

ALTER TABLE cc_detail
MODIFY COLUMN Week_Start_Date DATE;
SELECT Week_Start_Date FROM CC_DETAIL;

ALTER TABLE cc_detail ADD COLUMN temp_date DATE;
SET SQL_SAFE_UPDATES=0;
UPDATE cc_detail
SET temp_date = STR_TO_DATE(Week_Start_Date, "%d-%m-%Y");
ALTER TABLE cc_detail DROP COLUMN Week_Start_Date;
ALTER TABLE cc_detail CHANGE COLUMN temp_date Week_Start_Date DATE;

DESCRIBE customer_detail;
select count(*) from cc_detail;
select count(*) from customer_detail;




