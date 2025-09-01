-- 1. Total revenue by hospital
SELECT 
    hospital_name,
    SUM(total_revenue) AS total_revenue
FROM Hospital_Charges
GROUP BY hospital_name
ORDER BY total_revenue DESC;

-- 2. Top 3 ICD codes by total revenue billed across all hospitals
SELECT 
    i.icd_code,
    i.description,
    SUM(h.total_revenue) AS total_revenue
FROM Hospital_Charges h
JOIN ICD_Billing i ON h.icd_code = i.icd_code
GROUP BY i.icd_code, i.description
ORDER BY total_revenue DESC
LIMIT 3; 

-- 3. Average revenue per patient per hospital
SELECT 
    hospital_name,
    ROUND(SUM(total_revenue) / SUM(patient_count), 2) AS avg_revenue_per_patient
FROM Hospital_Charges
GROUP BY hospital_name
ORDER BY avg_revenue_per_patient DESC;

-- 4. Most frequently billed ICD code per hospital
SELECT hospital_name, icd_code, MAX(patient_count) AS max_patients
FROM Hospital_Charges
GROUP BY hospital_name, icd_code
ORDER BY hospital_name;
