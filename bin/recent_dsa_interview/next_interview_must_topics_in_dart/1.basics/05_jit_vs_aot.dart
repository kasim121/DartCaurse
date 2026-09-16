/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
**JIT** means **Just In Time**. In Flutter, JIT is mainly used during development. 
The Dart code is compiled while the app is running, which enables **Hot Reload and Hot Restart**. 
This makes development faster because we can see code changes quickly.

**AOT** means **Ahead Of Time**. In Flutter, AOT is used for production release. 
The Dart code is compiled into **native machine code before the app runs**, 
which gives better startup time and performance.

The main difference is that **JIT compiles code during runtime for faster development, 
while AOT compiles code before runtime for better production performance**.
So, **JIT is mainly for development, and AOT is mainly for production**.



==========================================================
*/

void main() {
  print('JIT = development (Hot Reload)');
  print('AOT = production (native speed)');
}
