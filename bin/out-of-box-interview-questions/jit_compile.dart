void main() {
  print('JIT Compilation Example:');
  for (int i = 0; i < 5; i++) {
    print('Count: $i'); // JIT compiles this loop at runtime
  }
}
/*
As soon as you change the code and save, Flutter uses JIT to update the app instantly, without restarting.

//JIT: While developing a Flutter app, you use JIT for fast hot reloads and quick testing.

//AOT: When you build the app for release, 
//AOT compilation is used to create a highly optimized version of the app for better performance.
*/