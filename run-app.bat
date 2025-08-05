@echo off
echo ========================================
echo    Starting GameZone Application
echo ========================================
echo.

echo [1] Building the application...
dotnet build
if %ERRORLEVEL% NEQ 0 (
    echo ❌ Build failed
    pause
    exit /b 1
)
echo ✅ Build successful
echo.

echo [2] Running the application...
echo.
echo 🚀 Application is starting...
echo 📱 Open your browser and go to: http://localhost:5000
echo.
echo Press Ctrl+C to stop the application
echo.

dotnet run

echo.
echo ========================================
echo    Application stopped
echo ========================================
pause 