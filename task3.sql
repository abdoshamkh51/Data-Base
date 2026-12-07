

CREATE TABLE Language (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(100)
);

CREATE TABLE Teacher (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    salary NUMBER,
    language_id NUMBER,
    CONSTRAINT fk_teacher_language
    FOREIGN KEY (language_id)
    REFERENCES Language(id)
);

INSERT INTO Language VALUES (1, 'English');
INSERT INTO Language VALUES (2, 'French');

INSERT INTO Teacher VALUES (1, 'Ahmed', 15000, 1);
INSERT INTO Teacher VALUES (2, 'Mohamed', 12000, 1);
INSERT INTO Teacher VALUES (3, 'Ali', 14000, 2);

COMMIT;

SELECT
    Teacher.id,
    Teacher.name,
    Teacher.salary,
    Language.name AS language_name
FROM Teacher
JOIN Language
ON Teacher.language_id = Language.id;