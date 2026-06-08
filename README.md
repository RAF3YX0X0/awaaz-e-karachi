# Awaaz-e-Karachi

Truck-art themed civic issue reporting app for Karachi.

## Build APK in GitHub Actions

This repo includes a workflow that builds the Android APK in the cloud and uploads it as an artifact.

1. Push your branch to GitHub.
2. Open the `Build Android APK` workflow under the Actions tab.
3. Run the workflow manually with `workflow_dispatch`, or let it run automatically on pushes to `main` or `master`.
4. Download the artifact named `awaaz-e-karachi-apk` from the workflow run.

The APK is written to `build/app/outputs/flutter-apk/app-release.apk` inside the workflow runner.
