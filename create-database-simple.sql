-- إنشاء قاعدة البيانات GameZone
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'GameZone')
BEGIN
    CREATE DATABASE GameZone;
    PRINT 'Database GameZone created successfully!';
END
ELSE
BEGIN
    PRINT 'Database GameZone already exists!';
END
GO 