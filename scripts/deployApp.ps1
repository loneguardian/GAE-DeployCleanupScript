<#
.SYNOPSIS
Deploys a new Google App Engine version silently, routes traffic to it, 
and cleans up the previous version and its associated container image.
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

Write-Host "[deployApp] Deploying new App Engine version and switching traffic..." -ForegroundColor Cyan
gcloud app deploy app.yaml --stop-previous-version --quiet 

Write-Host "`n[deployApp] Deployment complete!" -ForegroundColor Cyan
