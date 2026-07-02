CREATE DATABASE ocd_project;
USE ocd_project;

CREATE TABLE ocd_patients (
    patient_id INT PRIMARY KEY,
    age INT,
    gender VARCHAR(20),
    ethnicity VARCHAR(50),
    marital_status VARCHAR(30),
    education_level VARCHAR(50),
    diagnosis_date DATE,
    duration_symptoms_months INT,
    previous_diagnoses VARCHAR(100),
    family_history_ocd VARCHAR(10),
    obsession_type VARCHAR(50),
    compulsion_type VARCHAR(50),
    ybocs_obsessions INT,
    ybocs_compulsions INT,
    depression_diagnosis VARCHAR(10),
    anxiety_diagnosis VARCHAR(10),
    medications VARCHAR(50)
);

SELECT * FROM ocd_patients;

-- 1. Count & % of Female vs Male patients + Avg Obsession Score by Gender
 WITH data AS (
    SELECT
        gender,
        COUNT(patient_id) AS total_patient,
        AVG(ybocs_obsessions) AS avg_obs_score
    FROM ocd_patients
    GROUP BY gender
)
SELECT
    SUM(CASE WHEN gender = 'Female' THEN total_patient ELSE 0 END) AS count_female,
    SUM(CASE WHEN gender = 'Male' THEN total_patient ELSE 0 END) AS count_male,
    SUM(CASE WHEN gender = 'Female' THEN total_patient ELSE 0 END)
        / (SUM(CASE WHEN gender = 'Female' THEN total_patient ELSE 0 END)
         + SUM(CASE WHEN gender = 'Male' THEN total_patient ELSE 0 END)) * 100 AS pct_female,
    SUM(CASE WHEN gender = 'Male' THEN total_patient ELSE 0 END)
        / (SUM(CASE WHEN gender = 'Female' THEN total_patient ELSE 0 END)
         + SUM(CASE WHEN gender = 'Male' THEN total_patient ELSE 0 END)) * 100 AS pct_male
FROM data;

-- 2. Count of patients by Ethnicity + their Average Obsession Score

SELECT
    ethnicity,
    COUNT(patient_id) AS total_patient,
    AVG(ybocs_obsessions) AS avg_obs_score
FROM ocd_patients
GROUP BY ethnicity
ORDER BY avg_obs_score ASC;

-- 3. Number of people diagnosed with OCD, Month over Month

SELECT
    DATE_FORMAT(diagnosis_date, '%Y-%m-01') AS month,
    COUNT(patient_id) AS total_patients
FROM ocd_patients
GROUP BY DATE_FORMAT(diagnosis_date, '%Y-%m-01')
ORDER BY month;
 
-- Alternate readable format (e.g. 2016/July)
SELECT
    DATE_FORMAT(diagnosis_date, '%Y/%M') AS year_month,
    COUNT(patient_id) AS total_patient
FROM ocd_patients
GROUP BY DATE_FORMAT(diagnosis_date, '%Y/%M');

-- 4. Most common Obsession Type (count) + its Average Obsession Score

SELECT
    obsession_type,
    COUNT(patient_id) AS total_patient,
    AVG(ybocs_obsessions) AS avg_obs_score
FROM ocd_patients
GROUP BY obsession_type
ORDER BY total_patient DESC;
 
-- 5. Most common Compulsion Type (count) + its Average Obsession Score

SELECT
    compulsion_type,
    COUNT(patient_id) AS total_patient,
    AVG(ybocs_obsessions) AS avg_obs_score
FROM ocd_patients
GROUP BY compulsion_type
ORDER BY total_patient DESC;