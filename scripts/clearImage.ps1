<#
.SYNOPSIS
Cleans up Google Artifacts Registry images for the GAE service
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

Write-Host "[clearImage] Identifying images to clean up..." -ForegroundColor Cyan
$imageDigests = gcloud artifacts docker images list $imagePackage --format="value(version)"

if ($imageDigests) {
    foreach ($digest in $imageDigests) {
        Write-Host "`n-> Deleting image digest: $digest" -ForegroundColor Green
        gcloud artifacts docker images delete "${imagePackage}@${digest}" --quiet --delete-tags
    }
} else {
    Write-Host "`n[clearImage] No images found to delete." -ForegroundColor Yellow
}

Write-Host "`n[clearImage] Image registry clean up complete." -ForegroundColor Cyan
