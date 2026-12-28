-- Active: 1797261661126@@127.0.0.1@1521@FREEPDB1@SYSTEM
ALTER SESSION SET current_schema = test_sales_depertment;

CREATE USER test_sales_depertment IDENTIFIED BY test1234;

GRANT connect,resource,
   UNLIMITED TABLESPACE
TO test_sales_depertment;

CREATE TABLE customer_characterist (
   cust_id VARCHAR2(20)
      CONSTRAINT pk_cust_char PRIMARY KEY
);

CREATE TABLE article_characterist (
   art_id VARCHAR2(20)
      CONSTRAINT pk_art_char PRIMARY KEY
);

CREATE TABLE sales_channel (
    /*Identifica la restricción como PK*/
   sch_id VARCHAR2(20)
      CONSTRAINT pk_sales_ch PRIMARY KEY
);


CREATE TABLE sales_department (
    /*Identifica la restricción como PK*/
   sdept_id VARCHAR2(20)
      CONSTRAINT pk_sales_dept PRIMARY KEY,
    /*Not null porque es la tabla ancla*/
   cust_id  VARCHAR(20) NOT NULL,
   art_id   VARCHAR(20) NOT NULL,
   sch_id   VARCHAR(20) NOT NULL,
   /*Identifica la restricción como FK y relaciona este id con el de la otra tabla*/
   CONSTRAINT fk_sdept_cust FOREIGN KEY ( cust_id )
      REFERENCES customer_characterist ( cust_id ),
   CONSTRAINT fk_sdept_art FOREIGN KEY ( art_id )
      REFERENCES article_characterist,
   CONSTRAINT fk_sdept_sch FOREIGN KEY ( sch_id )
      REFERENCES sales_channel ( sch_id ),
    /*El enunciado dice específicamente "se asigna de forma única"*/
   UNIQUE ( cust_id,
            art_id,
            sch_id )
);



/*Un id de departamento por cada pedido*/
INSERT INTO sales_department (
   sdept_id,
   cust_id,
   art_id,
   sch_id
) VALUES
   ( 'D01',
     'C-PART',
     'service',
     'directa' );


/*JOIN--asignaciones activas*/
-- Obtine columnas sd y demás traídas
SELECT sd.sdept_id AS departamento,
       cc.cust_id AS cliente,
       ac.art_id AS articulo,
       sc.sch_id AS canal
  FROM sales_department sd
-- Selecciona la tabla y vincula las tablas
 INNER JOIN customer_characterist cc
ON sd.cust_id = cc.cust_id
 INNER JOIN article_characterist ac
ON sd.art_id = ac.art_id
 INNER JOIN sales_channel sc
ON sd.sch_id = sc.sch_id;


/*JOIN encontrar clientes sin asignar*/
--Consulta clientes sin asignar
SELECT cc.cust_id AS cliente_sin_departamento
  FROM customer_characterist cc
  --Obtener clientes 
  LEFT JOIN sales_department sd
ON cc.cust_id = sd.cust_id
--Donde el departamento es nulo
 WHERE sd.sdept_id IS NULL;


/*Insertar misma PK falla*/
INSERT INTO sales_department (
   sdept_id,
   cust_id,
   art_id,
   sch_id
) VALUES
   ( 'D01',
     'C-PART',
     'service',
     'directa' );
INSERT INTO customer_characterist ( cust_id ) VALUES
   ( 'C-VIP' );
INSERT INTO article_characterist ( art_id ) VALUES
   ( 'hardware' );
INSERT INTO sales_channel ( sch_id ) VALUES
   ( 'web' );


/*FK inexistente, datos que apuntan a id de otras tabla inexistente debe falar*/
INSERT INTO sales_department (
   sdept_id,
   cust_id,
   art_id,
   sch_id
) VALUES
   ( 'D99',
     'C-PART',
     'service',
     'canal-falso' );

/*Probar restricciones UNIQUE*/
INSERT INTO sales_department (
   sdept_id,
   cust_id,
   art_id,
   sch_id
) VALUES
   ( 'D99',
     'C-PART',
     'service',
     'directa' );


/*Restricciones NOT NULL*/
INSERT INTO sales_department (
   sdept_id,
   cust_id,
   art_id,
   sch_id
) VALUES
   ( 'D99',
     'C-PART',
     '',
     'directa' );

INSERT INTO sales_department (
   sdept_id,
   cust_id,
   art_id,
   sch_id
) VALUES
   ( 'D99',
     '',
     'service',
     'directa' );

INSERT INTO sales_department (
   sdept_id,
   cust_id,
   art_id,
   sch_id
) VALUES
   ( 'D99',
     'C-PART',
     'service',
     '' );

/*Sin eliminar/actualizar en cascada*/
DELETE FROM sales_channel
 WHERE sch_id = 'directa';



/*ctrl + alt + enter*/

DELETE FROM article_characterist
 WHERE art_id = ( '4345' );



SELECT *
  FROM article_characterist;

SELECT *
  FROM customer_characterist;

SELECT *
  FROM sales_channel;

SELECT *
  FROM sales_department;

COMMIT;

/*

[X] Tabla
[X] Primary Key > CONSTRAINT (nombre de la restricción) 
[X] Tablas que relacionan al final
[X] Atributos compartidos para relacionar
[X] Relaciones constrint fk_ (por_id)y referencia a la tabla (por_id)
[X] Restricciones

Tests
1.- Caminos felices
[X] Meter datos en cada tabla para ver el estilo (C-PART, C-VIP, C-PUB, C-EMP)
[x] Todas las tablas FUNCIONAN almacenan (inserción) datos válidos.
[x] Las relaciones FUNCIONAN (insertar dato que apunta tambien a otra tabla)
[X] Consultas JOIN funcionan (ver asignaciones completas, detectar elementos huerfanos)
2.- Prueba de bloqueo
[X] PK duplicada se bloquea (insertar mismo id > debe fallar)
[X] FK inexistente (dato que apunta a id de otra tabla inexistente > debe fallar)
[X] Restriccíones adicionales como el unique > debe fallar
[X] Restricción adicional not null > debe saltar
3.- Borrado y dependencias
[X] Sin eliminación/actualización en cascada
[] ON DELETE/UPDATE CASCADE
*/