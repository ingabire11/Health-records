CREATE OR REPLACE PROCEDURE process_daily_patients IS
    -------------------------------------------------------------------
    -- 1. RECORD TYPE: Represents a single patient
    -------------------------------------------------------------------
    TYPE patient_rec IS RECORD (
        id            NUMBER,
        name          VARCHAR2(100),
        age           NUMBER,
        condition_t   VARCHAR2(20)
    );

    -------------------------------------------------------------------
    -- 2. COLLECTION TYPE: A list of patient records
    -------------------------------------------------------------------
    TYPE patient_table IS TABLE OF patient_rec INDEX BY PLS_INTEGER;
    daily_patients patient_table;

    -- Counters
    emergency_count   NUMBER := 0;
    skipped_count     NUMBER := 0;

BEGIN
    -------------------------------------------------------------------
    -- 3. Populate the collection with sample patients
    -------------------------------------------------------------------
    daily_patients(1) := patient_rec(101, 'Alice Mukamana', 34, 'NORMAL');
    daily_patients(2) := patient_rec(102, NULL, 45, 'NORMAL');             -- Invalid: missing name
    daily_patients(3) := patient_rec(103, 'John Ndayishimiye', -2, 'NORMAL'); -- Invalid: age
    daily_patients(4) := patient_rec(104, 'Claudine Uwase', 65, 'EMERGENCY');
    daily_patients(5) := patient_rec(105, 'Eric Mugisha', 21, 'NORMAL');

    -------------------------------------------------------------------
    -- 4. Loop through each patient in the collection
    -------------------------------------------------------------------
    FOR i IN daily_patients.FIRST .. daily_patients.LAST LOOP

        -------------------------------------------------------------------
        -- Validate Patient Record
        -------------------------------------------------------------------
        IF daily_patients(i).name IS NULL
            OR daily_patients(i).age <= 0 THEN

            skipped_count := skipped_count + 1;
            DBMS_OUTPUT.PUT_LINE('Skipping invalid patient with ID ' || daily_patients(i).id);

            GOTO skip_patient;  -- GOTO STATEMENT
        END IF;

        -------------------------------------------------------------------
        -- Count emergency cases
        -------------------------------------------------------------------
        IF daily_patients(i).condition_t = 'EMERGENCY' THEN
            emergency_count := emergency_count + 1;
        END IF;

        -------------------------------------------------------------------
        -- Insert valid patient into permanent table
        -------------------------------------------------------------------
        INSERT INTO hospital_patients (
            patient_id, full_name, age, condition_type, checkin_time
        ) VALUES (
            daily_patients(i).id,
            daily_patients(i).name,
            daily_patients(i).age,
            daily_patients(i).condition_t,
            SYSDATE
        );

        DBMS_OUTPUT.PUT_LINE('Inserted patient ID: ' || daily_patients(i).id);

        -------------------------------------------------------------------
        -- GOTO label (does nothing for valid entries)
        -------------------------------------------------------------------
        <<skip_patient>>
        NULL;

    END LOOP;

    -------------------------------------------------------------------
    -- 5. Summary Output
    -------------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('---------------------------------------');
    DBMS_OUTPUT.PUT_LINE('Processing complete.');
    DBMS_OUTPUT.PUT_LINE('Emergency patients: ' || emergency_count);
    DBMS_OUTPUT.PUT_LINE('Skipped invalid patients: ' || skipped_count);
    DBMS_OUTPUT.PUT_LINE('---------------------------------------');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error occurred: ' || SQLERRM);
END process_daily_patients;
/
