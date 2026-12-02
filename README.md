# M.S.G. – My Study Guide (Prototype)

A Flutter classroom demonstration prototype using local sample content. No account, backend, or paid API is required.

## Included demonstration features
- Home dashboard and sample student profile
- Learning style explainer for Visual, Auditory, Reading/Writing, and Kinesthetic approaches
- Short sample learning-preference assessment and result screen
- Study topic entry and prepared sample lesson
- Switchable visual/audio/notes lesson presentation modes
- Save/bookmark interaction and highlight demonstration
- Five-question interactive quiz with score screen
- Sample progress, quiz history, and study activity

## Build the APK using GitHub Actions
1. Create a new GitHub repository and upload the contents of this folder to its `main` branch.
2. Open the repository's **Actions** tab and enable workflows if GitHub asks.
3. Select **Build M.S.G. Android APK** and click **Run workflow** (or wait for the push-triggered build).
4. When the workflow finishes, open its run, scroll to **Artifacts**, and download `msg-study-guide-prototype-apk`.
5. Extract the ZIP. Install `app-release.apk` on your Android phone. You may need to allow installation from your browser or file manager.

The included workflow creates the Android platform project in CI, then builds a release APK. The APK is an unsigned-for-store demonstration build and is not Play Store ready.

## Prototype limitations to disclose during the presentation
- The assessment is a short demonstration, not the complete validated 30-item VARK instrument or a scored psychometric tool.
- Lesson creation uses prepared sample lesson content; it does not call an AI model or search the internet.
- Audio playback, PDF export, persistent accounts, cloud sync, and a real annotation canvas are future features.
- Progress and history screens use demonstration data and do not persist between app sessions.

## Local development
Install Flutter stable and Android Studio/Android SDK, then run:

```bash
flutter create --platforms=android --org com.msgstudyguide --project-name msg_study_guide .
flutter pub get
flutter run
```
