--1. Create a trigger that blocks admission when the ward is full

CREATE TABLE wards (
    ward_id INT PRIMARY KEY,
    ward_name VARCHAR(100),
    capacity INT,
    occupied_beds INT
);

CREATE TABLE admissions (
    admission_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    ward_id INT,
    admission_date DATE,

    FOREIGN KEY (ward_id)
        REFERENCES wards(ward_id)
);

INSERT INTO wards
VALUES
(1, 'General Ward', 3, 2),
(2, 'ICU', 2, 1),
(3, 'Emergency Ward', 5, 3);


INSERT INTO admissions
VALUES
(101, 'Ravi', 1, '2026-12-20'),
(102, 'Priya', 1, '2026-12-21'),
(103, 'Arjun', 2, '2026-12-21');

CREATE TRIGGER trg_check_bed_capacity
ON admissions
INSTEAD OF INSERT
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM wards w
        INNER JOIN (
            SELECT ward_id, COUNT(*) AS new_admissions
            FROM inserted
            GROUP BY ward_id
        ) i
            ON w.ward_id = i.ward_id
        WHERE w.occupied_beds + i.new_admissions > w.capacity
    )
    BEGIN
        THROW 50003,
        'Admission rejected: Ward has no available beds.',
        1;
    END;

    INSERT INTO admissions
    (
        admission_id,
        patient_name,
        ward_id,
        admission_date
    )
    SELECT
        admission_id,
        patient_name,
        ward_id,
        admission_date
    FROM inserted;

END;
GO


--2. Create AFTER trigger to record admission INSERT, UPDATE and DELETE

CREATE TABLE admission_audit (
    audit_id INT IDENTITY(1,1) PRIMARY KEY,
    admission_id INT,
    patient_name VARCHAR(100),
    old_ward_id INT,
    new_ward_id INT,
    action_type VARCHAR(20),
    changed_by VARCHAR(100),
    changed_at DATETIME2
);

CREATE TRIGGER trg_admission_audit
ON admissions
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- INSERT
    INSERT INTO admission_audit
    SELECT
        i.admission_id,
        i.patient_name,
        NULL,
        i.ward_id,
        'INSERT',
        SUSER_SNAME(),
        SYSDATETIME()
    FROM inserted i
    LEFT JOIN deleted d
        ON i.admission_id = d.admission_id
    WHERE d.admission_id IS NULL;

    -- DELETE
    INSERT INTO admission_audit
    SELECT
        d.admission_id,
        d.patient_name,
        d.ward_id,
        NULL,
        'DELETE',
        SUSER_SNAME(),
        SYSDATETIME()
    FROM deleted d
    LEFT JOIN inserted i
        ON d.admission_id = i.admission_id
    WHERE i.admission_id IS NULL;

    -- UPDATE
    INSERT INTO admission_audit
    SELECT
        i.admission_id,
        i.patient_name,
        d.ward_id,
        i.ward_id,
        'UPDATE',
        SUSER_SNAME(),
        SYSDATETIME()
    FROM inserted i
    INNER JOIN deleted d
        ON i.admission_id = d.admission_id;
END;
GO

--3. Test multi-row INSERT when one row exceeds capacity

INSERT INTO admissions
VALUES
(104, 'Kumar', 1, '2026-12-24');

INSERT INTO admissions
VALUES
(105, 'Suresh', 1, '2026-12-24'),
(106, 'Meena', 1, '2026-12-24');

SELECT * FROM wards;

SELECT * FROM admissions;

SELECT * FROM admission_audit;


--4. Explain when a constraint or stored procedure is better than a trigger

CREATE TABLE patient (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(100),
    age INT CHECK (age >= 0)
);

CREATE PROCEDURE AdmitPatient
    @admission_id INT,
    @patient_name VARCHAR(100),
    @ward_id INT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRANSACTION;

    BEGIN TRY

        IF NOT EXISTS (
            SELECT 1
            FROM wards
            WHERE ward_id = @ward_id
              AND occupied_beds < capacity
        )
        BEGIN
            THROW 50004,
            'No beds available in this ward.',
            1;
        END;

        INSERT INTO admissions
        VALUES (
            @admission_id,
            @patient_name,
            @ward_id,
            CAST(GETDATE() AS DATE)
        );

        COMMIT TRANSACTION;

        PRINT 'Patient admitted successfully';

    END TRY
    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;

    END CATCH;
END;
GO

EXEC AdmitPatient 107,'Divya',2;













