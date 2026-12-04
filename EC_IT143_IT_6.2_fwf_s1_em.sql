USE EC_IT143_DA;
GO

/*****************************************************************************************************************
NAME:    EC_IT143_6.2_fwf_fn_em
PURPOSE: Part 1 of 2 - Walks through Steps 1-8 to extract the first name from ContactName and create
         dbo.udf_parse_first_name on dbo.t_w3_schools_customers.
MODIFICATION LOG:
Ver      Date        Author        Description
-----   ----------   -----------   -------------------------------------------------------------------------------
1.0     12/03/2026   EM            1. First Name scalar UDF workflow (Steps 1-8) for Fun with Functions
RUNTIME: 
~1s
NOTES: 
Uses CHARINDEX and LEFT to extract text before the first space.
******************************************************************************************************************/

-- Step 1: Start with a question (EC_IT143_6.2_fwf_s1_em.sql)
-- Q: How do I extract the first name from the ContactName column in dbo.t_w3_schools_customers?

-- Step 2: Begin creating an answer (EC_IT143_6.2_fwf_s2_em.sql)
-- A: ContactName stores full names separated by a space.
-- Next step: Query ContactName and locate the space position using CHARINDEX.

-- Step 3: Create an ad hoc SQL query (EC_IT143_6.2_fwf_s3_em.sql)
SELECT ContactName
FROM dbo.t_w3_schools_customers;
GO

-- Step 4: Research and test a solution (EC_IT143_6.2_fwf_s4_em.sql)
-- Research source: https://stackoverflow.com/questions/5145791/extracting-first-name-and-last-name
SELECT ContactName,
       LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS first_name
FROM dbo.t_w3_schools_customers;
GO

-- Step 5: Create user-defined scalar function (EC_IT143_6.2_fwf_s5_em.sql)
CREATE OR ALTER FUNCTION dbo.udf_parse_first_name (@v_combined_name AS VARCHAR(500))
RETURNS VARCHAR(100)
AS
BEGIN
    DECLARE @v_first_name AS VARCHAR(100);
    SET @v_first_name = LEFT(@v_combined_name, CHARINDEX(' ', @v_combined_name + ' ') - 1);
    RETURN @v_first_name;
END;
GO

-- Step 6: Compare UDF results to ad hoc query results (EC_IT143_6.2_fwf_s6_em.sql)
SELECT ContactName,
       LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS ad_hoc_first_name,
       dbo.udf_parse_first_name(ContactName) AS udf_first_name
FROM dbo.t_w3_schools_customers;
GO

-- Step 7: Perform a "0 results expected" test (EC_IT143_6.2_fwf_s7_em.sql)
WITH s1 AS (
    SELECT ContactName,
           LEFT(ContactName, CHARINDEX(' ', ContactName + ' ') - 1) AS ad_hoc_first_name,
           dbo.udf_parse_first_name(ContactName) AS udf_first_name
    FROM dbo.t_w3_schools_customers
)
SELECT s1.*
FROM s1
WHERE s1.ad_hoc_first_name <> s1.udf_first_name; -- Expected: 0 rows
GO

-- Step 8: Ask the next question (EC_IT143_6.2_fwf_s8_em.sql)
-- Q: How do I extract the last name from the ContactName column in dbo.t_w3_schools_customers?
GO