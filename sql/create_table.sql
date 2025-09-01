USE ICD;

-- Drop tables in case they already exist
DROP TABLE IF EXISTS Hospital_Charges;
DROP TABLE IF EXISTS ICD_Billing;

-- Create ICD_Billing table
CREATE TABLE ICD_Billing (
    icd_id SERIAL PRIMARY KEY,
    icd_code VARCHAR(10) UNIQUE NOT NULL,
    description VARCHAR(100) NOT NULL,
    avg_charge NUMERIC(10,2) NOT NULL
);

-- Create Hospital_Charges table
CREATE TABLE Hospital_Charges (
    hospital_id SERIAL PRIMARY KEY,
    hospital_name VARCHAR(50) NOT NULL,
    icd_code VARCHAR(10) NOT NULL,
    patient_count INT NOT NULL,
    total_revenue NUMERIC(12,2) NOT NULL
);

-- Insert ICD billing codes
INSERT INTO ICD_Billing (icd_code, description, avg_charge) VALUES
('E11.9', 'Type 2 Diabetes Mellitus without complications', 450.00),
('I10',   'Essential (primary) hypertension', 300.00),
('J06.9', 'Acute upper respiratory infection, unspecified', 120.00),
('K21.9', 'Gastro-esophageal reflux disease without esophagitis', 280.00),
('M54.5', 'Low back pain', 200.00),
('R07.9', 'Chest pain, unspecified', 650.00);

-- Insert hospital charges
INSERT INTO Hospital_Charges (hospital_name, icd_code, patient_count, total_revenue) VALUES
('St. Elmo Medical Center', 'E11.9', 120, 54000.00),
('Phoenix Memorial Hospital', 'I10', 200, 60000.00),
('Dragonheart General', 'J06.9', 320, 38400.00),
('Silver Oak Hospital', 'K21.9', 150, 42000.00),
('Crystal Peak Medical', 'M54.5', 180, 36000.00),
('Moonlight Health Institute', 'R07.9', 90, 58500.00),
('St. Elmo Medical Center', 'I10', 80, 24000.00),
('Phoenix Memorial Hospital', 'E11.9', 95, 42750.00),
('Dragonheart General', 'M54.5', 110, 22000.00),
('Silver Oak Hospital', 'R07.9', 70, 45500.00);
