@echo off
echo ========================================
echo    Creating GameZone Database
echo ========================================
echo.

echo [1] Checking SQL Server connection...
sqlcmd -S "LAPTOP-TVT4RC5T\SQLEXPRESS" -E -Q "SELECT @@VERSION" -b
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Failed to connect to SQL Server
    echo Please make sure SQL Server is running
    pause
    exit /b 1
)
echo ✅ SQL Server connection successful
echo.

echo [2] Creating GameZone database...
sqlcmd -S "LAPTOP-TVT4RC5T\SQLEXPRESS" -E -i "create-database-simple.sql"
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Failed to create database
    pause
    exit /b 1
)
echo ✅ Database created successfully
echo.

echo [3] Running Entity Framework migrations...
dotnet ef database update
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Failed to run migrations
    echo Please run 'Update-Database' in Visual Studio Package Manager Console
    pause
    exit /b 1
)
echo ✅ Migrations completed successfully
echo.

echo ========================================
echo    Setup Completed Successfully!
echo ========================================
echo.
echo You can now run the application in Visual Studio
echo Press any key to exit...
pause 