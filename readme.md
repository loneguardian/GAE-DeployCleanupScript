# Powershell scripts: Google App Engine (GAE) deploy and cleanup

`vscode` tasks included.

## Scripts

1. [deployApp](scripts/deployApp.ps1): Deploy app to App Engine
1. [clearAppEngineVersions](scripts/clearAppEngineVersions.ps1) Clean up old app service versions
1. [clearImage](scripts/clearImage.ps1) Clean up artifact registry images

## Setup and usage

1. Copy files and `.vscode` folder into project folder.
1. Edit `config_gae_ps_script.ps1` file and update the Google Cloud parameters.
1. Make sure `gcloud` is logged in to the correct account and project id.
1. Run task `deploy and clean up`.

## Todo

1. Script to set the correct account and project everytime before deploy.

## Pull requests (PR)

I welcome PR for improvement to the script or visual feedback. PR for new feature is of low priority.
