/*
Unlike Java's threads that share memory, Isolates communicate via message passing, 
 ensuring safer and more predictable parallel execution.

Dart uses isolates instead of threads, which have their own memory and don’t share data, 
preventing race conditions and deadlocks. 
Communication between isolates is done through message passing, 
making concurrency simpler and safer compared to Java’s thread-based model, 
where shared memory requires complex synchronization.
*/