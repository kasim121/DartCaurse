/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"JIT is used in debug mode while the app is running.
It gives Hot Reload, so development is fast.

AOT is used in release mode.
Code is compiled to native code before install,
so the app starts fast and runs smooth.

Simple: JIT for development, AOT for production."
==========================================================
*/

void main() {
  print('JIT = development (Hot Reload)');
  print('AOT = production (native speed)');
}
