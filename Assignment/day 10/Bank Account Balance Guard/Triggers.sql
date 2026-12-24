--1. Create AFTER INSERT, UPDATE and DELETE trigger

CREATE TABLE account_transaction (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    amount DECIMAL(12,2),
    transaction_type VARCHAR(20)
);

CREATE TABLE transaction_audit (
    audit_id INT IDENTITY(1,1) PRIMARY KEY,
    transaction_id INT,
    account_id INT,
    amount DECIMAL(12,2),
    transaction_type VARCHAR(20),
    action_type VARCHAR(20),
    changed_by VARCHAR(100),
    changed_at DATETIME2
);

CREATE TRIGGER trg_transaction_audit
ON account_transaction
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    -- INSERT
    INSERT INTO transaction_audit
    SELECT
        i.transaction_id,
        i.account_id,
        i.amount,
        i.transaction_type,
        'INSERT',
        SUSER_SNAME(),
        SYSDATETIME()
    FROM inserted i
    LEFT JOIN deleted d
        ON i.transaction_id = d.transaction_id
    WHERE d.transaction_id IS NULL;

    -- DELETE
    INSERT INTO transaction_audit
    SELECT
        d.transaction_id,
        d.account_id,
        d.amount,
        d.transaction_type,
        'DELETE',
        SUSER_SNAME(),
        SYSDATETIME()
    FROM deleted d
    LEFT JOIN inserted i
        ON d.transaction_id = i.transaction_id
    WHERE i.transaction_id IS NULL;

    -- UPDATE
    INSERT INTO transaction_audit
    SELECT
        i.transaction_id,
        i.account_id,
        i.amount,
        i.transaction_type,
        'UPDATE',
        SUSER_SNAME(),
        SYSDATETIME()
    FROM inserted i
    INNER JOIN deleted d
        ON i.transaction_id = d.transaction_id;
END;
GO

INSERT INTO account_transaction
VALUES
(1, 101, 5000, 'DEPOSIT'),
(2, 102, 2000, 'WITHDRAWAL');

UPDATE account_transaction
SET amount = 6000
WHERE transaction_id = 1;

DELETE FROM account_transaction
WHERE transaction_id = 2;

SELECT * FROM transaction_audit;


--2. Create INSTEAD OF UPDATE trigger on accounts view

CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    account_holder VARCHAR(100),
    account_type VARCHAR(20),
    balance DECIMAL(12,2)
);

INSERT INTO accounts
VALUES
(101, 'Ravi', 'SAVINGS', 10000),
(102, 'Priya', 'SAVINGS', 5000),
(103, 'Arjun', 'CURRENT', 8000),
(104, 'Kiran', 'SAVINGS', 3000),
(105, 'Sneha', 'SAVINGS', 7000);

CREATE VIEW savings_accounts AS
SELECT
    account_id,
    account_holder,
    account_type,
    balance
FROM accounts
WHERE account_type = 'SAVINGS';
GO

CREATE TRIGGER trg_balance_guard
ON savings_accounts
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted
        WHERE balance < 0
    )
    BEGIN
        THROW 50002,
        'Savings account balance cannot be negative.',
        1;
    END;

    UPDATE a
    SET
        a.balance = i.balance,
        a.account_holder = i.account_holder
    FROM accounts a
    INNER JOIN inserted i
        ON a.account_id = i.account_id;
END;
GO


--3. Test batch update of five accounts where one violates the rule

UPDATE savings_accounts
SET balance =
    CASE account_id
        WHEN 101 THEN 9000
        WHEN 102 THEN 4500
        WHEN 103 THEN 7500
        WHEN 104 THEN -500
        WHEN 105 THEN 6500
    END
WHERE account_id IN (101,102,103,104,105);


SELECT * FROM accounts;


--4. Explain nested and recursive triggers and how to prevent loops

CREATE TRIGGER trg_example
ON accounts
AFTER UPDATE
AS
BEGIN
    IF TRIGGER_NESTLEVEL() > 1
        RETURN;

    PRINT 'Account updated';
END;
GO

ALTER DATABASE BankDB
SET RECURSIVE_TRIGGERS OFF;


IF UPDATE(balance)
BEGIN
    PRINT 'Balance update detected';
END;

