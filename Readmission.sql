
USE hospitalproject;
GO

SELECT TOP 3 *
FROM hospital_readmissions

SELECT COUNT (*) AS total_pateints
FROM hospital_readmissions

SELECT readmitted_30_days, COUNT(*) AS patients
FROM hospital_readmissions
GROUP BY readmitted_30_days

SELECT discharge_destination, COUNT (*) AS patients
FROM hospital_readmissions
GROUP BY discharge_destination;

SELECT discharge_destination, 
   COUNT (*) AS patients,
   SUM (CAST(readmitted_30_days AS INT )) AS readmitted
FROM hospital_readmissions
GROUP BY discharge_destination;

SELECT discharge_destination,
       COUNT(*) AS patients,
       SUM(CAST(readmitted_30_days AS INT)) AS readmitted,
       ROUND(100.0 * SUM(CAST(readmitted_30_days AS INT)) / COUNT(*), 2) AS readmission_rate_pct
FROM hospital_readmissions
GROUP BY discharge_destination
ORDER BY readmission_rate_pct DESC;


SELECT diabetes,
       COUNT(*) AS patients,
       SUM(CAST(readmitted_30_days AS INT)) AS readmitted,
       ROUND(100.0 * SUM(CAST(readmitted_30_days AS INT)) / COUNT(*), 2) AS readmission_rate_pct
FROM hospital_readmissions
GROUP BY diabetes
ORDER BY readmission_rate_pct DESC;

SELECT hypertension,
       COUNT(*) AS patients,
       SUM(CAST(readmitted_30_days AS INT)) AS readmitted,
       ROUND(100.0 * SUM(CAST(readmitted_30_days AS INT)) / COUNT(*), 2) AS readmission_rate_pct
FROM hospital_readmissions
GROUP BY hypertension
ORDER BY readmission_rate_pct DESC;

SELECT TOP 5 blood_pressure,
    CAST(left (blood_pressure, CHARINDEX('/', blood_pressure) -1 )as int) as systolic,
    CAST(substring (blood_pressure, CHARINDEX('/', blood_pressure) +1 ,10)as int) as diastolic
from hospital_readmissions;

ALTER TABLE hospital_readmissions
ADD systolic INT, diastolic INT

UPDATE  hospital_readmissions
SET systolic = CAST(left (blood_pressure, CHARINDEX('/', blood_pressure) -1 )as int) ,
    diastolic = CAST(substring (blood_pressure, CHARINDEX('/', blood_pressure) +1 ,10)as int) 

SELECT readmitted_30_days,
       COUNT(*) AS patients,
       ROUND(AVG(CAST(systolic AS FLOAT)), 2) AS avg_systolic,
       ROUND(AVG(CAST(diastolic AS FLOAT)), 2) AS avg_diastolic,
       ROUND(AVG(CAST(age AS FLOAT)), 2) AS avg_age,
       ROUND(AVG(CAST(bmi AS FLOAT)), 2) AS avg_bmi,
       ROUND(AVG(CAST(cholesterol AS FLOAT)), 2) AS avg_cholesterol,
       ROUND(AVG(CAST(medication_count AS FLOAT)), 2) AS avg_medications,
       ROUND(AVG(CAST(length_of_stay AS FLOAT)), 2) AS avg_stay

FROM hospital_readmissions
GROUP BY readmitted_30_days;

SELECT discharge_destination,
       diabetes,
       COUNT(*) AS patients,
       SUM(CAST(readmitted_30_days AS INT)) AS readmitted,
       ROUND(100.0 * SUM(CAST(readmitted_30_days AS INT)) / COUNT(*), 2) AS readmission_rate_pct
FROM hospital_readmissions
GROUP BY discharge_destination, diabetes
ORDER BY readmission_rate_pct DESC;




