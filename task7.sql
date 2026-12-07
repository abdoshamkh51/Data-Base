

CREATE TABLE Employee (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    age NUMBER
);

CREATE TABLE Phone (
    id NUMBER PRIMARY KEY,
    phoneNumber VARCHAR2(20),
    employee_id NUMBER UNIQUE NOT NULL,

    CONSTRAINT fk_phone_employee
    FOREIGN KEY (employee_id)
    REFERENCES Employee(id)
);

INSERT INTO Employee VALUES (1, 'Ahmed', 25);
INSERT INTO Employee VALUES (2, 'Mohamed', 30);

INSERT INTO Phone VALUES (1, '01012345678', 1);
INSERT INTO Phone VALUES (2, '01112345678', 2);

COMMIT;

SELECT
    e.id,
    e.name,
    e.age,
    p.phoneNumber
FROM Employee e
JOIN Phone p
ON e.id = p.employee_id;

