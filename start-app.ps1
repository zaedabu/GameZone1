# تشغيل تطبيق GameZone
Write-Host "========================================" -ForegroundColor Green
Write-Host "    Starting GameZone Application" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""

Write-Host "[1] Building the application..." -ForegroundColor Yellow
dotnet build
if ($LASTEXITCODE -ne 0) {
    Write-Host "❌ Build failed" -ForegroundColor Red
    Read-Host "Press Enter to exit"
    exit 1
}
Write-Host "✅ Build successful" -ForegroundColor Green
Write-Host ""

Write-Host "[2] Running the application..." -ForegroundColor Yellow
Write-Host ""
Write-Host "🚀 Application is starting..." -ForegroundColor Cyan
Write-Host "📱 Open your browser and go to: http://localhost:5000" -ForegroundColor Cyan
Write-Host ""
Write-Host "Press Ctrl+C to stop the application" -ForegroundColor Yellow
Write-Host ""

dotnet run

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "    Application stopped" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Read-Host "Press Enter to exit" 