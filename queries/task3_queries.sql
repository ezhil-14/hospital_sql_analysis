-- Task 3: Which patients were treated in several departments?
-- Counts distinct departments per patient; returns patients seen in 2 or more.
-- Result: 7 patients, Michael Brown first with 3 departments.

WITH severe_patients AS (
    SELECT patient_id,
           COUNT(DISTINCT department) AS departments
    FROM admissions
    GROUP BY patient_id
)
SELECT p.name,
       sp.patient_id,
       sp.departments
FROM severe_patients sp
JOIN patients p
ON p.patient_id = sp.patient_id
WHERE sp.departments >= 2
ORDER BY sp.departments DESC;
