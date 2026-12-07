CREATE TABLE Doctor (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    salary NUMBER
);

CREATE TABLE Patient (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    age NUMBER
);

CREATE TABLE Doctor_Patient (
    doctor_id NUMBER,
    patient_id NUMBER,

    PRIMARY KEY (doctor_id, patient_id),

    FOREIGN KEY (doctor_id) REFERENCES Doctor(id),
    FOREIGN KEY (patient_id) REFERENCES Patient(id)
);

INSERT INTO Doctor VALUES (1, 'Ahmed', 15000);
INSERT INTO Doctor VALUES (2, 'Mohamed', 18000);

INSERT INTO Patient VALUES (1, 'Ali', 25);
INSERT INTO Patient VALUES (2, 'Omar', 30);

INSERT INTO Doctor_Patient VALUES (1, 1);
INSERT INTO Doctor_Patient VALUES (1, 2);
INSERT INTO Doctor_Patient VALUES (2, 1);

SELECT 
    Doctor.name AS Doctor_Name,
    Patient.name AS Patient_Name
FROM Doctor
JOIN Doctor_Patient
ON Doctor.id = Doctor_Patient.doctor_id
JOIN Patient
ON Patient.id = Doctor_Patient.patient_id;