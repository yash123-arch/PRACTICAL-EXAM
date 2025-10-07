# Hospital Management Database

## Project Overview
This project represents a *Hospital Management Database* implemented in SQL. It covers the key aspects of managing patients, doctors, appointments, medical records, billing, and hospital departments. The database schema is designed to ensure data integrity through *primary and foreign key relationships*.

The SQL file (hospital_management.sql) contains:

- Table creation scripts  
- Sample data insertion  
- CRUD operations  
- Advanced queries using joins, subqueries, aggregate functions, window functions, and case expressions.  

---

## Database Tables and Relationships

### 1. *Patients*
Stores patient information.
- patient_id (Primary Key)
- name
- dob
- gender
- phone_number
- email
- address
- registration_date

### 2. *Doctors*
Stores doctor information.
- doctor_id (Primary Key)
- name
- specialization
- phone_number
- email
- available_days
- consultation_fee

### 3. *Appointments*
Stores patient appointments with doctors.
- appointment_id (Primary Key)
- patient_id (Foreign Key → Patients)
- doctor_id (Foreign Key → Doctors)
- appointment_date
- status

### 4. *Medical_Records*
Stores patients' medical history and treatments.
- record_id (Primary Key)
- patient_id (Foreign Key → Patients)
- doctor_id (Foreign Key → Doctors)
- diagnosis
- prescription
- treatment_date
- admission_date (optional)
- discharge_date (optional)

### 5. *Billing*
Stores billing and payment information.
- invoice_id (Primary Key)
- patient_id (Foreign Key → Patients)
- appointment_id (Foreign Key → Appointments)
- amount
- payment_status
- payment_date

### 6. *Departments*
Stores hospital departments.
- department_id (Primary Key)
- department_name

### 7. *Doctor_Department*
Mapping table between doctors and departments.
- doctor_id (Foreign Key → Doctors)
- department_id (Foreign Key → Departments)

---

## Database Relationships

- Each *Appointment* is linked to one *Patient* and one *Doctor*.  
- Each *Medical Record* is linked to one *Patient* and one *Doctor*.  
- Each *Billing Invoice* is linked to one *Patient* and one *Appointment*.  
- Doctors are mapped to *Departments* through a mapping table.  

---

## Key Functionalities

1. *CRUD Operations*
   - Insert new patients, doctors, appointments  
   - Update patient or doctor information  
   - Delete old or cancelled appointments  

2. *Filtering and Searching*
   - Patients registered in last year  
   - Doctors charging above certain fees  
   - Appointments based on status and doctor  

3. *Aggregate Functions*
   - Total revenue, average consultation fee  
   - Most visited doctors  
   - Count of patients per doctor  

4. *Joins and Subqueries*
   - Retrieve doctors with their departments  
   - Full outer join for patients who never booked appointments  
   - Patients who spent the most on treatment  

5. *Window Functions*
   - Rank doctors by number of patients  
   - Cumulative revenue per month  
   - Running total of appointments  

6. *Case Expressions*
   - Patient risk levels based on medical records  
   - Doctor category based on years of experience  

7. *Date and String Functions*
   - Calculate hospital stay duration  
   - Format treatment dates  
   - Convert and trim names, handle null phone numbers  

---

## Running the SQL File

1. Open *VS Code* or any SQL IDE.  
2. Install a database plugin (e.g., SQLTools for VS Code).  
3. Connect to your MySQL / MariaDB / PostgreSQL server.  
4. Run the file hospital_management.sql to create the schema and insert sample data.  
5. Execute queries to test functionalities.  

> *Note:* The SQL file includes foreign key constraints. Make sure to create tables in order, or use SET FOREIGN_KEY_CHECKS = 0; temporarily in MySQL to avoid insertion errors.

---

## Future Enhancements

- Add *user authentication* for staff and patients  
- Implement *appointment reminders*  
- Include *detailed billing history and insurance info*  
- Track *doctor schedules and availability dynamically*  

---

## Author
Jay Panchal  

---

## License
This project is open-source and free to use for learning and educational purposes.
