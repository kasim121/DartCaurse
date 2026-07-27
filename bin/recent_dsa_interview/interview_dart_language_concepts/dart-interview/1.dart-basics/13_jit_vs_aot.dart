Dart supports two compilation modes:

JIT (Just-In-Time) and AOT (Ahead-Of-Time).

During development (Debug mode), Dart uses JIT compilation, which allows code to be compiled while the app is running. This enables Hot Reload and Hot Restart, making development much faster.

During production (Release/Profile mode), Dart uses AOT compilation, where the Dart code is compiled into native machine code before the app is installed. This provides faster startup, better performance, and smoother execution.
Flutter uses these Dart compilation modes. In Debug mode, Flutter benefits from Dart's JIT for Hot Reload. In Release mode, Flutter uses Dart's AOT-compiled native code to deliver near-native performance.