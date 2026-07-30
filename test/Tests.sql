-- Queries to text silver.crm_cust_info

SELECT
cst_id,
count(*)
from silver.crm_cust_info
group by cst_id
having count(*) > 1 or cst_id is null

--check for  unwanted spaces in first name

SELECT cst_firstname from silver.crm_cust_info
WHERE cst_firstname ! = trim (cst_firstname)

  --check for  unwanted spaces in Last name
SELECT cst_lastname from silver.crm_cust_info
WHERE cst_lastname ! = trim (cst_lastname)

--check for unwanted spaces in gender
SELECT cst_gndr from silver.crm_cust_info
WHERE cst_gndr != trim(cst_gndr)

--  Lets check the values in marital status col

SELECT DISTINCT cst_marital_status
from silver.crm_cust_info;
