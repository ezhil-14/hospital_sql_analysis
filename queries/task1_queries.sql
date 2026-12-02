USE [SQL Learning]
GO

SELECT [admission_id]
      ,[patient_id]
      ,[admit_date]
      ,[discharge_date]
      ,[department]
      ,[total_cost]
  FROM [dbo].[admissions]

GO

----------------------------------------------------Task 1-----------------------------------------------------
----------------------------------------------------
WITH hospital_summary AS (
						SELECT
							department,
							COUNT(admission_id)	AS total_admissions,
							SUM(total_cost) AS dept_total,
							ROUND(AVG(total_cost), 2)AS avg_cost
						FROM admissions
						GROUP BY department
)

SELECT 
		department,
		total_admissions,
		dept_total,
		avg_cost
FROM hospital_summary
WHERE dept_total > 60000
ORDER BY dept_total DESC;




-----------------------------------------------Finding Data Type of the Columns-----------------------------------------------------------------------
SELECT 
		TABLE_NAME, COLUMN_NAME, DATA_TYPE,
		CHARACTER_MAXIMUM_LENGTH, NUMERIC_PRECISION, NUMERIC_SCALE, IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME IN ('admissions', 'patients')
ORDER BY TABLE_NAME, ORDINAL_POSITION;



--------------------------------------------------To Change the Data Type of the Columns--------------------------------------------------------
ALTER TABLE admissions ALTER COLUMN admission_id INT NOT NULL;

ALTER TABLE admissions ADD PRIMARY KEY (admission_id);






-----------------------------------------------Finding the Foreign Keys in the Table-----------------------------------------------------------
ALTER TABLE admissions
ADD FOREIGN KEY (patient_id) REFERENCES patients(patient_id);


SELECT OBJECT_NAME(parent_object_id) AS table_name, type_desc
FROM sys.objects
WHERE type IN ('PK', 'FK');









