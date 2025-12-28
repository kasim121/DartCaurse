void main() {
  // STEP 1:
  // Synchronous execution starts immediately
  print('Start'); // prints first

  // STEP 2:
  // Future() WITHOUT async/await:
  // This schedules a task in the EVENT QUEUE (not microtask queue)
  // It does NOT execute immediately
  Future(() => print('Event task'));

  // STEP 3:
  // Continues synchronous execution
  print('End'); // prints second

  // STEP 4:
  // Call stack is now empty
  // Event loop checks:
  // 1) Microtask Queue → empty
  // 2) Event Queue → contains the Future task
  // So it executes the Future callback
}
