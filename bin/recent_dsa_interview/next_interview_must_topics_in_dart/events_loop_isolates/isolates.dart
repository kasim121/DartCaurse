/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Isolate is a separate worker with its own memory.
Flutter UI runs on the main isolate.
Heavy CPU work can freeze UI, so I move it to another isolate.
Isolates talk using SendPort and ReceivePort, not shared memory."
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