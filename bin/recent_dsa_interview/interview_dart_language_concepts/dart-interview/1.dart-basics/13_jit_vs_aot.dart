/*
JIT vs AOT COMPILATION (INTERVIEW)

What it is:
- JIT (Just-In-Time): compiles code at RUNTIME, while the program executes.
- AOT (Ahead-Of-Time): compiles code BEFORE runtime into native machine code.

Why it matters:
Dart uses both modes depending on platform — this is a frequent Flutter/Dart
architecture question.

Common Q&A:
┌──────────────┬─────────────────────────┬─────────────────────────┐
│              │ JIT                     │ AOT                     │
├──────────────┼─────────────────────────┼─────────────────────────┤
│ When         │ At runtime              │ Before app runs         │
│ Startup      │ Faster to start         │ Slower compile step     │
│ Execution    │ Slower (warm-up)        │ Faster steady-state     │
│ Hot reload   │ Yes (Flutter dev)       │ No                      │
│ Used in      │ dart run, flutter run   │ flutter build apk/ios   │
└──────────────┴─────────────────────────┴─────────────────────────┘

- Development: JIT enables hot reload and fast iteration.
- Production: AOT gives optimized native binaries (smaller, faster).
- Web: Dart compiles to JavaScript or WebAssembly depending on target.
*/

void main() {
  print('=== JIT vs AOT — Key Differences ===\n');

  const differences = [
    ('Compilation time', 'Runtime (JIT)', 'Build time (AOT)'),
    ('Hot reload', 'Supported in dev', 'Not supported'),
    ('Performance', 'Improves after warm-up', 'Optimized from start'),
    ('Use case', 'Development & debugging', 'Production release builds'),
    ('Dart command', 'dart run script.dart', 'dart compile exe/app-aot'),
  ];

  for (final (aspect, jit, aot) in differences) {
    print('$aspect:');
    print('  JIT → $jit');
    print('  AOT → $aot\n');
  }

  // Small runtime demo: same Dart code runs under either compilation mode.
  final message = compileModeDemo();
  print('Demo output: $message');
  print('\nNote: `dart run` uses JIT on VM; `dart compile exe` produces AOT binary.');
}

String compileModeDemo() {
  // This function behaves identically — the difference is HOW Dart compiles it.
  return 'Hello from Dart — compilation mode is transparent to this code.';
}
