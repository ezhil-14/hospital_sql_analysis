-----------------------------------------------------------------Task 2-----------------------------------------------------
---Find which department keeps the patient longest
---Average length of stay per department, only departments over 5 days.
WITH dep_avg_stay AS(
					SELECT
					department,
					AVG(DATEDIFF(day, admit_date, discharge_date) * 1.0) AS Avg_Length_of_Stay
					FROM admissions
					GROUP BY department
)

SELECT 
	department,
	CAST(Avg_Length_of_Stay AS DECIMAL(5, 2)) AS avg_los
FROM dep_avg_stay
WHERE Avg_Length_of_Stay > 5
ORDER BY Avg_Length_of_Stay DESC;

