.>QUREY FOR PEACTICAL EXAM AS FOLLOW:

1.TABLE QUREY AND INTSERT QUREY FOR THE PATIENT TABLE AS FOLLOW:
ANS:- CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    dob DATE NOT NULL,
    gender ENUM('Male', 'Female', 'Other'),
    phone_number VARCHAR(15),
    email VARCHAR(100),
    address TEXT,
    registration_date DATE NOT NULL
);

INSERT INTO Patients (name, dob, gender, phone_number, email, address, registration_date) VALUES
('John Smith', '1985-03-15', 'Male', '555-0101', 'john.smith@email.com', '123 Main St, New York, NY', '2023-01-15'),
('Maria Garcia', '1990-07-22', 'Female', '555-0102', 'maria.garcia@email.com', '456 Oak Ave, Los Angeles, CA', '2023-02-20'),
('Robert Johnson', '1978-11-30', 'Male', '555-0103', 'robert.j@email.com', '789 Pine Rd, Chicago, IL', '2023-03-10'),
('Sarah Williams', '1982-05-18', 'Female', '555-0104', 'sarah.w@email.com', '321 Elm St, Houston, TX', '2023-01-25'),
('Michael Brown', '1995-09-08', 'Male', '555-0105', 'michael.b@email.com', '654 Maple Dr, Phoenix, AZ', '2023-04-05');

2.TABLE QUREY AND INTSERT QUREY FOR THE DOCTOR TABLE AS FOLLOW:
ANS:- 
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100) NOT NULL,
    phone_number VARCHAR(15),
    email VARCHAR(100),
    available_days VARCHAR(50),
    consultation_fee DECIMAL(10,2) NOT NULL
);
INSERT INTO Doctors (name, specialization, phone_number, email, available_days, consultation_fee) VALUES
('Dr. Emily Chen', 'Cardiology', '555-0201', 'emily.chen@hospital.com', 'Mon, Wed, Fri', 200.00),
('Dr. James Wilson', 'Neurology', '555-0202', 'james.wilson@hospital.com', 'Tue, Thu, Sat', 180.00),
('Dr. Lisa Rodriguez', 'Pediatrics', '555-0203', 'lisa.rodriguez@hospital.com', 'Mon-Fri', 150.00),
('Dr. David Kim', 'Orthopedics', '555-0204', 'david.kim@hospital.com', 'Mon, Tue, Thu, Fri', 220.00),
('Dr. Amanda Taylor', 'Dermatology', '555-0205', 'amanda.taylor@hospital.com', 'Wed, Thu, Fri', 170.00);

3.TABLE QUREY AND INTSERT QUREY FOR THE APPOINTMENT TABLE AS FOLLOW:
ANS:- CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATETIME NOT NULL,
    status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status) VALUES
(1, 1, '2024-01-15 10:00:00', 'Completed'),
(2, 2, '2024-01-16 14:30:00', 'Scheduled'),
(3, 3, '2024-01-17 11:15:00', 'Completed'),
(4, 4, '2024-01-18 09:45:00', 'Cancelled'),
(5, 5, '2024-01-19 15:20:00', 'Scheduled');


4.TABLE QUREY AND INTSERT QUREY FOR THE MEDICAL RECORD TABLE AS FOLLOW:
ANS:-
CREATE TABLE Medical_Records (
    record_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    diagnosis TEXT,
    prescription TEXT,
    treatment_date DATE NOT NULL,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

INSERT INTO Medical_Records (patient_id, doctor_id, diagnosis, prescription, treatment_date) VALUES
(1, 1, 'Hypertension Stage 1', 'Lisinopril 10mg daily, reduce salt intake', '2024-01-15'),
(2, 2, 'Migraine with aura', 'Sumatriptan 50mg as needed, stress management', '2024-01-10'),
(3, 3, 'Common cold', 'Rest, fluids, Acetaminophen for fever', '2024-01-12'),
(4, 4, 'Sprained ankle', 'RICE protocol, ibuprofen for pain', '2024-01-08'),
(5, 5, 'Acne vulgaris', 'Benzoyl peroxide cream, topical antibiotics', '2024-01-14');

5.TABLE QUREY AND INTSERT QUREY FOR THE BILLING TABLE AS FOLLOW:
CREATE TABLE Billing (
    invoice_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    appointment_id INT,
    amount DECIMAL(10,2) NOT NULL,
    payment_status ENUM('Paid', 'Pending', 'Cancelled') DEFAULT 'Pending',
    payment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);
INSERT INTO Billing (patient_id, appointment_id, amount, payment_status, payment_date) VALUES
(1, 1, 200.00, 'Paid', '2024-01-15'),
(2, 2, 180.00, 'Pending', NULL),
(3, 3, 150.00, 'Paid', '2024-01-17'),
(4, 4, 220.00, 'Cancelled', NULL),
(5, 5, 170.00, 'Pending', NULL);





6.TABLE QUREY AND INTSERT QUREY FOR THE DEPARTMENT TABLE AS FOLLOW:
ANS:-CREATE TABLE Departments (
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(100) NOT NULL
);

INSERT INTO Departments (department_name) VALUES
('Cardiology'),
('Neurology'),
('Pediatrics'),
('Orthopedics'),
('Dermatology');

6.TABLE QUREY AND INTSERT QUREY FOR THE  DOCTOR DEPARTMENT TABLE AS FOLLOW:
ANS:- CREATE TABLE Doctor_Department (
    doctor_id INT,
    department_id INT,
    PRIMARY KEY (doctor_id, department_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id)
);

INSERT INTO Doctor_Department (doctor_id, department_id) VALUES
(1, 1), -- Dr. Emily Chen - Cardiology
(2, 2), -- Dr. James Wilson - Neurology
(3, 3), -- Dr. Lisa Rodriguez - Pediatrics
(4, 4), -- Dr. David Kim - Orthopedics
(5, 5); -- Dr. Amanda Taylor - Dermatology


TASK &FUNCTIONALITIES TO PERFROM:

1.IMPLEMENT CRUD OPERATION FOLLOWS:
Ans:- >> INSERT INTO Patients (name, dob, gender, phone_number, email, address, registration_date) 
VALUES ('Emma Davis', '1992-08-14', 'Female', '555-0106', 'emma.davis@email.com', '789 Birch Lane, Miami, FL', '2024-01-20');
>> INSERT INTO Doctors (name, specialization, phone_number, email, available_days, consultation_fee) 
VALUES ('Dr. Mark Lee', 'Gastroenterology', '555-0206', 'mark.lee@hospital.com', 'Mon, Wed, Fri', 190.00);

Ans:- INSERT INTO Appointments (patient_id, doctor_id, appointment_date, status) 
VALUES (2, 3, '2024-02-01 11:00:00', 'Scheduled');

UPDATE Patients 
SET address = '123 New Street, Boston, MA' 
WHERE patient_id = 1;

DELETE FROM Appointments 
WHERE status = 'Cancelled' 
AND appointment_date < NOW() - INTERVAL 6 MONTH;


2.USE SQL CLASUE (WHERE,HAVING,LIMIT):
ANS:- Find all patients registered in the last year
SELECT * FROM Patients 
WHERE registration_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR);


Get the top 5 highest-paying patients:
SELECT p.patient_id, p.name, SUM(b.amount) as total_paid
FROM Patients p
JOIN Billing b ON p.patient_id = b.patient_id
WHERE b.payment_status = 'Paid'
GROUP BY p.patient_id, p.name
ORDER BY total_paid DESC
LIMIT 5;

Retrieve doctors who charge more than ₹1,000
SELECT * FROM Doctors 
WHERE consultation_fee >= 1000;

3.APPLY SQL OPRATORS (AND,NOT,OR):
ANS:-
Find appointments where status = 'Scheduled' AND doctor_id = 3
SELECT * FROM Appointments 
WHERE status = 'Scheduled' AND doctor_id = 3;

Retrieve doctors who specialize in Cardiology OR Neurology
SELECT * FROM Doctors 
WHERE specialization = 'Cardiology' OR specialization = 'Neurology'; 

Get patients who have NOT visited in the past year
SELECT p.* FROM Patients p
WHERE NOT EXISTS (
    SELECT 1 FROM Appointments a 
    WHERE a.patient_id = p.patient_id 
    AND a.appointment_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
);


4.SORTING &M GROUP BY(ORDER BY, GROUP BY):
ANS:- 
1.List all doctors sorted by specialization
SELECT * FROM Doctors 
ORDER BY specialization;

2.Display the number of patients assigned to each doctor
SELECT d.doctor_id, d.name, COUNT(a.patient_id) as patient_count
FROM Doctors d
LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name
ORDER BY patient_count DESC;

3.Show total revenue generated per department

SELECT d.department_name, SUM(b.amount) as total_revenue
FROM Departments d
JOIN Doctor_Department dd ON d.department_id = dd.department_id
JOIN Doctors doc ON dd.doctor_id = doc.doctor_id
JOIN Appointments a ON doc.doctor_id = a.doctor_id
JOIN Billing b ON a.appointment_id = b.appointment_id
WHERE b.payment_status = 'Paid'
GROUP BY d.department_id, d.department_name
ORDER BY total_revenue DESC;

5.USE AGGREGATE FUNCTION:
ANS:-
1. Find the total revenue collected
SELECT SUM(amount) as total_revenue 
FROM Billing 
WHERE payment_status = 'Paid';

2. Identify the most visited doctor
SELECT d.doctor_id, d.name, COUNT(a.appointment_id) as total_appointments
FROM Doctors d
JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id, d.name
ORDER BY total_appointments DESC
LIMIT 1;

3. Calculate the average consultation fee
SELECT AVG(consultation_fee) as average_fee 
FROM Doctors;





6.ESTABLISH PRIMARY KEY & FOREING KEY RELATION:
ANS:- Primary and Foreign Key Relationships Already Established:
1.	Medical Records Relationships:
o	patient_id foreign key links to Patients.patient_id primary key
o	doctor_id foreign key links to Doctors.doctor_id primary key
o	Ensures each medical record is connected to valid patient and doctor
2.	Billing Relationships:
o	patient_id foreign key links to Patients.patient_id primary key
o	appointment_id foreign key links to Appointments.appointment_id primary key
o	Ensures each invoice is connected to valid patient and appointment

7.PERFORM  SQL JOIN
ANS:- 1. Retrieve doctors along with their department names using INNER JOIN
SELECT d.doctor_id, d.name, d.specialization, dep.department_name
FROM Doctors d
INNER JOIN Doctor_Department dd ON d.doctor_id = dd.doctor_id
INNER JOIN Departments dep ON dd.department_id = dep.department_id;

2. Get all patients who have completed appointments using LEFT JOIN
SELECT p.patient_id, p.name, a.appointment_date
FROM Patients p
LEFT JOIN Appointments a ON p.patient_id = a.patient_id
WHERE a.status = 'Completed';

3. Find appointments that have no payments using RIGHT JOIN
SELECT a.appointment_id, a.appointment_date, b.invoice_id
FROM Billing b
RIGHT JOIN Appointments a ON b.appointment_id = a.appointment_id
WHERE b.invoice_id IS NULL;

4. Show patients who have never booked an appointment (MySQL alternative - no FULL OUTER JOIN)
SELECT p.patient_id, p.name
FROM Patients p
LEFT JOIN Appointments a ON p.patient_id = a.patient_id
WHERE a.appointment_id IS NULL;



8.USE  SQL  SUBQUERIES:
ANS:- 1. Find doctors who have handled more than 50 patients
SELECT doctor_id, name, specialization
FROM Doctors
WHERE doctor_id IN (
    SELECT doctor_id
    FROM Appointments
    GROUP BY doctor_id
    HAVING COUNT(patient_id) > 50
);



2. Identify the patient who has spent the most on treatments
SELECT patient_id, name
FROM Patients
WHERE patient_id = (
    SELECT patient_id
    FROM Billing
    WHERE payment_status = 'Paid'
    GROUP BY patient_id
    ORDER BY SUM(amount) DESC
    LIMIT 1
);


3. Get appointments where the doctor specializes in Dermatology
SELECT appointment_id, patient_id, appointment_date
FROM Appointments
WHERE doctor_id IN (
    SELECT doctor_id
    FROM Doctors
    WHERE specialization = 'Dermatology'
);



9.IMPLEMNET DATE AND TIME FUNCTION:

ANS:- 1. Extract month from appointment_date to count visits per month
SELECT 
    MONTH(appointment_date) as month_number,
    MONTHNAME(appointment_date) as month_name,
    COUNT(*) as total_visits
FROM Appointments
GROUP BY MONTH(appointment_date), MONTHNAME(appointment_date)
ORDER BY month_number;


2. Calculate total hospital stay duration (assuming we add these columns)
-- First, let's add the required columns to Medical_Records table

ALTER TABLE Medical_Records 
ADD COLUMN admission_date DATE,
ADD COLUMN discharge_date DATE;

-- Update with sample admission and discharge dates for existing medical records

UPDATE Medical_Records SET admission_date = '2024-01-14', discharge_date = '2024-01-16' WHERE record_id = 1;
UPDATE Medical_Records SET admission_date = '2024-01-09', discharge_date = '2024-01-09' WHERE record_id = 2;
UPDATE Medical_Records SET admission_date = '2024-01-11', discharge_date = '2024-01-12' WHERE record_id = 3;
UPDATE Medical_Records SET admission_date = '2024-01-07', discharge_date = '2024-01-10' WHERE record_id = 4;
UPDATE Medical_Records SET admission_date = '2024-01-13', discharge_date = '2024-01-13' WHERE record_id = 5;

-- Then calculate stay duration

SELECT 
    record_id,
    patient_id,
    DATEDIFF(discharge_date, admission_date) as stay_duration_days
FROM Medical_Records
WHERE discharge_date IS NOT NULL;



3. Format treatment_date as DD-MM-YYYYl
SELECT 
    record_id,
    patient_id,
    DATE_FORMAT(treatment_date, '%d-%m-%Y') as formatted_date
FROM Medical_Records;

10.USE STRING MANIPULATION FUNCTION:
ANS:-1. Convert all patient names to uppercase
SELECT patient_id, UPPER(name) as uppercase_name, dob, gender
FROM Patients;

2. Trim whitespace from doctor names
SELECT doctor_id, TRIM(name) as trimmed_name, specialization
FROM Doctors;

3. Replace missing phone numbers with "Not Available"
SELECT 
    patient_id, 
    name,
    COALESCE(phone_number, 'Not Available') as phone_number,
    email
FROM Patients;


11.IMPLEMENT WINDOW FUNCTION:
ANS:-1. Rank doctors based on the number of patients they have treated
SELECT 
    doctor_id,
    name,
    specialization,
    COUNT(appointment_id) as patient_count,
    RANK() OVER (ORDER BY COUNT(appointment_id) DESC) as doctor_rank
FROM Doctors d
LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY doctor_id, name, specialization;

2. Show the cumulative revenue per month
SELECT 
    YEAR(payment_date) as year,
    MONTH(payment_date) as month,
    SUM(amount) as monthly_revenue,
    SUM(SUM(amount)) OVER (ORDER BY YEAR(payment_date), MONTH(payment_date)) as cumulative_revenue
FROM Billing
WHERE payment_status = 'Paid' AND payment_date IS NOT NULL
GROUP BY YEAR(payment_date), MONTH(payment_date)
ORDER BY year, month;

3. Display the running total of appointments made
SELECT 
    appointment_date,
    COUNT(*) as daily_appointments,
    SUM(COUNT(*)) OVER (ORDER BY appointment_date) as running_total
FROM Appointments
GROUP BY appointment_date
ORDER BY appointment_date;


12.APPLY CASE EXPRESSION:
1. Assign Patient Risk Level based on medical records
SELECT 
    p.patient_id,
    p.name,
    COUNT(mr.record_id) as total_records,
    CASE 
        WHEN COUNT(mr.record_id) > 5 THEN 'High'
        WHEN COUNT(mr.record_id) BETWEEN 3 AND 5 THEN 'Medium'
        ELSE 'Low'
    END as risk_level
FROM Patients p
LEFT JOIN Medical_Records mr ON p.patient_id = mr.patient_id
GROUP BY p.patient_id, p.name
ORDER BY total_records DESC;

2. Categorize doctors based on experience (assuming we add experience_years column)
-- First, let's add experience_years column to Doctors table
ALTER TABLE Doctors ADD COLUMN experience_years INT;

-- Update with sample experience data
UPDATE Doctors SET experience_years = 20 WHERE doctor_id = 1;
UPDATE Doctors SET experience_years = 12 WHERE doctor_id = 2;
UPDATE Doctors SET experience_years = 8 WHERE doctor_id = 3;
UPDATE Doctors SET experience_years = 3 WHERE doctor_id = 4;
UPDATE Doctors SET experience_years = 18 WHERE doctor_id = 5;

-- Then categorize using CASE
SELECT 
    doctor_id,
    name,
    specialization,
    experience_years,
    CASE 
        WHEN experience_years > 15 THEN 'Senior'
        WHEN experience_years BETWEEN 5 AND 15 THEN 'Mid-Level'
        ELSE 'Junior'
    END as experience_level
FROM Doctors
ORDER BY experience_years DESC;








