<#
.SYNOPSIS
Cleans up Google App Engine versions that is not the most recent.
#>

$ErrorActionPreference = "Continue"

# Get the directory of the current script to find the config file
$configPath = Join-Path -Path $PSScriptRoot -ChildPath "../config_gae_ps_script.ps1"

# Check if the file exists before trying to load it
if (Test-Path $configPath) {
    # DOT SOURCING: The dot before the path loads variables into the current scope
    . $configPath
} else {
    Write-Host "Error: config file not found!" -ForegroundColor Red
    exit
}

Write-Host "`n[clearAppEngineVersions] Identifying old versions to clean up..." -ForegroundColor Cyan

# Fetch versions that currently have 0% traffic routed to them
$oldVersionsList = gcloud app versions list --service=$serviceName --filter="traffic_split=0.0" --format="value(version.id)"

# Split the output into an array, ignoring empty lines
$oldVersions = $oldVersionsList -split '\r?\n' | Where-Object { ![string]::IsNullOrWhiteSpace($_) }

if ($oldVersions.Count -eq 0) {
    Write-Host "`n-> No previous versions found to delete." -ForegroundColor Yellow
} else {
    foreach ($oldVer in $oldVersions) {
        Write-Host "`n-> Processing old version: $oldVer" -ForegroundColor Green
        
        # 3. Delete the previous App Engine service version
        Write-Host "   -> Deleting App Engine version: $oldVer" -ForegroundColor Green
        gcloud app versions delete $oldVer --service=$serviceName --quiet
    }
}

Write-Host "`n[clearAppEngineVersions] Version cleanup complete!" -ForegroundColor Cyan