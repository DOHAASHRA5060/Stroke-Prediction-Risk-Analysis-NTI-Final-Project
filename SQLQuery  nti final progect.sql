 SELECT *
 FROM stroke 

 -- 1:Count of stroke and non-stroke cases (overall)

SELECT stroke, COUNT(*) AS count
FROM stroke
GROUP BY stroke;


--2:Stroke cases by age group: who is most at risk?

SELECT
    CASE
        WHEN age < 30 THEN 'less than 30'
        WHEN age BETWEEN 30 AND 50 THEN 'from 30 to 50'
        WHEN age BETWEEN 51 AND 70 THEN 'from 51 to 70'
        ELSE 'greater than 70'
    END AS age_group,
    COUNT(*) AS total_people,
    SUM(CASE WHEN stroke = 1 THEN 1 ELSE 0 END) AS stroke_cases
FROM stroke
GROUP BY
    CASE
        WHEN age < 30 THEN 'less than 30'
        WHEN age BETWEEN 30 AND 50 THEN 'from 30 to 50'
        WHEN age BETWEEN 51 AND 70 THEN  'from 51 to 70'
        ELSE 'greater than 70'
    END;


--3:Are people with hypertension more likely to have a stroke?

	SELECT
    hypertension,
    COUNT(*) AS total,
    SUM(CASE WHEN stroke = 1 THEN 1 ELSE 0 END) AS stroke_cases
FROM stroke
GROUP BY hypertension;

--4:Stroke cases by smoking status: is there a link?

SELECT
    smoking_status,
    COUNT(*) AS total,
    SUM(CASE WHEN stroke = 1 THEN 1 ELSE 0 END) AS stroke_cases
FROM stroke
GROUP BY smoking_status;

--5:Is there a relationship between work type and stroke?

SELECT
    work_type,
    COUNT(*) AS total_people,
    SUM(CASE WHEN stroke = 1 THEN 1 ELSE 0 END) AS stroke_cases
FROM stroke
GROUP BY work_type;

--6:Does place of residence (Urban or Rural) affect stroke risk?

SELECT
    Residence_type,
    COUNT(*) AS total,
    SUM(CASE WHEN stroke = 1 THEN 1 ELSE 0 END) AS stroke_cases
FROM stroke
GROUP BY Residence_type;

--7:Stroke cases by marital status: Does being married affect stroke risk?

SELECT
    ever_married,
    COUNT(*) AS total,
    SUM(CASE WHEN stroke = 1 THEN 1 ELSE 0 END) AS stroke_cases
FROM stroke
GROUP BY ever_married;

--8: Top 10 highest glucose levels among stroke patients
SELECT TOP 10
    id,
    age,
    avg_glucose_level,
    bmi,
    smoking_status
FROM stroke
WHERE stroke = 1
ORDER BY avg_glucose_level DESC;


--9:Does BMI (Body Mass Index) have a relationship with stroke risk?
SELECT
    CASE
        WHEN bmi < 18.5 THEN 'Underweight'
        WHEN bmi BETWEEN 18.5 AND 24.9 THEN 'Normal'
        WHEN bmi BETWEEN 25 AND 29.9 THEN 'Overweight'
        ELSE 'Obese'
    END AS bmi_category,
    COUNT(*) AS total,
    SUM(CASE WHEN stroke = 1 THEN 1 ELSE 0 END) AS stroke_cases
FROM stroke
WHERE bmi IS NOT NULL
GROUP BY
    CASE
        WHEN bmi < 18.5 THEN 'Underweight'
        WHEN bmi BETWEEN 18.5 AND 24.9 THEN 'Normal'
        WHEN bmi BETWEEN 25 AND 29.9 THEN 'Overweight'
        ELSE 'Obese'
    END;

--10:Combined effect of hypertension and heart disease on stroke
SELECT
    hypertension,
    heart_disease,
    COUNT(*) AS total,
    SUM(CASE WHEN stroke = 1 THEN 1 ELSE 0 END) AS stroke_cases
FROM stroke
GROUP BY hypertension, heart_disease;

--11:Does work type and residence type affect stroke risk?
SELECT
    work_type,
    Residence_type,
    COUNT(*) AS total,
    SUM(CASE WHEN stroke = 1 THEN 1 ELSE 0 END) AS stroke_cases
FROM stroke
GROUP BY work_type, Residence_type;

--12:Relationship between smoking status and work type
SELECT
    smoking_status,
    work_type,
    COUNT(*) AS total_people,
    SUM(CASE WHEN stroke = 1 THEN 1 ELSE 0 END) AS stroke_cases
FROM stroke
GROUP BY smoking_status, work_type
ORDER BY stroke_cases DESC;

--13:Analysis of BMI by Smoking Status and Gender
SELECT
    gender,
    smoking_status,
    AVG(bmi) AS avg_bmi,
    SUM(CASE WHEN stroke = 1 THEN 1 ELSE 0 END) AS stroke_cases
FROM stroke
WHERE bmi IS NOT NULL
GROUP BY gender, smoking_status;









