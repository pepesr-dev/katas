ALTER SESSION
SET
    current_schema = test_hierarchical_organization_structure;

CREATE USER test_hierarchical_organization_structure IDENTIFIED BY test1234;

GRANT connect,
resource,
UNLIMITED TABLESPACE TO test_hierarchical_organization_structure;

CREATE TABLE groups (
    group_id VARCHAR2(20) CONSTRAINT pk_groups PRIMARY KEY
);

CREATE TABLE companie (
    companie_id VARCHAR2(20) CONSTRAINT pk_companie PRIMARY KEY,
    group_id VARCHAR2(20) NOT NULL,
    parent_companie_id VARCHAR2(20),
    CONSTRAINT fk_companie_groups FOREIGN KEY (group_id) REFERENCES groups (group_id),
    CONSTRAINT fk_companie_parent FOREIGN KEY (parent_companie_id) REFERENCES companie (companie_id)
);
/*Compañía principal no tiene superior gerarquica así cambio el NOT NULL por un NULL por defecto*/
ALTER Table COMPANIE MODIFY parent_companie_id NULL;

CREATE TABLE plant (
    plant_id VARCHAR2(20) CONSTRAINT pk_plant PRIMARY KEY,
    companie_id VARCHAR2(20) NOT NULL,
    CONSTRAINT fk_plant_companie FOREIGN KEY (companie_id) REFERENCES companie (companie_id)
);

CREATE TABLE items (
    item_id VARCHAR2(20) CONSTRAINT pk_items PRIMARY KEY,
    plant_id VARCHAR2(20) NOT NULL,
    CONSTRAINT fk_items_plant FOREIGN KEY (plant_id) REFERENCES plant (plant_id)
);

INSERT INTO groups (group_id) VALUES ('g-01');

INSERT INTO
    COMPANIE (
        companie_id,
        group_id,
        parent_companie_id
    )
VALUES ('c-01', 'g-01', NULL);

INSERT INTO
    COMPANIE (
        companie_id,
        group_id,
        parent_companie_id
    )
VALUES ('c-02', 'g-01', 'c-01');

SELECT * FROM COMPANIE;