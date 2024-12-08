void main() {
  print('AOT Compilation Example:');
  for (int i = 0; i < 5; i++) {
    print('Count: $i'); // Precompiled before execution in AOT mode
  }
}
//After you finish your app, you build it for release to the Google Play Store or App Store. 
//At this point, Flutter switches to AOT compilation.

//flutter build apk --release


//AOT: When you build the app for release, 
//AOT compilation is used to create a highly optimized version of the app for better performance.

//JIT: While developing a Flutter app, you use JIT for fast hot reloads and quick testing.