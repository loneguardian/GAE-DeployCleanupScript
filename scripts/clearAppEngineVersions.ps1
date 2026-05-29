<#
.SYNOPSIS
Clean up Google App Engine versions that is not the most recent.
#>

$ErrorActionPreference = "Continue"

# Load config
$configPath = Join-Path -Path $PSScriptRoot -ChildPath "../config.gae_deploy_script.ps1"

if (Test-Path $configPath) {
    . $configPath
} else {
    Write-Host "Error: config file not found!" -ForegroundColor Red
    exit
}

Write-Host "`n[clearAppEngineVersions] Identifying old versions to clean up..." -ForegroundColor Cyan

# Fetch versions that currently have 0% traffic routed to them (i.e. not the most recent version)
$oldVersionsList = gcloud app versions list --service=$serviceName --filter="traffic_split=0.0" --format="value(version.id)"

# Split the output into an array, ignoring empty lines
$oldVersions = $oldVersionsList -split '\r?\n' | Where-Object { ![string]::IsNullOrWhiteSpace($_) }

if ($oldVersions.Count -eq 0) {
    Write-Host "`n-> No previous versions found to delete." -ForegroundColor Yellow
} else {
    foreach ($oldVer in $oldVersions) {
        Write-Host "`n-> Deleting App Engine version: $oldVer" -ForegroundColor Green
        gcloud app versions delete $oldVer --service=$serviceName --quiet
    }
}

Write-Host "`n[clearAppEngineVersions] App version cleanup complete." -ForegroundColor Cyan
