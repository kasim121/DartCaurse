/*
============================================================
📦 dart_async_programming_mastery
============================================================

This project is a COMPLETE, STEP-BY-STEP mastery guide
for Async Programming in Dart & Flutter.

Learning order is intentional:
FOUNDATION → EVENT LOOP → FUTURE → STREAM → ISOLATE → FLUTTER

------------------------------------------------------------
📁 ROOT
------------------------------------------------------------

dart_async_programming_mastery/
│
├── README.md
│   - High-level overview
│   - How to study this repo
│   - Learning roadmap
│
├── 00_execution_model/               // 🔥 FOUNDATION (MOST IMPORTANT)
│   ├── single_thread_model.dart
│   │   - Dart has ONE execution thread per isolate
│   │   - Why everything blocks if thread is busy
│   │
│   ├── call_stack_and_execution.dart
│   │   - How functions enter/exit call stack
│   │   - Why call stack must be empty for async to run
│   │
│   ├── blocking_vs_yielding.dart
│   │   - Blocking loops vs yielding async code
│   │   - Why while-loops freeze apps
│   │
│   ├── why_async_is_not_parallel.dart
│   │   - async/await ≠ multithreading
│   │   - Concurrency vs Parallelism
│   │
│   ├── event_loop_in_runtime.dart
│   │   - Why event loop exists
│   │   - How Dart runtime schedules work
│   │
│   └── isolate_vs_thread.dart
│       - Isolate ≠ Thread
│       - Why Dart avoids shared memory
│
------------------------------------------------------------
📁 01_event_loop/                     // HOW ASYNC IS SCHEDULED
------------------------------------------------------------
│
├── event_loop_overview.dart
│   - What the event loop is
│   - When it runs
│
├── microtask_queue.dart
│   - Future.microtask
│   - then(), await continuation
│
├── event_queue.dart
│   - Timer, I/O, Future()
│
├── execution_order_examples.dart
│   - Sync vs microtask vs event order
│
└── common_event_loop_mistakes.dart
    - Blocking code
    - Wrong expectations from async
│
------------------------------------------------------------
📁 02_future/                         // SINGLE ASYNC RESULT
------------------------------------------------------------
│
├── 01_future_basics/
│   ├── future_definition.dart
│   ├── creating_futures.dart
│   ├── consuming_futures.dart
│   ├── async_await_flow.dart
│   └── error_handling.dart
│
├── 02_execution_patterns/
│   ├── sequential_execution.dart
│   ├── concurrent_execution.dart
│   ├── blocking_vs_non_blocking.dart
│   └── when_future_is_wrong_choice.dart
│
├── 03_future_utilities/
│   ├── future_delayed.dart
│   ├── future_wait.dart
│   ├── future_any.dart
│   └── future_for_each.dart
│
├── 04_completer_and_callbacks/
│   ├── completer_basics.dart
│   ├── timer_with_completer.dart
│   ├── converting_callback_to_future.dart
│   └── when_not_to_use_completer.dart
│
└── 05_common_mistakes/
    ├── forgotten_await.dart
    ├── async_without_await.dart
    ├── blocking_sync_code.dart
    └── completer_bugs.dart
│
------------------------------------------------------------
📁 03_stream/                         // MULTIPLE ASYNC EVENTS
------------------------------------------------------------
│
├── stream_basics.dart
├── single_subscription_stream.dart
├── broadcast_stream.dart
├── stream_controller.dart
├── async_generator.dart
├── stream_transformers.dart
├── backpressure_and_buffering.dart
└── real_world_streams.dart
│
------------------------------------------------------------
📁 04_isolate/                        // TRUE PARALLELISM
------------------------------------------------------------
│
├── isolate_basics.dart
├── isolate_lifecycle.dart
├── isolate_vs_future.dart
├── message_passing.dart
├── compute_example.dart
├── heavy_cpu_task_example.dart
└── when_to_use_isolate.dart
│
------------------------------------------------------------
📁 05_flutter_async/                  // FLUTTER-SPECIFIC ASYNC
------------------------------------------------------------
│
├── future_builder.dart
├── stream_builder.dart
├── init_state_async.dart
├── mounted_and_context.dart
├── navigation_after_await.dart
├── animation_and_event_loop.dart
└── common_flutter_async_bugs.dart
│
------------------------------------------------------------
📁 06_advanced_optional/              // DEEPER RUNTIME TOPICS
------------------------------------------------------------
│
├── zones_and_error_handling.dart
├── cancellation_and_cleanup.dart
├── retry_and_timeout_patterns.dart
└── async_architecture_patterns.dart
│
------------------------------------------------------------
📁 07_interview_ready/                // QUICK REVISION
------------------------------------------------------------
│
├── definitions_one_liners.dart
├── future_vs_stream.dart
├── future_vs_isolate.dart
├── event_loop_tricky_questions.dart
└── system_design_async_notes.dart

============================================================
🧠 CORE IDEA
============================================================
• Dart = single-thread per isolate
• Async = non-blocking, NOT parallel
• Event loop runs only when thread is free
• Futures & Streams use the event loop
• Isolates give real parallelism

============================================================
*/
