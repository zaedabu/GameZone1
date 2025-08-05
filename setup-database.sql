-- ========================================
--    GameZone Database Setup
-- ========================================

-- إنشاء قاعدة البيانات
IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = 'GameZone')
BEGIN
    CREATE DATABASE GameZone;
    PRINT '✅ Database GameZone created successfully!';
END
ELSE
BEGIN
    PRINT 'ℹ️ Database GameZone already exists!';
END
GO

USE GameZone;
GO

-- إنشاء جدول Categories
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Categories')
BEGIN
    CREATE TABLE Categories (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Name NVARCHAR(250) NOT NULL
    );
    PRINT '✅ Table Categories created successfully!';
END
ELSE
BEGIN
    PRINT 'ℹ️ Table Categories already exists!';
END
GO

-- إنشاء جدول Devices
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Devices')
BEGIN
    CREATE TABLE Devices (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Name NVARCHAR(250) NOT NULL,
        Icon NVARCHAR(50) NOT NULL
    );
    PRINT '✅ Table Devices created successfully!';
END
ELSE
BEGIN
    PRINT 'ℹ️ Table Devices already exists!';
END
GO

-- إنشاء جدول Games
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Games')
BEGIN
    CREATE TABLE Games (
        Id INT IDENTITY(1,1) PRIMARY KEY,
        Name NVARCHAR(250) NOT NULL,
        Description NVARCHAR(2500) NOT NULL,
        Cover NVARCHAR(500) NOT NULL,
        CategoryId INT NOT NULL,
        FOREIGN KEY (CategoryId) REFERENCES Categories(Id)
    );
    PRINT '✅ Table Games created successfully!';
END
ELSE
BEGIN
    PRINT 'ℹ️ Table Games already exists!';
END
GO

-- إنشاء جدول GameDevices
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'GameDevices')
BEGIN
    CREATE TABLE GameDevices (
        GameId INT NOT NULL,
        DeviceId INT NOT NULL,
        PRIMARY KEY (GameId, DeviceId),
        FOREIGN KEY (GameId) REFERENCES Games(Id),
        FOREIGN KEY (DeviceId) REFERENCES Devices(Id)
    );
    PRINT '✅ Table GameDevices created successfully!';
END
ELSE
BEGIN
    PRINT 'ℹ️ Table GameDevices already exists!';
END
GO

-- إدراج البيانات الأولية في Categories
IF NOT EXISTS (SELECT * FROM Categories WHERE Id = 1)
BEGIN
    INSERT INTO Categories (Id, Name) VALUES 
    (1, 'Sports'),
    (2, 'Action'),
    (3, 'Adventure'),
    (4, 'Racing'),
    (5, 'Fighting'),
    (6, 'Film');
    PRINT '✅ Categories data inserted successfully!';
END
ELSE
BEGIN
    PRINT 'ℹ️ Categories data already exists!';
END
GO

-- إدراج البيانات الأولية في Devices
IF NOT EXISTS (SELECT * FROM Devices WHERE Id = 1)
BEGIN
    INSERT INTO Devices (Id, Name, Icon) VALUES 
    (1, 'PlayStation', 'bi bi-playstation'),
    (2, 'xbox', 'bi bi-xbox'),
    (3, 'Nintendo Switch', 'bi bi-nintendo-switch'),
    (4, 'PC', 'bi bi-pc-display');
    PRINT '✅ Devices data inserted successfully!';
END
ELSE
BEGIN
    PRINT 'ℹ️ Devices data already exists!';
END
GO

PRINT '========================================';
PRINT '✅ GameZone Database Setup Completed!';
PRINT '========================================'; 