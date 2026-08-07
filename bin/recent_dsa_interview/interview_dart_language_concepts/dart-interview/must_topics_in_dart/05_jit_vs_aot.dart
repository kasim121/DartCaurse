/*

/*
Why Dart is Used in Flutter:
Because it supports hot reload for fast development, 
AOT compilation for high performance, and asynchronous programming so the UI stays smooth during API calls..

Development Phase:
During development Flutter uses JIT (Just-In-Time) compilation, which allows 
Hot Reload for instant UI updates without restarting the app and Hot Restart to restart the app from main when major changes are made.

Production Phase:
For production Flutter uses AOT (Ahead-Of-Time) compilation, where Dart code is compiled into native machine code, 
resulting in faster startup, smooth animations, and near-native performance.
*/



Dart supports two compilation modes:

JIT (Just-In-Time) and AOT (Ahead-Of-Time).

During development (Debug mode), Dart uses JIT compilation, 
which allows code to be compiled while the app is running. 
This enables Hot Reload and Hot Restart, making development much faster.

During production (Release/Profile mode), 
Dart uses AOT compilation, where the Dart code is compiled into native machine code before the app is installed. 
This provides faster startup, better performance, and smoother execution.


*/