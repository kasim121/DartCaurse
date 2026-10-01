/*
==========================================================
SPEAKING ANSWER

WHAT IS JIT
JIT means Just In Time.
The code is compiled while the app is running.
We use it in development with flutter run.
That is why Hot Reload works.

WHAT IS AOT
AOT means Ahead Of Time.
The Dart code is converted to native machine code
before the app runs.
We use it when we generate APK or IPA with
flutter build apk.

DIFFERENCE
JIT is for development. Fast reload.
AOT is for release. Faster start, smaller and faster app.
==========================================================
*/

void main() {
  print('JIT : flutter run — compile while running, Hot Reload');
  print('AOT : flutter build apk — compile before running');
}
