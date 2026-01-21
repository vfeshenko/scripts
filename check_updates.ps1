# Script to check for missing Windows Updates based on a list
# Usage: .\check_updates.ps1 -ListFile "required_updates.txt"

param (
    [string]$ListFile = "required_updates.txt"
)

if (-not (Test-Path $ListFile)) {
    Write-Error "File '$ListFile' not found."
    exit 1
}

$RequiredUpdates = Get-Content $ListFile | Where-Object { $_ -match "^KB\d+" } | ForEach-Object { $_.Trim() }
$InstalledUpdates = Get-HotFix | Select-Object -ExpandProperty HotFixID

$MissingUpdates = @()
$PresentUpdates = @()

foreach ($Update in $RequiredUpdates) {
    if ($InstalledUpdates -contains $Update) {
        $PresentUpdates += $Update
    } else {
        $MissingUpdates += $Update
    }
}

Write-Host "Update Check Results:" -ForegroundColor Cyan
Write-Host "---------------------"
Write-Host "Total Required: $($RequiredUpdates.Count)"
Write-Host "Installed:      $($PresentUpdates.Count)"
Write-Host "Missing:        $($MissingUpdates.Count)"
Write-Host ""

if ($MissingUpdates.Count -gt 0) {
    Write-Host "Missing Updates:" -ForegroundColor Yellow
    foreach ($Missing in $MissingUpdates) {
        Write-Host " - $Missing"
    }
} else {
    Write-Host "All required updates are installed." -ForegroundColor Green
}
