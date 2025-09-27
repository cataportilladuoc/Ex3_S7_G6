-- IMPLEMENTACION DEL MODELO
-- CREACION DE TABLAS
-- CREACION DE RESTRICCIONES
-- CREACION DE PK, FK, UN, CK

DROP TABLE TITULACION CASCADE CONSTRAINTS;
DROP TABLE DOMINIO CASCADE CONSTRAINTS;
DROP TABLE PERSONAL CASCADE CONSTRAINTS;
DROP TABLE COMPANIA CASCADE CONSTRAINTS;
DROP TABLE COMUNA CASCADE CONSTRAINTS;
DROP TABLE REGION CASCADE CONSTRAINTS;
DROP TABLE IDIOMA CASCADE CONSTRAINTS;
DROP TABLE ESTADO_CIVIL CASCADE CONSTRAINTS;
DROP TABLE GENERO CASCADE CONSTRAINTS;
DROP TABLE TITULO CASCADE CONSTRAINT;

DROP SEQUENCE sq_idComuna;
DROP SEQUENCE sq_idCompania;

--Creacion de tablas fuertes

CREATE TABLE REGION 
    ( 
     id_region NUMBER(2) GENERATED ALWAYS AS IDENTITY
     (START WITH 7 INCREMENT BY 2)
     NOT NULL,
     nombre_region VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE REGION 
    ADD CONSTRAINT REGION_PK PRIMARY KEY ( id_region ) ;

CREATE TABLE IDIOMA 
    ( 
     id_idioma NUMBER GENERATED ALWAYS AS IDENTITY
     ( START WITH 25 INCREMENT BY 3 )
     NOT NULL, 
     nombre_idioma VARCHAR2 (30)  NOT NULL 
    ) 
;

ALTER TABLE IDIOMA 
    ADD CONSTRAINT IDIOMA_PK PRIMARY KEY ( id_idioma ) ;  

CREATE TABLE ESTADO_CIVIL 
    ( 
     id_estado_civil       VARCHAR2 (2)  NOT NULL , 
     descripcion_est_civil VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE ESTADO_CIVIL 
    ADD CONSTRAINT ESTADO_CIVIL_PK PRIMARY KEY ( id_estado_civil ) ; 

CREATE TABLE GENERO 
    ( 
     id_genero          VARCHAR2 (3)  NOT NULL , 
     descripcion_genero VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE GENERO 
    ADD CONSTRAINT GENERO_PK PRIMARY KEY ( id_genero ) ;  

CREATE TABLE TITULO 
    ( 
     id_titulo          VARCHAR2 (3)  NOT NULL , 
     descripcion_titulo VARCHAR2 (60)  NOT NULL 
    ) 
;

ALTER TABLE TITULO 
    ADD CONSTRAINT TITULO_PK PRIMARY KEY ( id_titulo ) ;

--Creacion tablas dependientes

CREATE TABLE COMUNA 
    ( 
     id_comuna     NUMBER (5)  NOT NULL , 
     comuna_nombre VARCHAR2 (25)  NOT NULL , 
     id_region     NUMBER (2)  NOT NULL 
    ) 
;

ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_PK PRIMARY KEY ( id_comuna, id_region ) ;

CREATE TABLE COMPANIA 
    ( 
     id_empresa     NUMBER (2)  NOT NULL , 
     nombre_empresa VARCHAR2 (25)  NOT NULL , 
     calle          VARCHAR2 (50)  NOT NULL , 
     numeracion     NUMBER (5)  NOT NULL , 
     renta_promedio NUMBER (10)  NOT NULL , 
     pct_aumento    NUMBER (4,3) , 
     id_comuna      NUMBER (5)  NOT NULL , 
     id_region      NUMBER (2)  NOT NULL 
    ) 
;

ALTER TABLE COMPANIA 
    ADD CONSTRAINT COMPANIA_PK PRIMARY KEY ( id_empresa ) ;
    
ALTER TABLE COMPANIA 
    ADD CONSTRAINT COMPANIA_UN_NOMBRE UNIQUE ( nombre_empresa ) ;

CREATE TABLE PERSONAL 
    ( 
     rut_persona        NUMBER (8)  NOT NULL , 
     dv_persona         CHAR (1)  NOT NULL , 
     primer_nombre      VARCHAR2 (25)  NOT NULL , 
     segundo_nombre     VARCHAR2 (25) , 
     primer_apellido    VARCHAR2 (25)  NOT NULL , 
     segundo_apellido   VARCHAR2 (25)  NOT NULL , 
     fecha_contratacion DATE  NOT NULL , 
     fecha_nacimiento   DATE  NOT NULL , 
     email              VARCHAR2 (100) , 
     calle              VARCHAR2 (50)  NOT NULL , 
     numeracion         NUMBER (5)  NOT NULL , 
     sueldo             NUMBER (7)  NOT NULL , 
     id_estado_civil    VARCHAR2 (2)  NOT NULL , 
     id_comuna          NUMBER (5)  NOT NULL , 
     id_region          NUMBER (2)  NOT NULL , 
     id_empresa         NUMBER (2)  NOT NULL , 
     id_genero          VARCHAR2 (3)  NOT NULL 
    ) 
;

ALTER TABLE PERSONAL 
    ADD CONSTRAINT PERSONAL_PK PRIMARY KEY ( rut_persona ) ;

CREATE TABLE DOMINIO 
    ( 
     id_idioma   NUMBER (3)  NOT NULL , 
     rut_persona NUMBER (8)  NOT NULL , 
     nivel       VARCHAR2 (25)  NOT NULL 
    ) 
;

ALTER TABLE DOMINIO 
    ADD CONSTRAINT DOMINIO_PK PRIMARY KEY ( id_idioma, rut_persona ) ;   

CREATE TABLE TITULACION 
    ( 
     id_titulo        VARCHAR2 (3)  NOT NULL , 
     rut_persona      NUMBER (8)  NOT NULL , 
     fecha_titulacion DATE  NOT NULL 
    ) 
;

ALTER TABLE TITULACION 
    ADD CONSTRAINT TITULACION_PK PRIMARY KEY ( id_titulo, rut_persona ) ;


-- Creacion de restricciones de FK
    
ALTER TABLE COMUNA 
    ADD CONSTRAINT COMUNA_FK_REGION FOREIGN KEY 
    ( 
     id_region
    ) 
    REFERENCES REGION 
    ( 
     id_region
    ) 
;  
    
ALTER TABLE COMPANIA 
    ADD CONSTRAINT COMPANIA_COMUNA_FK FOREIGN KEY 
    ( 
     id_comuna,
     id_region
    ) 
    REFERENCES COMUNA 
    ( 
     id_comuna,
     id_region
    ) 
;     
    
ALTER TABLE PERSONAL 
    ADD CONSTRAINT PERSONAL_COMPANIA_FK FOREIGN KEY 
    ( 
     id_empresa
    ) 
    REFERENCES COMPANIA 
    ( 
     id_empresa
    ) 
;  
    
ALTER TABLE PERSONAL 
    ADD CONSTRAINT PERSONAL_COMUNA_FK FOREIGN KEY 
    ( 
     id_comuna,
     id_region
    ) 
    REFERENCES COMUNA 
    ( 
     id_comuna,
     id_region
    ) 
;

ALTER TABLE PERSONAL 
    ADD CONSTRAINT PERSONAL_ESTADO_CIVIL_FK FOREIGN KEY 
    ( 
     id_estado_civil
    ) 
    REFERENCES ESTADO_CIVIL 
    ( 
     id_estado_civil
    ) 
;

ALTER TABLE PERSONAL 
    ADD CONSTRAINT PERSONAL_GENERO_FK FOREIGN KEY 
    ( 
     id_genero
    ) 
    REFERENCES GENERO 
    ( 
     id_genero
    ) 
;

ALTER TABLE DOMINIO 
    ADD CONSTRAINT DOMINIO_IDIOMA_FK FOREIGN KEY 
    ( 
     id_idioma
    ) 
    REFERENCES IDIOMA 
    ( 
     id_idioma
    ) 
;  

ALTER TABLE DOMINIO 
    ADD CONSTRAINT DOMINIO_PERSONAL_FK FOREIGN KEY 
    ( 
     rut_persona
    ) 
    REFERENCES PERSONAL 
    ( 
     rut_persona
    ) 
;

ALTER TABLE TITULACION 
    ADD CONSTRAINT TITULACION_PERSONAL_FK FOREIGN KEY 
    ( 
     rut_persona
    ) 
    REFERENCES PERSONAL 
    ( 
     rut_persona
    ) 
;

ALTER TABLE TITULACION 
    ADD CONSTRAINT TITULACION_TITULO_FK FOREIGN KEY 
    ( 
     id_titulo
    ) 
    REFERENCES TITULO 
    ( 
     id_titulo
    ) 
;

-- Caso 2: MODIFICACIONES DEL MODELO

-- Columna Correo de tabla PERSONAL es opcional, pero unique (no se puede repetir el valor)
ALTER TABLE PERSONAL
ADD CONSTRAINT unq_email UNIQUE (email);

-- Columna dv_persona de tabla PERSONAL debe respetar una lista de caracteres
-- La lista: 0,1,2,3,4,5,6,7,8,9,’K’
ALTER TABLE PERSONAL
ADD CONSTRAINT chk_dvPersona 
CHECK (dv_persona IN ('0','1','2','3','4','5','6','7','8','9','K'));

-- Columna sueldo de tabla PERSONAL debe tener un valor especifico
-- Valor debe ser: igual a 450.000 o mayor
ALTER TABLE PERSONAL
ADD CONSTRAINT chk_pers_sueldoMin
CHECK (sueldo >= 450000);

-- Caso 3: POBLAMIENTO DEL MODELO

-- Secuencia de identificacion numerica automatica
-- Referencia columna id_comuna de tabla Comuna
CREATE SEQUENCE sq_idComuna
START WITH 1101
INCREMENT BY 6;

-- Secuencia de identificacion numerica automatica
-- Referencia columna id_empresa de tabla Compania
CREATE SEQUENCE sq_idCompania
START WITH 10
INCREMENT BY 5;


-- POBLAMIENTO TABLA IDIOMA
INSERT INTO IDIOMA (nombre_idioma)
VALUES ('Español');

INSERT INTO IDIOMA (nombre_idioma)
VALUES ('Chino');

INSERT INTO IDIOMA (nombre_idioma)
VALUES ('Aleman');

INSERT INTO IDIOMA (nombre_idioma)
VALUES ('Ingles');

INSERT INTO IDIOMA (nombre_idioma)
VALUES ('Frances');


-- POBLAMIENTO TABLA REGION
INSERT INTO REGION (nombre_region)
VALUES ('Arica y Parinacota');

INSERT INTO REGION (nombre_region)
VALUES ('Metropolitana');

INSERT INTO REGION (nombre_region)
VALUES ('La Araucania');


-- POBLAMIENTO TABLA COMUNA
INSERT INTO COMUNA (id_comuna, comuna_nombre, id_region)
VALUES (sq_idComuna.NEXTVAL, 'Arica', '7');

INSERT INTO COMUNA (id_comuna, comuna_nombre, id_region)
VALUES (sq_idComuna.NEXTVAL, 'Santiago', '9');

INSERT INTO COMUNA (id_comuna, comuna_nombre, id_region)
VALUES (sq_idComuna.NEXTVAL, 'Temuco', '11');


-- POBLAMIENTO TABLA COMPANIA
INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, id_comuna, id_region)
VALUES (sq_idCompania.NEXTVAL, 'CCyRojas', 'Amapolas', 506, 1857000, 0.5, 1101, 7);

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, id_comuna, id_region)
VALUES (sq_idCompania.NEXTVAL, 'SenTTy', 'Los Alamos', 3490, 897000, 0.025, 1101, 7);

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, id_comuna, id_region)
VALUES (sq_idCompania.NEXTVAL, 'Praxia LTDA', 'Las Camelias', 11098, 2157000, 0.035, 1107, 9);

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, id_comuna, id_region)
VALUES (sq_idCompania.NEXTVAL, 'TIC spa', 'FLORES S.A.', 4357, 857000, '', 1107, 9);

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, id_comuna, id_region)
VALUES (sq_idCompania.NEXTVAL, 'SANTANA LTDA', 'AVDA VIC. MACKENA', 106, 757000, 0.015, 1101, 7);

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, id_comuna, id_region)
VALUES (sq_idCompania.NEXTVAL, 'FLORES Y ASOCIADOS', 'PEDRO LATORRE', 557, 589000, 0.015, 1107, 9);

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, id_comuna, id_region)
VALUES (sq_idCompania.NEXTVAL, 'J.A. HOFFMAN', 'LATINA D.32', 509, 1857000, 0.025, 1113, 11);

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, id_comuna, id_region)
VALUES (sq_idCompania.NEXTVAL, 'CAGLIARI D.', 'ALAMEDA', 206, 1857000, '', 1107, 9);

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, id_comuna, id_region)
VALUES (sq_idCompania.NEXTVAL, 'Rojas HNOS LTDA', 'SUCRE', 106, 957000, 0.005, 1113, 11);

INSERT INTO COMPANIA (id_empresa, nombre_empresa, calle, numeracion, renta_promedio, pct_aumento, id_comuna, id_region)
VALUES (sq_idCompania.NEXTVAL, 'FRIENDS P. S.A', 'SUECIA', 506, 857000, 0.015, 1113, 11);

--Caso 4: RECUPERACION DE DATOS
-- INFORME 1

SELECT nombre_empresa AS "Nombre Empresa", 
    calle || ' ' || numeracion AS "Direccion",
    renta_promedio AS "Renta Actual",
    renta_promedio * pct_aumento + renta_promedio AS "Simulacion de Renta"
FROM COMPANIA
ORDER BY "Renta Actual" DESC,
        "Nombre Empresa" ASC ;

-- INFORME 2

SELECT id_empresa  AS "CODIGO",
        nombre_empresa AS "EMPRESA",
        renta_promedio AS "PROM RENTA ACTUAL",
        pct_aumento + 0.15 AS "PCT AUMENTADO",
        renta_promedio * (pct_aumento + 0.15) AS "RENTA AUMENTADA"
FROM COMPANIA
ORDER BY "PROM RENTA ACTUAL" ASC,
         "EMPRESA" DESC;
    
    
    
    
    
    
    
    