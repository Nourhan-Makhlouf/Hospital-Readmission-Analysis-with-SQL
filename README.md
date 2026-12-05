# Hospital Readmission Analysis with SQL

Exploratory SQL analysis of a hospital dataset to understand which patient factors are linked to **30-day readmission**.

## Objective

Use SQL Server (T-SQL) to explore patient records and answer:

- How many patients were readmitted within 30 days?
- Does the **discharge destination** affect readmission rate?
- Are **diabetes** and **hypertension** associated with higher readmission?
- How do readmitted patients differ in vitals, age, BMI, cholesterol, medications, and length of stay?

## Tools

- Microsoft SQL Server (T-SQL)
- SQL Server Management Studio (SSMS)

## Dataset

Table: `hospital_readmissions` (database: `hospitalproject`)

| Column | Description |
|---|---|
| `age` | Patient age |
| `blood_pressure` | Blood pressure as text (e.g. `120/80`) |
| `bmi` | Body mass index |
| `cholesterol` | Cholesterol level |
| `diabetes` | Diabetes status |
| `hypertension` | Hypertension status |
| `medication_count` | Number of medications |
| `length_of_stay` | Length of hospital stay |
| `discharge_destination` | Where the patient went after discharge |
| `readmitted_30_days` | Whether the patient was readmitted within 30 days (0/1) |

## Analysis Steps

1. **Data check** – previewed rows (`TOP`) and counted total patients.
2. **Target distribution** – counted readmitted vs. not readmitted patients.
3. **Readmission rate by discharge destination** – patients, readmitted count, and rate (%).
4. **Readmission rate by condition** – same breakdown for diabetes and hypertension.
5. **Feature engineering** – split `blood_pressure` (text like `120/80`) into numeric `systolic` and `diastolic` columns using `CHARINDEX`, `LEFT`, `SUBSTRING`, and `CAST`; added them to the table with `ALTER TABLE` + `UPDATE`.
6. **Profile comparison** – compared average age, BMI, cholesterol, blood pressure, medication count, and length of stay between readmitted and non-readmitted patients.
7. **Combined view** – readmission rate by discharge destination **and** diabetes together.

## SQL Concepts Used

- `SELECT`, `TOP`, `GROUP BY`, `ORDER BY`
- Aggregates: `COUNT`, `SUM`, `AVG`
- `CAST` and `ROUND`
- String functions: `LEFT`, `SUBSTRING`, `CHARINDEX`
- `ALTER TABLE` and `UPDATE`
- Rate calculation: `100.0 * SUM(readmitted) / COUNT(*)`

## Key Findings

> Fill this in after running the queries on your data, for example:
> - Discharge destination with the highest readmission rate: _…_
> - Readmission rate for diabetic vs. non-diabetic patients: _…_
> - Readmitted patients had higher/lower average _…_ than non-readmitted patients.

## How to Run

1. Create a database named `hospitalproject` and import the dataset into a table called `hospital_readmissions`.
2. Open `Readmission.sql` in SSMS.
3. Run the queries one section at a time.

## Files

- `Readmission.sql` – all queries used in the analysis
- `README.md` – project description

## Author

**Nourhan Makhlouf** – aspiring healthcare data scientist
