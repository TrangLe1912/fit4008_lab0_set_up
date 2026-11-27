-- LAB00 - Kiem tra moi truong (chi doc)
SELECT 1 AS ConnectionTest;

SELECT @@VERSION AS SQLServerVersion;

SELECT
    SERVERPROPERTY('MachineName') AS ServerName,
    SERVERPROPERTY('ProductVersion') AS ProductVersion,
    SERVERPROPERTY('Edition') AS Edition,
    DB_NAME() AS CurrentDatabase;
