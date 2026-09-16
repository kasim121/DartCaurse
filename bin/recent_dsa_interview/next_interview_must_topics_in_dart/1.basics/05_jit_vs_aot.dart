/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"JIT and AOT are two compilation modes in Dart, and Flutter uses both for different stages.

During development, Flutter uses JIT, Just In Time.
Code is compiled while app is running.
Because of that, I get Hot Reload and Hot Restart.
I can change UI and see result very fast without full rebuild every time.
That makes development speed high.

For production release, Flutter uses AOT, Ahead Of Time.
Dart code is compiled to native machine code before install.
So app starts faster, animations are smoother, and performance is closer to native.


==========================================================
*/

void main() {
  print('JIT = development (Hot Reload)');
  print('AOT = production (native speed)');
}
