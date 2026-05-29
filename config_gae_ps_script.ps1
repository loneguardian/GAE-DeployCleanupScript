# config.ps1
$serviceName = "default"
$projectId   = ""
$region      = "asia-southeast1"
$repoName    = "gae-standard"

# derived variables
$imagePackage = "$region-docker.pkg.dev/$projectId/$repoName/app/$serviceName"