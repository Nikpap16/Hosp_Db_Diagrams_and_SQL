--Δημιουργία πίνακα Ward
CREATE TABLE Ward (
    ward_id NUMBER PRIMARY KEY,
    capacity NUMBER NOT NULL,
    wing_id NUMBER NOT NULL,
    CONSTRAINT fk_ward_wing
        FOREIGN KEY (wing_id)
        REFERENCES Wing(wing_id)
);
-- Wing
CREATE TABLE WING (
    Wing_id NUMBER PRIMARY KEY,
    Wing_name VARCHAR2(50) UNIQUE NOT NULL,
    Wing_description VARCHAR2(100)
);


-- 3. Nurses
CREATE TABLE NURSE (
    Nurse_id NUMBER PRIMARY KEY,
    SSN_N VARCHAR2(11) UNIQUE NOT NULL,
    First_name_N VARCHAR2(50) NOT NULL,
    Surname_N VARCHAR2(50) NOT NULL,
    Birth_date_N DATE,
    Address_N VARCHAR2(100),
    Ward_id NUMBER NOT NULL,
    FOREIGN KEY (Ward_id) REFERENCES WARD(Ward_id)
);

-- 4. Nurse phone numbers
CREATE TABLE NURSE_NUMBER (
    Nurse_id NUMBER,
    Phone_number VARCHAR2(15),
    PRIMARY KEY (Nurse_id, Phone_number),
    FOREIGN KEY (Nurse_id) REFERENCES NURSE(Nurse_id)
);

-- 5. Patients
CREATE TABLE PATIENT (
    Patient_id NUMBER PRIMARY KEY,
    Birth_date_P DATE,
    First_name_P VARCHAR2(50) NOT NULL,
    Surname_P VARCHAR2(50) NOT NULL,
    Address_P VARCHAR2(100)
    SSN_P VARCHAR2(11) UNIQUE NOT NULL
);

-- 6. Patient phone numbers
CREATE TABLE PATIENT_NUMBER (
    Patient_id NUMBER,
    Phone_number_P VARCHAR2(15),
    PRIMARY KEY (Patient_id, Phone_number_P),
    FOREIGN KEY (Patient_id) REFERENCES PATIENT(Patient_id)
);

-- 7. Doctors
CREATE TABLE DOCTOR (
    Doctor_id NUMBER PRIMARY KEY,
    First_name_D VARCHAR2(50) NOT NULL,
    Surname_D VARCHAR2(50) NOT NULL,
    Specialty_D VARCHAR2(50),
    Birth_date_D DATE,
    SSN_D VARCHAR2(11) UNIQUE NOT NULL
);

-- 8. Doctor phone numbers
CREATE TABLE DOCTOR_NUMBER (
    Doctor_id NUMBER,
    Phone_number_D VARCHAR2(15),
    PRIMARY KEY (Doctor_id, Phone_number_D),
    FOREIGN KEY (Doctor_id) REFERENCES DOCTOR(Doctor_id)
);

-- 9. Hospitalization
CREATE TABLE HOSPITALIZATION (
    Hospitalization_id NUMBER PRIMARY KEY,
    Patient_id NUMBER NOT NULL,
    Admission_date DATE NOT NULL,
    Exit_date DATE,
    Doctor_id NUMBER NOT NULL,
    FOREIGN KEY (Patient_id) REFERENCES PATIENT(Patient_id),
    FOREIGN KEY (Doctor_id) REFERENCES DOCTOR(Doctor_id)
);

-- 10. Prescriptions
CREATE TABLE PRESCRIPTION (
    Prescription_id NUMBER PRIMARY KEY,
    Patient_id NUMBER NOT NULL,
    Prescription_date DATE NOT NULL,
    FOREIGN KEY (Patient_id) REFERENCES PATIENT(Patient_id)
);

-- 11. Prescription items
CREATE TABLE PRESCRIPTION_ITEM (
    Prescription_id NUMBER,
    Drug_name VARCHAR2(50),
    Quantity NUMBER,
    Dosage NUMBER,
    PRIMARY KEY (Prescription_id, Drug_name),
    FOREIGN KEY (Prescription_id) REFERENCES PRESCRIPTION(Prescription_id),
    FOREIGN KEY (Drug_name) REFERENCES DRUG(Drug_name)
);

-- 12. Drugs
CREATE TABLE DRUG (
    Drug_code NUMBER PRIMARY KEY,
    Drug_name VARCHAR2(50) UNIQUE NOT NULL,
    Recommended_dosage NUMBER
);
