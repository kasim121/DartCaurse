import 'dart:async';

// ============================================================
// DART EVENT LOOP
// ============================================================
//
//                    EVENT LOOP
//                       │
//             ┌─────────┴─────────┐
//             ↓                   ↓
//       Microtask Queue       Event Queue
//             │                   │
//       Higher priority      Lower priority
//
//
//
// IMPORTANT:
//
// Normal function  → Synchronous by default
// async function   → Returns a Future
//
// async DOES NOT automatically mean Microtask Queue.
//
// The queue is decided by HOW the work is scheduled.
//
// ============================================================


// ============================================================
// 1. NORMAL SYNCHRONOUS FUNCTION
// ============================================================

void updateLoginState() {
  print('Synchronous function: Login state updated');
}


// ============================================================
// 2. ASYNC FUNCTION
// ============================================================
//
// async means:
// - Function returns a Future.
// - Function can use await.
//
// It is NOT automatically a Microtask Queue task.
// ============================================================

Future<void> fetchUserData() async {
  print('Async function: API request started');

  final data = await Future.delayed(
    const Duration(seconds: 1),
    () => 'User data received',
  );

  print('Async function: $data');
}


// ============================================================
// MICROTASK QUEUE
// ============================================================
//
// Main syntax:
//
// scheduleMicrotask(() {
//   // task
// });
//
//
// WHAT CAN WE PUT INSIDE?
//
// 1. Direct synchronous code
// 2. Call a synchronous function
// 3. Start an async function
//
// IMPORTANT:
// The callback itself is the Microtask Queue task.
// ============================================================


// ------------------------------------------------------------
// MICROTASK TYPE 1
// Direct synchronous code
// ------------------------------------------------------------

void microtaskDirect() {
  scheduleMicrotask(() {
    print('Microtask 1: direct synchronous code');
  });
}


// ------------------------------------------------------------
// MICROTASK TYPE 2
// Call a synchronous function
// ------------------------------------------------------------

void microtaskSyncFunction() {
  scheduleMicrotask(() {
    updateLoginState();
  });
}


// ------------------------------------------------------------
// MICROTASK TYPE 3
// Call/start an async function
// ------------------------------------------------------------

void microtaskAsyncFunction() {
  scheduleMicrotask(() {
    fetchUserData();
  });
}


// ============================================================
// EVENT QUEUE
// ============================================================
//
// Common ways you will see event-based scheduling:
//
// 1. Timer()
// 2. Timer.run()
// 3. Future.delayed()
//
// The callback can contain:
// - Direct synchronous code
// - A synchronous function call
// - An async function call
// ============================================================


// ------------------------------------------------------------
// EVENT TYPE 1
// Timer()
// ------------------------------------------------------------

void eventTimer() {
  Timer(
    const Duration(seconds: 1),
    () {
      print('Event Queue 1: Timer callback');
    },
  );
}


// ------------------------------------------------------------
// EVENT TYPE 2
// Timer.run()
// ------------------------------------------------------------

void eventTimerRun() {
  Timer.run(() {
    print('Event Queue 2: Timer.run callback');
  });
}


// ------------------------------------------------------------
// EVENT TYPE 3
// Future.delayed()
// ------------------------------------------------------------

void eventFutureDelayed() {
  Future.delayed(
    const Duration(seconds: 1),
    () {
      print('Event Queue 3: Future.delayed callback');
    },
  );
}


// ------------------------------------------------------------
// EVENT TYPE 4
// Event callback calling a synchronous function
// ------------------------------------------------------------

void eventCallsSyncFunction() {
  Timer.run(() {
    updateLoginState();
  });
}


// ------------------------------------------------------------
// EVENT TYPE 5
// Event callback calling an async function
// ------------------------------------------------------------

void eventCallsAsyncFunction() {
  Timer.run(() {
    fetchUserData();
  });
}


// ============================================================
// REAL-TIME LOGIN EXAMPLE
// ============================================================
//
// Imagine a Flutter login screen.
//
// User taps Login
//       ↓
// Validate input
//       ↓
// Show loading
//       ↓
// Start API
//       ↓
// API returns later
//
// ============================================================

Future<String> loginApi() async {
  print('API: Login request sent');

  final response = await Future.delayed(
    const Duration(seconds: 2),
    () => 'Login successful',
  );

  return response;
}


Future<void> login() async {

  // Synchronous
  print('Login: User clicked Login');

  updateLoginState();

  // Microtask
  scheduleMicrotask(() {
    print('Microtask: update login state');
  });

  // Event Queue
  Timer(
    const Duration(seconds: 1),
    () {
      print('Event Queue: timeout check');
    },
  );

  // Async API call
  final response = await loginApi();

  print('Login: $response');
}


// ============================================================
// QUEUE PRIORITY EXAMPLE
// ============================================================
//
// This example is only to understand:
//
// Synchronous
//      ↓
// Microtask Queue
//      ↓
// Event Queue
//
// ============================================================

void queuePriorityExample() {

  print('1. Synchronous');

  scheduleMicrotask(() {
    print('2. Microtask Queue');
  });

  Timer.run(() {
    print('3. Event Queue');
  });

  print('4. Synchronous');
}


// ============================================================
// MAIN
// ============================================================

Future<void> main() async {

  // ==========================================================
  // SYNCHRONOUS FUNCTION
  // ==========================================================

  print('========== SYNCHRONOUS ==========');

  updateLoginState();


  // ==========================================================
  // ASYNC FUNCTION
  // ==========================================================

  print('\n========== ASYNC FUNCTION ==========');

  await fetchUserData();


  // ==========================================================
  // MICROTASK QUEUE
  // ==========================================================

  print('\n========== MICROTASK QUEUE ==========');

  // 1. Direct synchronous code
  microtaskDirect();

  // 2. Call synchronous function
  microtaskSyncFunction();

  // 3. Start async function
  microtaskAsyncFunction();


  // Give microtasks time to execute.
  await Future.delayed(
    const Duration(seconds: 2),
  );


  // ==========================================================
  // EVENT QUEUE
  // ==========================================================

  print('\n========== EVENT QUEUE ==========');

  // Timer
  eventTimer();

  // Timer.run
  eventTimerRun();

  // Future.delayed
  eventFutureDelayed();

  // Event calling sync function
  eventCallsSyncFunction();

  // Event calling async function
  eventCallsAsyncFunction();


  // Give event tasks time to execute.
  await Future.delayed(
    const Duration(seconds: 2),
  );


  // ==========================================================
  // REAL-TIME LOGIN
  // ==========================================================

  print('\n========== REAL LOGIN FLOW ==========');

  await login();


  // ==========================================================
  // QUEUE PRIORITY
  // ==========================================================

  print('\n========== QUEUE PRIORITY ==========');

  queuePriorityExample();

  await Future.delayed(
    const Duration(milliseconds: 100),
  );
}