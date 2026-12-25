
$startTime = (Get-Date).AddHours(-24)

$events = @(Get-WinEvent -FilterHashtable @{
    LogName = 'Security'
    Id = 4625
    StartTime = $startTime
} -ErrorAction SilentlyContinue)

Write-Host "===== MINI SOC SECURITY REPORT ====="
Write-Host "Report Date: $(Get-Date)"
Write-Host "Monitoring Period: Last 24 Hours"
Write-Host "Failed Login Attempts: $($events.Count)"

if ($events.Count -ge 5) {
    Write-Host "ALERT: Multiple failed logins detected!" -ForegroundColor Red
} elseif ($events.Count -gt 0) {
    Write-Host "WARNING: Failed login detected." -ForegroundColor Yellow
} else {
    Write-Host "No failed logins found." -ForegroundColor Green
}

if ($events.Count -gt 0) {
    $events |
        Select-Object TimeCreated, Id, Message |
        Export-Csv "C:\SOC-Lab\Logs\FailedLogins.csv" -NoTypeInformation
}

Write-Host "===== REPORT COMPLETE ====="
