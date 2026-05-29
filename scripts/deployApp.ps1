<#
.SYNOPSIS
Deploys a new Google App Engine version silently, routes traffic to it.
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

Write-Host "[deployApp] Deploying new App Engine version and switching traffic..." -ForegroundColor Cyan
gcloud app deploy app.yaml --stop-previous-version --quiet 

Write-Host "`n[deployApp] Deployment complete!" -ForegroundColor Cyan
