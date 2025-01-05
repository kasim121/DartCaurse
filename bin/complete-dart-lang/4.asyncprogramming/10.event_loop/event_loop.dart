/*
The event loop is a mechanism that handles and processes asynchronous operations in a single-threaded environment.
Its main job is to:
Continuously check the message queue (or event queue) for tasks.
Execute tasks in the queue one by one, ensuring non-blocking operations.
*/
void main() {
  print("Start");

  // Call Stack: Synchronous tasks
  print("Sync Task 1");
  print("Sync Task 2");

  // Microtask Queue: High-priority asynchronous tasks
  Future.microtask(() => print("Microtask 1"));
  Future.microtask(() => print("Microtask 2"));
  Future.microtask(() => print("Microtask 3"));
  Future.microtask(() => print("Microtask 4"));
  Future.microtask(() => print("Microtask 5"));
  print("Sync Task 3");

  // Event Queue: Regular asynchronous tasks
  Future.delayed(Duration(seconds: 1), () {
    print("Event Queue Task 1");
  });
  Future.delayed(Duration(seconds: 2), () {
    print("Event Queue Task 2");
  });
  Future.delayed(Duration(seconds: 3), () {
    print("Event Queue Task 3");
  });
  print("Sync Task 4");
  Future.delayed(Duration(seconds: 4), () {
    print("Event Queue Task 4");
  });
  Future.delayed(Duration(seconds: 5), () {
    print("Event Queue Task 5");
  });

  print("Sync Task 5");
  // More synchronous tasks (Call Stack)
  print("End");
}
