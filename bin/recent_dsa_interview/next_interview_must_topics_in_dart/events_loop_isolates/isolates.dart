/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Isolate is Dart way for true parallel heavy work.

Flutter app mainly runs on main isolate.
UI rendering, gestures, and most Dart code are there.
If I do heavy CPU work on main isolate, like large JSON parsing or big computation,
frames can drop and UI feels freeze.

Isolate has its own memory and own event loop.
It does not share memory like normal threads.
So communication is by message passing with SendPort and ReceivePort.
In Flutter I often use compute() for simple one-shot background work.

I should also say: Future is concurrency on same isolate, Isolate is separate worker for parallelism.
That difference impresses interviewer.

So full answer is: what isolate is, why UI freezes, how isolate helps, and how it differs from Future."
==========================================================
*/

// ============================================================
// What is an Isolate?
// ============================================================

// What is it?
//
// "An Isolate is an independent execution environment in Dart.
// It has its own memory and its own event loop, so it doesn't
// share memory with other isolates."

// Why do we need it?
//
// "Flutter runs everything on the Main Isolate by default.
// If we perform heavy CPU work on the Main Isolate,
// the UI becomes slow or freezes.
//
// To avoid that, we move the heavy work to another isolate."

// How does it solve the problem?
//
// "Instead of blocking the Main Isolate,
// the heavy work runs in the background.
// Once it's finished, the result is sent back
// using SendPort and ReceivePort."

// Real Flutter Example
//
// "I use isolates for large JSON parsing,
// image compression, encryption,
// PDF generation and OCR."

// Interview Summary
//
// "So, whenever I have CPU-intensive work,
// I move it to an isolate to keep the UI responsive."