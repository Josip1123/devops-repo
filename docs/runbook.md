# Runbook

Waypoint, a small URL-shortening application in this project, is hosted on Azure. It runs in the Azure Container Apps `ca-waypoint-josip` in resource group `JosipTanfara`.

Secrets check completed manually and via local instance of Gitleaks

https://ca-waypoint-josip.random-string.swedencentral.azurecontainerapps.io

## Deploy

Pushing to `main` triggers the pipeline. The pipeline builds the app, runs tests and deploys the application. Infrastructure as code is provided as Bicep files, and the container technology used is Docker.

The status of each run can be followed in the GitHub Actions section on GitHub, and `/health` shows whether the site is serving requests and which version of the app is running. The earlier version of the build uses Azure Web App.

## Roll back

If the build fails and a rollback is needed, navigate to the Actions menu on GitHub, select the last successful pipeline run (green run) and click **Re-run all jobs**. This triggers a rollback to the previous version.

If the rollback worked, `/health` should show the previous (working) version.

Rollback was performed on Azure Webb-App version of the application during the development.

## Logs

Waypoint writes startup messages and one line per request to the container console, for example `GET /health 200`.

In Azure Portal, open the Container App `ca-waypoint-josip`, select **Monitoring → Log stream → Console**, and choose the active revision.

## Last tested

2026-11-19: Successful run and app deployment using the steps above.

## Evidence

Rolled back on 2026-10-22.

Commit: `e178520`

Commit message: `Revert "feat: report health from the environment"`

Health Check returned `200 OK`, and the response contained the required ID.

The rollback was performed on Azure Web App, even though the current build uses Web App Container.
