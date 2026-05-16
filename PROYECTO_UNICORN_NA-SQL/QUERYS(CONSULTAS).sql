
  ---------------------- EXPLORACIÓN TABLA ----------------------------
/*
TABLA: Unicorn_Startups

DESCRIPCIÓN:
Contiene información sobre startups unicornio:
- Nombre_Empresa
- Industria
- Año de fundación
- Año de entrada como unicornio
- Ganancias/Pérdidas FY22
- Valoración actual
- Adquisiciones
- Estado actual
*/
SELECT *FROM [Unicorn_Startups]

---------------------- EXPLORACIÓN COLUMNA STARTUP_NAME ----------------------------
/*
COLUMNA: STARTUP_NAME

OBJETIVOS:
1. Empresas únicas registradas
2. Buscar nombres duplicados
3. Contar total de empresas
*/

--1. Empresas únicas registradas
SELECT DISTINCT	Startup_name
FROM [Unicorn_Startups];

--2. Buscar nombres duplicados
SELECT Startup_name ,COUNT (*) AS REPETICIOSNES
FROM [Unicorn_Startups]
GROUP BY STARTUP_NAME;

--3. Contar total de empresas
SELECT COUNT (*) AS TOTAL_EMPRESAS
FROM [Unicorn_Startups];

---------------------- EXPLORACIÓN COLUMNA INDUSTRY ----------------------------
/*
COLUMNA: INSUSTRY

OBJETIVOS:
1. Industrias únicas registradas
2. Contar startups por industria
*/

--1. Industrias únicas registradas
SELECT distinct industry 
FROM [Unicorn_Startups];

--2. Cantidas de empresas (startups) por industria
SELECT INDUSTRY , COUNT (*) AS Total_startups_industria
FROM [Unicorn_Startups]
GROUP BY INDUSTRY
ORDER BY Total_startups_industria desc;

---------------------- EXPLORACIÓN COLUMNA FOUNDING_YEAR ----------------------------
/*
COLUMNA: FOUNDING_YEAR

OBJETIVOS:
1. Industrias fundadas en 2008
2.Número de Empresas fundadas por año
*/

--1. Industrias fundadas en 2008
SELECT Industry , Founding_year 
FROM [Unicorn_Startups]
WHERE Founding_year= 2008
Group by Industry,Founding_year;

--2.Número de mpresas fundadas por año


---------------------- EXPLORACIÓN COLUMNA UNICORN ENTRY YEAR ----------------------------
/*
COLUMNA: UNICORN_ENTRY_YEAR

OBJETIVOS:
1.Cuántas empresas entraron a UNICORN en  2022,2023 y 2024
2.Nombre de las  empresas que entraron a UNICORN en 2024
*/

--1.Cuántas empresas entraron a UNICORN en el 2022,2023 y 2024
SELECT Unicorn_entry_year , COUNT (*) AS EMPRESAS
FROM [Unicorn_Startups] 
WHERE Unicorn_entry_year BETWEEN 2022 AND 2024
GROUP BY Unicorn_entry_year;

--2.Nombre de las  empresas que entraron a UNICORN en 2024
SELECT Industry ,Unicorn_entry_year 
FROM [Unicorn_Startups]
WHERE Unicorn_entry_year = 2024;

---------------------- EXPLORACIÓN COLUMNA PROFIT LOSS FY22 ----------------------------
/*
COLUMNA: PROFIT_LOSS_FY22

OBJETIVO:

*LIMPIEZA
1. Reemplazar valores 'NA' por NULL
para manejar correctamente datos faltantes.
2.Eliminar $ y cambiar tipo de dato
3.Valores y caracteres en difewrentes columnas 

*CONSULTAS
 4. Empresas con pérdidas en billones
 5. Industrias con más ganancias de mayor a menor 
 6. Industrias con más pérdidas de mayor a menor
 7.Cuántas startups unicornio hubo por año
 8. ¿Cuáles tres sectores industriales produjeron la mayor cantidad de empresas unicornio en la última década?
*/

--1. Reemplazar valores 'NA' por NULL
ALTER TABLE [Unicorn_Startups]
ALTER COLUMN PROFIT_LOSS_FY22 NVARCHAR(50) NULL;

UPDATE [Unicorn_Startups] 
SET PROFIT_LOSS_FY22= Null
WHERE PROFIT_LOSS_FY22= 'NA'

--2.Eliminar $ y cambiar tipo de dato

UPDATE [Unicorn_Startups] 
SET PROFIT_LOSS_FY22= REPLACE (PROFIT_LOSS_FY22 , '$' ,'');

--3. Separar valores y caracteres 
ALTER TABLE Unicorn_Startups
ADD ESCALA_PRO_LOSS varchar(50);

UPDATE Unicorn_Startups 
SET ESCALA_PRO_LOSS =
CASE 
    When PROFIT_LOSS_FY22 LIKE '%Million' then 'Million'
    When PROFIT_LOSS_FY22 LIKE '%Billion' then 'Billion'
END; 
--***********************REMPLAZO CARACTERES***************************************
UPDATE [Unicorn_Startups] 
SET PROFIT_LOSS_FY22= REPLACE (PROFIT_LOSS_FY22 , 'Million' ,'');

UPDATE [Unicorn_Startups] 
SET PROFIT_LOSS_FY22= REPLACE (PROFIT_LOSS_FY22 , 'Billion' ,'');

SELECT*FROM Unicorn_Startups

--*****************CONVERSIÓN VALORES A MILLIONES Y BILLIONES***********************

UPDATE Unicorn_Startups
SET PROFIT_LOSS_FY22=PROFIT_LOSS_FY22*1000000
WHERE ESCALA_PRO_LOSS ='Million';

UPDATE Unicorn_Startups
SET PROFIT_LOSS_FY22=PROFIT_LOSS_FY22*1000000000
WHERE ESCALA_PRO_LOSS ='Billion';

--4. Empresas con pérdidas en billones 
SELECT STARTUP_NAME ,INDUSTRY ,PROFIT_LOSS_FY22,ESCALA_PRO_LOSS 
FROM Unicorn_Startups
WHERE ESCALA_PRO_LOSS ='Billion';

--5. Industrias con más ganancias de mayor a menor 
SELECT INDUSTRY , sum (PROFIT_LOSS_FY22)  AS Industrias_Ganancias 
FROM Unicorn_Startups
GROUP BY INDUSTRY
HAVING SUM (PROFIT_LOSS_FY22) > 100000
ORDER BY SUM (PROFIT_LOSS_FY22) DESC ;

--6. Industrias con más pérdidas de mayor a menor 
SELECT INDUSTRY , sum (PROFIT_LOSS_FY22)  AS Industrias_Pérdidas 
FROM Unicorn_Startups
GROUP BY INDUSTRY
HAVING SUM (PROFIT_LOSS_FY22) < -1000000
ORDER BY SUM (PROFIT_LOSS_FY22) DESC ;

--7.Cuántas startups unicornio hubo por año
SELECT UNICORN_ENTRY_YEAR, Count(UNICORN_ENTRY_YEAR) as UNICORNIOS_CADA_AÑO
FROM Unicorn_Startups
GROUP BY UNICORN_ENTRY_YEAR
ORDER BY UNICORNIOS_CADA_AÑO DESC;


--8. ¿Cuáles tres sectores industriales produjeron la mayor cantidad de empresas unicornio en la última década?

SELECT TOP 3
       Industry,
       COUNT(*) as TOTAL_UNICORN
FROM Unicorn_Startups
WHERE UNICORN_ENTRY_YEAR BETWEEN 2016 AND 2026
GROUP BY Industry 
ORDER BY TOTAL_UNICORN DESC;

---------------------- EXPLORACIÓN COLUMNA CURRENT VALUATION ----------------------------
/*
COLUMNA: CURRENT VALUATION

OBJETIVO:

*LIMPIEZA
1.Eliminar $ y cambiar tipo de dato
2.Valores y caracteres en diferentes columnas 
3.Eliminar caracteres , trasformar dato y convertir datos 

*CONSULTAS
 4. ¿En qué año se crearon más unicornios?
 5. Estados actuales de las empresas Unicorn 
*/

--1.Eliminar $ y cambiar tipo de dato
UPDATE Unicorn_Startups 
SET CURRENT_VALUATION=REPLACE(CURRENT_VALUATION ,'$','');

--2.Valores y caracteres en diferentes columnas 
ALTER TABLE Unicorn_Startups
ADD ESCALA_CURR_VALUATE VARCHAR (50);

UPDATE Unicorn_Startups
SET ESCALA_CURR_VALUATE=
CASE 
    WHEN CURRENT_VALUATION LIKE '%Billion' THEN 'Billion'
END;

--3.Eliminar caracteres , trasformar dato y convertir datos 
UPDATE Unicorn_Startups 
SET CURRENT_VALUATION=REPLACE(CURRENT_VALUATION ,'Billion','');
--==========================================================
UPDATE [Unicorn_Startups] 
SET CURRENT_VALUATION= Null
WHERE CURRENT_VALUATION= 'NA';
--==========================================================
ALTER TABLE Unicorn_Startups
ALTER COLUMN CURRENT_VALUATION DECIMAL (20,0);
--==========================================================
UPDATE Unicorn_Startups
SET CURRENT_VALUATION=CURRENT_VALUATION*1000000000
WHERE ESCALA_CURR_VALUATE ='Billion';

SELECT *FROM Unicorn_Startups

SELECT INDUSTRY,  CAST(ROUND(AVG(CURRENT_VALUATION),0) AS BIGINT) AS VALORACION_MEDIA_SECTOR 
FROM Unicorn_Startups
GROUP BY INDUSTRY;

--4. ¿En qué año se crearon más unicornios?
SELECT TOP 1
      UNICORN_ENTRY_YEAR,
      COUNT(UNICORN_ENTRY_YEAR) AS AÑO_MAS_UNICORN
FROM Unicorn_Startups
GROUP BY UNICORN_ENTRY_YEAR
ORDER BY AÑO_MAS_UNICORN DESC;

--5. Estados actuales de las empresas Unicorn 
SELECT STATUS, COUNT (STATUS) AS STATUS_TOTALES
FROM Unicorn_Startups
GROUP BY STATUS
ORDER BY STATUS_TOTALES ASC;