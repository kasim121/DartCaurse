/*
==========================================================
1. JIT (Just-In-Time Compilation)
JIT compiles code while the application is running. It supports hot reload, making development faster.

Example: During Flutter development, you change the UI and see the changes quickly using hot reload.
2. AOT (Ahead-Of-Time Compilation)
AOT compiles code before the application runs, producing optimized native machine code for release builds.

Example: When you build a Flutter app for release, AOT helps the app run efficiently.
Easy interview answer
- JIT: Compiles code at runtime; mainly used during development.
- AOT: Compiles code before runtime; used for production release builds.
Remember: JIT = Development. AOT = Production.
*/

void main() {
  print('JIT : flutter run — compile while running, Hot Reload');
  print('AOT : flutter build apk — compile before running');
}
