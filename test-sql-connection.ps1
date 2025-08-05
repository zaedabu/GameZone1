# اختبار الاتصال بـ SQL Server
Write-Host "Testing SQL Server Connection..." -ForegroundColor Green

# اختبار وجود SQL Server Service
$sqlService = Get-Service -Name "*SQL*" | Where-Object {$_.Status -eq "Running"}
if ($sqlService) {
    Write-Host "SQL Server Service is running: $($sqlService.Name)" -ForegroundColor Green
} else {
    Write-Host "SQL Server Service is not running!" -ForegroundColor Red
}

# اختبار الاتصال بقاعدة البيانات
try {
    $connectionString = "Server=LAPTOP-TVT4RC5T\SQLEXPRESS;Database=GameZone;Trusted_Connection=True;TrustServerCertificate=True;"
    
    # محاولة الاتصال باستخدام .NET
    try {
        Add-Type -AssemblyName System.Data.SqlClient
        $connection = New-Object System.Data.SqlClient.SqlConnection($connectionString)
    } catch {
        Write-Host "Using Microsoft.Data.SqlClient instead..." -ForegroundColor Yellow
        Add-Type -AssemblyName Microsoft.Data.SqlClient
        $connection = New-Object Microsoft.Data.SqlClient.SqlConnection($connectionString)
    }
    $connection.Open()
    Write-Host "Successfully connected to SQL Server!" -ForegroundColor Green
    $connection.Close()
} catch {
    Write-Host "Failed to connect to SQL Server: $($_.Exception.Message)" -ForegroundColor Red
}

# اختبار وجود قاعدة البيانات
try {
    $connectionString = "Server=LAPTOP-TVT4RC5T\SQLEXPRESS;Database=master;Trusted_Connection=True;TrustServerCertificate=True;"
    try {
        $connection = New-Object System.Data.SqlClient.SqlConnection($connectionString)
    } catch {
        $connection = New-Object Microsoft.Data.SqlClient.SqlConnection($connectionString)
    }
    $connection.Open()
    
    $command = $connection.CreateCommand()
    $command.CommandText = "SELECT name FROM sys.databases WHERE name = 'GameZone'"
    $result = $command.ExecuteScalar()
    
    if ($result) {
        Write-Host "Database 'GameZone' exists!" -ForegroundColor Green
    } else {
        Write-Host "Database 'GameZone' does not exist!" -ForegroundColor Yellow
    }
    
    $connection.Close()
} catch {
    Write-Host "Error checking database: $($_.Exception.Message)" -ForegroundColor Red
} 