CREATE TABLE Player (
    id NUMBER NOT NULL UNIQUE,
    name VARCHAR2(100) UNIQUE,
    age NUMBER
);

CREATE TABLE Manager (
    id NUMBER NOT NULL,
    name VARCHAR2(100),
    salary NUMBER,
    CONSTRAINT manager_id_name_unique UNIQUE (id, name)
);

CREATE TABLE Manager (
    id NUMBER PRIMARY KEY,
    name VARCHAR2(100),
    age NUMBER
);

DROP TABLE Manager;

