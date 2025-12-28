/*
============================================================
📌 FILE: event_loop_complete_master.dart
📂 FOLDER: 01_event_loop
============================================================

🧠 GOAL
-------
This SINGLE file explains EVERYTHING about the Dart Event Loop
with INTERVIEW-READY DEFINITIONS + runnable examples.

============================================================
INTERVIEW DEFINITIONS (MEMORIZE THESE)
============================================================

EVENT LOOP — INTERVIEW DEFINITION
--------------------------------
"The event loop is a scheduler in the Dart runtime that executes
asynchronous callbacks only after the call stack becomes empty."

MICROTASK QUEUE — INTERVIEW DEFINITION
--------------------------------------
"The microtask queue holds high-priority asynchronous callbacks
that must run before any event is processed."

EVENT QUEUE — INTERVIEW DEFINITION
----------------------------------
"The event queue holds normal-priority asynchronous tasks such
as timers, I/O operations, and Future callbacks."

ASYNC EXECUTION — INTERVIEW DEFINITION
--------------------------------------
"Asynchronous execution in Dart means scheduling work to run
later without blocking synchronous code."

IMPORTANT:
Async execution does NOT require the async keyword.

ASYNC KEYWORD — INTERVIEW DEFINITION
------------------------------------
"The async keyword is syntactic sugar that allows the use of await.
It does not create threads and does not make code parallel."

EVENT LOOP PRIORITY RULE — INTERVIEW LINE
-----------------------------------------
"Microtasks are always executed before events, even when they
are created inside an event."

============================================================
FOUNDATION (DO NOT SKIP)
============================================================

• Dart has ONE execution thread per isolate
• Sync code runs via the CALL STACK
• Async code NEVER interrupts sync code
• Async callbacks wait in queues
• Event loop decides what runs NEXT

============================================================
EVENT LOOP ALGORITHM (EXACT)
============================================================

1️⃣ Execute all synchronous code
2️⃣ Drain ALL microtasks
3️⃣ Execute ONE event
4️⃣ Drain microtasks again
5️⃣ Repeat steps 2–4


============================================================
✅ EVENT LOOP ALGORITHM (EXACT — NAME BASED)
============================================================


How the Dart Event Loop actually works:

Synchronous Phase
→ Execute all synchronous code on the call stack.

Microtask Phase
→ When the call stack is empty, drain the Microtask Queue completely.

Event Phase
→ Execute ONE task from the Event Queue.

Post-Event Microtask Phase
→ After that event finishes, drain the Microtask Queue again.

Loop Continuation
→ If Event Queue still has tasks, repeat:

Drain Microtask Queue

Execute one Event

Drain Microtask Queue again

This cycle continues until both queues are empty.

Same Rule — One-Line Interview Version:
The Dart event loop runs synchronous code first, 
then repeatedly drains the microtask queue and executes one event at a time,
always prioritizing microtasks over events.

Sync first
Microtasks fully
One event
Microtasks again
Repeat
============================================================
*/

import 'dart:async';

void main() {
  print('==============================');
  print('EVENT LOOP – COMPLETE MASTER');
  print('==============================\n');

  // ========================================================
  // SYNC CODE (CALL STACK)
  // ========================================================
  print('SYNC: Program started');

  // ========================================================
  // EVENT QUEUE EXAMPLES
  // ========================================================
  Timer(Duration.zero, () {
    print('EVENT A executed');
  });

  Timer(Duration.zero, () {
    print('EVENT B start');

    // MICROTASK inside EVENT
    Future.microtask(() {
      print('MICROTASK inside EVENT B');
    });

    // EVENT inside EVENT
    Timer(Duration.zero, () {
      print('EVENT C executed');
    });

    print('EVENT B end');
  });

  // ========================================================
  // MICROTASK QUEUE EXAMPLE
  // ========================================================
  Future.microtask(() {
    print('MICROTASK 1 executed');
  });

  // ========================================================
  // COMMON MISTAKE DEMO
  // ========================================================
  print('SYNC: Still running sync code');
  print('SYNC: Program end');
}

/*
------------------------------------------------------------
STEP-BY-STEP EXECUTION (INTERVIEW GOLD)
------------------------------------------------------------

SYNC PHASE:
-----------
1️⃣ Program started
2️⃣ EVENT A registered → Event Queue
3️⃣ EVENT B registered → Event Queue
4️⃣ MICROTASK 1 registered → Microtask Queue
5️⃣ Program end
6️⃣ Call stack EMPTY

EVENT LOOP PHASE:
-----------------
7️⃣ Drain microtasks
   → MICROTASK 1 executed

8️⃣ Run ONE event
   → EVENT A executed

9️⃣ Drain microtasks again
   → none

🔟 Run next event
   → EVENT B start
   → EVENT B end

11️⃣ Drain microtasks again
   → MICROTASK inside EVENT B

12️⃣ Run next event
   → EVENT C executed

------------------------------------------------------------
GUARANTEED OUTPUT ORDER
------------------------------------------------------------

SYNC: Program started
SYNC: Still running sync code
SYNC: Program end
MICROTASK 1 executed
EVENT A executed
EVENT B start
EVENT B end
MICROTASK inside EVENT B
EVENT C executed

------------------------------------------------------------
COMMON INTERVIEW MISTAKES
------------------------------------------------------------

❌ "async creates a new thread"
❌ "Future runs in parallel"
❌ "await blocks the thread"
❌ "Timers run in background"
❌ "Microtasks are slow"

------------------------------------------------------------
CORRECT INTERVIEW MENTAL MODEL
------------------------------------------------------------

• Sync code runs FIRST
• Async work WAITS
• Microtasks have PRIORITY
• Events run ONE at a time
• Event loop schedules everything

------------------------------------------------------------
ONE-LINE INTERVIEW ANSWERS
------------------------------------------------------------

Q: What is the event loop?
A: A scheduler that runs async callbacks after sync code finishes.

Q: Why do microtasks run before events?
A: To guarantee async consistency.

Q: Does async/await create threads?
A: No. Only isolates create threads.

------------------------------------------------------------
FINAL GOLDEN RULE (MEMORIZE)
------------------------------------------------------------

Call stack first.
Microtasks next.
Events last.
Event loop decides.

============================================================
*/
