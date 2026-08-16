# My Life — Build APK from GitHub

1. Upload all files in this project to a GitHub repository (not the ZIP itself).
2. Open **Actions**.
3. Choose **Build My Life APK**.
4. Press **Run workflow**.
5. When it finishes, open the workflow run and download the artifact **my-life-apk**.
6. Inside the downloaded artifact is `app-release.apk`.

The workflow creates the Android platform files with `flutter create`, installs dependencies, generates the launcher icon, runs `flutter analyze`, and builds the release APK.
