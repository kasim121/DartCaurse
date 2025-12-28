/*
============================================================
📌 FILE: interview_ready_async_master.dart
📂 FOLDER: 07_interview_ready
============================================================

🎯 PURPOSE
---------
This file is for QUICK REVISION before interviews.

It consolidates:
• One-liner definitions
• Common comparisons
• Tricky event loop questions
• Async system design notes
• Stream generators (async*)

Read this ONCE before interview.
Answer ~95–100% async questions confidently.

============================================================
*/

/*
============================================================
1️⃣ DEFINITIONS — ONE LINERS (MUST MEMORIZE)
============================================================
*/

/// SYNC
/// Runs immediately on the call stack and blocks until finished.

/// ASYNC (Behavior)
/// Code scheduled to run later via the event loop.

/// async (Keyword)
/// Syntax sugar that allows using `await`.

/// await
/// Pauses the current function and yields execution back to runtime.

/// BLOCKING
/// CPU-bound work that keeps the thread busy and freezes the event loop.

/// YIELDING
/// Releasing the thread so the event loop can run (done via await).

/// EVENT LOOP
/// Scheduler that executes async callbacks when the call stack is empty.

/// MICROTASK
/// High-priority async task that runs before event queue tasks.

/// EVENT
/// Normal-priority async task (Timer, I/O, Future()).

/// FUTURE
/// Represents a single async result.

/// STREAM
/// Represents multiple async events over time.

/// async*
/// Creates a Stream by yielding multiple values asynchronously.

/// yield
/// Emits a value into a Stream created by async*.

/// yield*
/// Forwards another Stream into the current Stream.

/// ISOLATE
/// Independent Dart runtime with its own memory and event loop.

/// PARALLELISM
/// Running work on multiple CPU cores simultaneously (via isolates).

/*
============================================================
2️⃣ FUTURE vs STREAM
============================================================

Future:
• Single value
• One-time async result
• Example: API call, DB fetch

Stream:
• Multiple values over time
• Continuous async data
• Example: socket, UI events

INTERVIEW LINE:
"Use Future for one-time async results, Stream for continuous data."
*/

/*
============================================================
3️⃣ async vs async*
============================================================

async:
• Returns a Future
• Produces ONE value
• Example: API call

async*:
• Returns a Stream
• Produces MULTIPLE values
• Example: pagination, polling

sync* (for completeness):
• Returns Iterable
• Synchronous generator

INTERVIEW LINE:
"async returns a Future, async* returns a Stream."
*/

/*
============================================================
4️⃣ FUTURE vs ISOLATE
============================================================

Future:
• Same isolate
• Same thread
• Concurrency only
• NOT for CPU-heavy work

Isolate:
• New isolate
• New thread
• True parallelism
• For CPU-heavy work

INTERVIEW LINE:
"Futures provide concurrency, isolates provide parallelism."
*/

/*
============================================================
5️⃣ EVENT LOOP — TRICKY QUESTIONS
============================================================

Q1: Does async/await create a new thread?
A: No. It pauses execution and yields to the event loop.

Q2: Can async code interrupt sync code?
A: No. Sync code always runs first.

Q3: Why do microtasks run before events?
A: To maintain async consistency (e.g., await continuation).

Q4: Can microtasks starve events?
A: Yes, if microtasks keep scheduling microtasks.

Q5: Does Timer run immediately?
A: No. It is scheduled in the event queue.

Q6: When does the event loop run?
A: Only when the call stack is empty.

Q7: Why does while-loop freeze the app?
A: It blocks the call stack, so event loop cannot run.

EVENT LOOP ALGORITHM (EXACT WORDING):
------------------------------------
1) Execute all synchronous code
2) Drain the microtask queue completely
3) Execute one event from the event queue
4) Drain the microtask queue again
5) Repeat steps 2–4
*/

/*
============================================================
6️⃣ COMMON WRONG EXPECTATIONS (INTERVIEW TRAPS)
============================================================

❌ async makes code non-blocking automatically
❌ Future runs on a background thread
❌ await creates parallelism
❌ Timer runs immediately
❌ Event loop interrupts sync code
❌ async is required for async execution
❌ async* runs in parallel

CORRECT UNDERSTANDING:
• Blocking vs yielding matters
• Thread ≠ async
• Isolate ≠ Future
• async* is still single-threaded
*/

/*
============================================================
7️⃣ SYSTEM DESIGN — ASYNC NOTES (IMPORTANT)
============================================================

API CALLING:
• Use Future
• Add timeout
• Add retry with limits
• Handle cancellation

STATE UPDATES:
• Use Stream / async*
• Avoid manual polling

CPU-HEAVY TASKS:
• JSON parsing (large)
• Encryption
• Image processing
→ Use Isolate

UI SAFETY (Flutter):
• Never block main isolate
• Check mounted after await
• Cancel streams on dispose

ERROR HANDLING:
• Local try/catch for awaited calls
• Zones for global async errors

SCALABILITY RULE:
• I/O bound → Future / async / Stream
• CPU bound → Isolate
*/

/*
============================================================
8️⃣ FINAL INTERVIEW ONE-LINERS (GOLD)
============================================================

• "Async does not mean multi-threaded."
• "await pauses execution, it does not block the thread."
• "async* creates streams, not threads."
• "Futures are concurrent, isolates are parallel."
• "Event loop runs only when call stack is empty."
• "Microtasks always run before events."
• "Blocking code freezes the event loop."
• "Dart avoids shared memory to eliminate race conditions."

============================================================
FINAL MEMORY RULE (LOCK THIS)
============================================================

Sync → now  
Async → later  
await → yield  
while → block  
Microtask > Event  
Future → one result  
Stream / async* → many results  
Isolate → parallel  

============================================================
END OF INTERVIEW MASTER (COMPLETE)
============================================================
*/
