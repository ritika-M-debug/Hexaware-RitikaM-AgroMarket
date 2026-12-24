--1.Create an AFTER UPDATE trigger

CREATE TABLE product_price (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    cost DECIMAL(10,2),
    price DECIMAL(10,2)
);

CREATE TABLE price_audit (
    audit_id INT IDENTITY(1,1) PRIMARY KEY,
    product_id INT,
    old_price DECIMAL(10,2),
    new_price DECIMAL(10,2),
    changed_by VARCHAR(100),
    changed_at DATETIME2
);

INSERT INTO product_price
VALUES
(101, 'Laptop', 40000, 45000),
(102, 'Mobile', 10000, 12000),
(103, 'Keyboard', 500, 700);

CREATE TRIGGER trg_price_update
ON product_price
AFTER UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO price_audit
    (
        product_id,
        old_price,
        new_price,
        changed_by,
        changed_at
    )
    SELECT
        d.product_id,
        d.price,
        i.price,
        SUSER_SNAME(),
        SYSDATETIME()
    FROM deleted d
    INNER JOIN inserted i
        ON d.product_id = i.product_id
    WHERE d.price <> i.price;
END;
GO


--2.Create an INSTEAD OF trigger

CREATE TABLE rejected_price_audit (
    reject_id INT IDENTITY(1,1) PRIMARY KEY,
    product_id INT,
    attempted_price DECIMAL(10,2),
    cost DECIMAL(10,2),
    rejected_by VARCHAR(100),
    rejected_at DATETIME2
);

CREATE TRIGGER trg_reject_low_price
ON product_price
INSTEAD OF UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        WHERE i.price < i.cost
    )
    BEGIN
        INSERT INTO rejected_price_audit
        (
            product_id,
            attempted_price,
            cost,
            rejected_by,
            rejected_at
        )
        SELECT
            i.product_id,
            i.price,
            i.cost,
            SUSER_SNAME(),
            SYSDATETIME()
        FROM inserted i
        WHERE i.price < i.cost;

        THROW 50001,
        'Price cannot be lower than product cost.',
        1;
    END;

    UPDATE p
    SET
        p.product_name = i.product_name,
        p.cost = i.cost,
        p.price = i.price
    FROM product_price p
    INNER JOIN inserted i
        ON p.product_id = i.product_id;
END;
GO


--3.Test single-row and multi-row updates

--Single-row update

UPDATE product_price
SET price = 47000
WHERE product_id = 101;

SELECT * FROM product_price;

SELECT * FROM price_audit;

--Multi-row update

UPDATE product_price
SET price = price + 500
WHERE product_id IN (102, 103);

SELECT * FROM price_audit;

--Invalid price update

UPDATE product_price
SET price = 30000
WHERE product_id = 101;

SELECT * FROM rejected_price_audit;

