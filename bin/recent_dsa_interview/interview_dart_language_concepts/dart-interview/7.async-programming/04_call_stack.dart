/*
 * INTERVIEW: Call Stack
 *
 * Q: What is the call stack?
 * A: LIFO structure tracking active function calls. Each call pushes a frame; return pops it.
 *
 * Q: Stack overflow?
 * A: Too many nested calls (infinite recursion) exhaust stack → StackOverflowError.
 *
 * Q: Call stack vs event loop?
 * A: Call stack = synchronous execution path. Event loop schedules async callbacks AFTER sync code.
 *
 * Q: await and call stack?
 * A: await suspends the async function (saves state) without blocking the thread; other work runs.
 */

void main() {
  print('main() pushed onto stack');
  _a();
  print('main() resumed after _a returns');
}

void _a() {
  print('  _a() called');
  _b();
  print('  _a() returning');
}

void _b() {
  print('    _b() called');
  _c();
  print('    _b() returning');
}

void _c() {
  print('      _c() called — top of stack');
  print('      _c() returning — pop frame');
}

// Stack growth: main → _a → _b → _c
// Unwind:      _c → _b → _a → main
