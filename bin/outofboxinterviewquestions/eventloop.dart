/*
The event loop is a crucial part of asynchronous programming in Dart. 
It ensures that synchronous tasks are executed first and that asynchronous tasks (like Future, Stream, 
and Timer) are handled efficiently without blocking the main execution thread. 
Callbacks are the mechanisms that let you specify code to be executed once asynchronous operations complete.


The event loop is responsible for managing the execution flow of both synchronous and asynchronous tasks in Dart, 
preventing the main thread from blocking. 
Callbacks are the mechanism that allows us to specify what should happen when asynchronous operations complete. 
The combination of the event loop and callbacks allows Dart to handle asynchronous programming efficiently, 
providing a smooth and responsive user experience without blocking the main execution thread.

*/
void main() {
  print("hi");

  // Adding a Future.delayed with a delay of 0 milliseconds
  Future.delayed(Duration(seconds: 10), () {
    print("bye");
  });

  print("hello");

  print('Start');

  // Initiating an asynchronous task (simulating network request)
  Future.delayed(Duration(seconds: 2), () {
    print('Async Task Completed');
  });

  // Registering a callback that will run when the Future completes
  Future.delayed(Duration(seconds: 1), () {
    print('Callback Executed After 1 Second');
  });

  print('End');
}
