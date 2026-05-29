<#
.SYNOPSIS
Cleans up Google Artifacts Registry images for the GAE service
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

$imagePackage = "$region-docker.pkg.dev/$projectId/$repoName/app/$serviceName"

Write-Host "[clearImage] Clearing all images from registry package..." -ForegroundColor Cyan

# We list all digests in the package and delete them individually.
# This avoids deleting the actual 'package' entry in Artifact Registry.
Write-Host "[clearImage] Identifying images to clean up..." -ForegroundColor Cyan
$imageDigests = gcloud artifacts docker images list $imagePackage --format="value(version)"

if ($imageDigests) {
    foreach ($digest in $imageDigests) {
        Write-Host "`n   -> Deleting image digest: $digest" -ForegroundColor Green
        # We target the image by its full path + digest
        gcloud artifacts docker images delete "${imagePackage}@${digest}" --quiet --delete-tags
    }
    Write-Host "`n[clearImage] Registry cleared." -ForegroundColor Green
} else {
    Write-Host "`n[clearImage] No images found to delete." -ForegroundColor Yellow
}