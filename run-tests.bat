@echo off
echo ========================================
echo    GameZone Database Tests
echo ========================================
echo.

echo [1] Testing SQL Server Connection...
powershell -ExecutionPolicy Bypass -File "test-sql-connection.ps1"
echo.

echo [2] Testing Database Connection...
cd DatabaseTest
dotnet run
cd ..
echo.

echo ========================================
echo    Tests Completed
echo ========================================
pause 