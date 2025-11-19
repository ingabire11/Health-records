CREATE TABLE hospital_patients (
    patient_id      NUMBER PRIMARY KEY,
    full_name       VARCHAR2(100),
    age             NUMBER,
    condition_type  VARCHAR2(20),   -- NORMAL / EMERGENCY
    checkin_time    DATE
);
