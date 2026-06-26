/* -----------------------------------------------------
   Query 1: Total Number of Records

   Purpose:
   Verify that all records were imported successfully
   into PostgreSQL.
----------------------------------------------------- */

SELECT COUNT(*) AS total_patients
FROM stroke_data;
/* -----------------------------------------------------
   Query 2: Stroke vs Non-Stroke Distribution

   Purpose:
   Find how many patients had a stroke and how many
   did not have a stroke.

   Business Question:
   What is the overall distribution of stroke cases?
----------------------------------------------------- */

SELECT
    stroke,
    COUNT(*) AS patient_count
FROM stroke_data
GROUP BY stroke;
/* -----------------------------------------------------
   Query 3: Stroke Percentage Distribution

   Purpose:
   Calculate percentage of stroke and non-stroke
   patients.

   Business Question:
   What percentage of patients suffered a stroke?
----------------------------------------------------- */

SELECT
    stroke,
    COUNT(*) AS patient_count,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM stroke_data),
        2
    ) AS percentage
FROM stroke_data
GROUP BY stroke;
/* -----------------------------------------------------
   Query 4: Stroke Cases by Gender

   Purpose:
   Analyze stroke occurrence among male and female patients.

   Business Question:
   Which gender has a higher number of stroke cases?
----------------------------------------------------- */

SELECT
    gender,
    COUNT(*) AS total_patients,
    SUM(stroke) AS stroke_cases
FROM stroke_data
GROUP BY gender
ORDER BY stroke_cases DESC;
/* -----------------------------------------------------
   Query 5: Stroke Rate by Gender

   Purpose:
   Calculate the percentage of stroke cases within each gender.

   Business Question:
   Which gender has a higher stroke rate?
----------------------------------------------------- */
/* -----------------------------------------------------
   Query 6: Stroke Risk by Age Group

   Purpose:
   Categorize patients into age groups and calculate
   stroke occurrence.

   Business Question:
   Which age group is most affected by stroke?
----------------------------------------------------- */

SELECT
    CASE
        WHEN age < 20 THEN 'Below 20'
        WHEN age BETWEEN 20 AND 39 THEN '20-39'
        WHEN age BETWEEN 40 AND 59 THEN '40-59'
        WHEN age BETWEEN 60 AND 79 THEN '60-79'
        ELSE '80+'
    END AS age_group,

    COUNT(*) AS total_patients,

    SUM(stroke) AS stroke_cases,

    ROUND(
        SUM(stroke) * 100.0 / COUNT(*),
        2
    ) AS stroke_percentage

FROM stroke_data

GROUP BY age_group

ORDER BY stroke_percentage DESC;

SELECT
    gender,
    COUNT(*) AS total_patients,
    SUM(stroke) AS stroke_cases,
    ROUND(
        SUM(stroke) * 100.0 / COUNT(*),
        2
    ) AS stroke_percentage
FROM stroke_data
GROUP BY gender
ORDER BY stroke_percentage DESC;
/* -----------------------------------------------------
   Query 6: Stroke Risk by Age Group

   Purpose:
   Categorize patients into age groups and calculate
   stroke occurrence.

   Business Question:
   Which age group is most affected by stroke?
----------------------------------------------------- */

SELECT
    CASE
        WHEN age < 20 THEN 'Below 20'
        WHEN age BETWEEN 20 AND 39 THEN '20-39'
        WHEN age BETWEEN 40 AND 59 THEN '40-59'
        WHEN age BETWEEN 60 AND 79 THEN '60-79'
        ELSE '80+'
    END AS age_group,

    COUNT(*) AS total_patients,

    SUM(stroke) AS stroke_cases,

    ROUND(
        SUM(stroke) * 100.0 / COUNT(*),
        2
    ) AS stroke_percentage

FROM stroke_data

GROUP BY age_group

ORDER BY stroke_percentage DESC;
/* -----------------------------------------------------
   Query 7: Hypertension vs Stroke

   Purpose:
   Determine whether hypertension increases
   stroke risk.

   Business Question:
   Do patients with hypertension have a higher
   chance of stroke?
----------------------------------------------------- */

SELECT
    hypertension,
    COUNT(*) AS total_patients,
    SUM(stroke) AS stroke_cases,
    ROUND(
        SUM(stroke) * 100.0 / COUNT(*),
        2
    ) AS stroke_percentage
FROM stroke_data
GROUP BY hypertension
ORDER BY stroke_percentage DESC;
/* -----------------------------------------------------
   Query 8: Heart Disease vs Stroke

   Purpose:
   Analyze the relationship between heart disease
   and stroke occurrence.

   Business Question:
   Does heart disease increase stroke risk?
----------------------------------------------------- */

SELECT
    heart_disease,
    COUNT(*) AS total_patients,
    SUM(stroke) AS stroke_cases,
    ROUND(
        SUM(stroke) * 100.0 / COUNT(*),
        2
    ) AS stroke_percentage
FROM stroke_data
GROUP BY heart_disease
ORDER BY stroke_percentage DESC;
/* -----------------------------------------------------
   Query 9: Smoking Status vs Stroke

   Purpose:
   Analyze the relationship between smoking habits
   and stroke occurrence.

   Business Question:
   Which smoking category has the highest stroke risk?
----------------------------------------------------- */

SELECT
    smoking_status,
    COUNT(*) AS total_patients,
    SUM(stroke) AS stroke_cases,
    ROUND(
        SUM(stroke) * 100.0 / COUNT(*),
        2
    ) AS stroke_percentage
FROM stroke_data
GROUP BY smoking_status
ORDER BY stroke_percentage DESC;
/* -----------------------------------------------------
   Query 10: Marital Status vs Stroke

   Purpose:
   Analyze whether marital status is associated
   with stroke occurrence.

   Business Question:
   Do married individuals have a higher stroke risk?
----------------------------------------------------- */

SELECT
    ever_married,
    COUNT(*) AS total_patients,
    SUM(stroke) AS stroke_cases,
    ROUND(
        SUM(stroke) * 100.0 / COUNT(*),
        2
    ) AS stroke_percentage
FROM stroke_data
GROUP BY ever_married
ORDER BY stroke_percentage DESC;
/* -----------------------------------------------------
   Query 11: Work Type vs Stroke

   Purpose:
   Analyze stroke occurrence across different
   employment categories.

   Business Question:
   Which work category has the highest stroke risk?
----------------------------------------------------- */

SELECT
    work_type,
    COUNT(*) AS total_patients,
    SUM(stroke) AS stroke_cases,
    ROUND(
        SUM(stroke) * 100.0 / COUNT(*),
        2
    ) AS stroke_percentage
FROM stroke_data
GROUP BY work_type
ORDER BY stroke_percentage DESC;
/* -----------------------------------------------------
   Query 12: Residence Type vs Stroke

   Purpose:
   Compare stroke occurrence between urban and rural
   residents.

   Business Question:
   Does place of residence affect stroke risk?
----------------------------------------------------- */

SELECT
    "Residence_type",
    COUNT(*) AS total_patients,
    SUM(stroke) AS stroke_cases,
    ROUND(
        SUM(stroke) * 100.0 / COUNT(*),
        2
    ) AS stroke_percentage
FROM stroke_data
GROUP BY "Residence_type"
ORDER BY stroke_percentage DESC;
/* -----------------------------------------------------
   Query 13: Average BMI by Stroke Status

   Purpose:
   Compare average BMI between stroke and non-stroke
   patients.

   Business Question:
   Do stroke patients have a higher BMI?
----------------------------------------------------- */

SELECT
    stroke,
    ROUND(AVG(bmi)::numeric, 2) AS average_bmi
FROM stroke_data
GROUP BY stroke
ORDER BY stroke DESC;
/* -----------------------------------------------------
   Query 14: Average Glucose Level by Stroke Status

   Purpose:
   Compare average glucose levels between stroke
   and non-stroke patients.

   Business Question:
   Do stroke patients have higher glucose levels?
----------------------------------------------------- */

SELECT
    stroke,
    ROUND(AVG(avg_glucose_level)::numeric, 2) AS average_glucose
FROM stroke_data
GROUP BY stroke
ORDER BY stroke DESC;