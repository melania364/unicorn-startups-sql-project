use [Unicorn Startups]

select*from Unicorn_Startups
--PROCEDIMIENTO ALMACENADO
--==========================================
EXEC Insertar_Unicorn 
'OpenAI',
'Artificial Intelligence',
2015,
2023,
-540000000,
'80 Billion',
3,
'Active',
'Million';

UPDATE Unicorn_Startups SET 
UNICORN_ENTRY_YEAR =2025
WHERE STARTUP_NAME = 'OpenAI';
--==========================================
EXEC Insertar_Unicorn 
'Stripe',
'Fintech',
2016,
2025,
1200000000,
'65 Billion',
12,
'Active',
'Billion';

SELECT * FROM Unicorn_Startups 
WHERE STARTUP_NAME='Stripe';
--==========================================
EXEC Insertar_Unicorn 
'Canva',
'Design Software',
2012,
2025,
420000000,
'26 Billion',
5,
'Active',
'Million';

SELECT * FROM Unicorn_Startups 
WHERE STARTUP_NAME='Canva';
--==========================================
EXEC Insertar_Unicorn 
'Notion',
'Productivity Software',
2016,
2021,
-15000000,
'10 Billion',
1,
'Active',
'Million';

SELECT * FROM Unicorn_Startups 
WHERE STARTUP_NAME='Notion';
--==========================================
EXEC Insertar_Unicorn 
'Kavak',
'E-commerce',
2016,
2026,
-250000000,
'8 Billion',
3,
'Active',
'Million';

SELECT * FROM Unicorn_Startups 
WHERE STARTUP_NAME='Kavak';
--==========================================
EXEC Insertar_Unicorn 
'Databricks',
'Big Data',
2013,
2026,
1000000000,
'43 Billion',
7,
'Active',
'Billion';

SELECT * FROM Unicorn_Startups 
WHERE STARTUP_NAME='Databricks';
--==========================================
EXEC Insertar_Unicorn 
'ByteDance',
'Social Media',
2012,
2026,
25000000000,
'220 Billion',
15,
'Active',
'Billion';

SELECT * FROM Unicorn_Startups 
WHERE STARTUP_NAME='ByteDance';
--==========================================
EXEC Insertar_Unicorn 
'Epic Games',
'Gaming',
2019,
2026,
5800000000,
'32 Billion',
8,
'Active',
'Billion';

SELECT * FROM Unicorn_Startups 
WHERE STARTUP_NAME='Epic Games';
--==========================================
EXEC Insertar_Unicorn 
'Glovo',
'Delivery',
2014,
2026,
-45000000,
'2 Billion',
2,
'Acquired',
'Million';

SELECT * FROM Unicorn_Startups 
WHERE STARTUP_NAME='Glovo';
--==========================================
EXEC Insertar_Unicorn 
'Robinhood',
'Fintech',
2013,
2025,
690000000,
'11 Billion',
3,
'Active',
'Million';

SELECT * FROM Unicorn_Startups 
WHERE STARTUP_NAME='Robinhood';
--==========================================
EXEC Insertar_Unicorn 
'Shein',
'E-commerce',
2008,
2016,
2000000000,
'66 Billion',
9,
'Active',
'Billion';


SELECT * FROM Unicorn_Startups 
WHERE STARTUP_NAME='Shein';
