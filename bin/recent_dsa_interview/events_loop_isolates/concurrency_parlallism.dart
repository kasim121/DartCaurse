
/*
========================================================
           CONCURRENCY VS PARALLELISM
========================================================

1. CONCURRENCY - DEFINITION
--------------------------------------------------------

Concurrency is the ability to manage multiple tasks
whose execution overlaps, allowing them to make progress
without necessarily executing at the same time.

Example:
Fetching user data while waiting for a network response
and allowing other tasks to proceed.


2. PARALLELISM - DEFINITION
--------------------------------------------------------

Parallelism is the execution of multiple tasks
at the same time using multiple processing resources,
such as CPU cores.

Example:
Processing two large datasets simultaneously
on separate CPU cores.


========================================================
                 KEY DIFFERENCES
========================================================

CONCURRENCY:
- Multiple tasks make progress over overlapping periods.
- Tasks may take turns executing.
- Does not require multiple CPU cores.
- Useful for managing asynchronous operations.
- Example: Fetching multiple API responses.

PARALLELISM:
- Multiple tasks execute simultaneously.
- Typically uses multiple CPU cores or processing resources.
- Useful for CPU-intensive computations.
- Example: Processing large datasets simultaneously.


========================================================
                 REAL-LIFE EXAMPLE
========================================================

CONCURRENCY:
One chef prepares two dishes by switching between tasks.

PARALLELISM:
Two chefs prepare different dishes at the same time.


========================================================
            CONCURRENCY IN DART
========================================================

Dart supports asynchronous programming using:
- Future
- async / await
- Future.wait()

Example:

Future<void> fetchUser() async {
  print('Fetching user...');

  await Future.delayed(Duration(seconds: 2));

  print('User fetched');
}

Future<void> fetchProducts() async {
  print('Fetching products...');

  await Future.delayed(Duration(seconds: 2));

  print('Products fetched');
}

Future<void> main() async {
  await Future.wait([
    fetchUser(),
    fetchProducts(),
  ]);
}

OUTPUT:

Fetching user...
Fetching products...
User fetched
Products fetched

EXPLANATION:

Both asynchronous operations make progress concurrently.
While waiting for one operation, other work can proceed.

IMPORTANT:
Future.wait() does not automatically create threads
or execute CPU-intensive tasks in parallel.


========================================================
             PARALLELISM IN DART
========================================================

Dart supports isolates for independent computation.

Each isolate has its own memory and event loop.
Isolates can execute simultaneously when the runtime
and hardware permit.

Example:

import 'dart:isolate';

int calculateSum(int n) {
  var sum = 0;

  for (var i = 1; i <= n; i++) {
    sum += i;
  }

  return sum;
}

Future<void> main() async {
  final result = await Isolate.run(
    () => calculateSum(1000000),
  );

  print(result);
}

OUTPUT:

500000500000

EXPLANATION:

Isolate.run() executes the computation in a separate
isolate, allowing CPU-intensive work to run independently
of the calling isolate.

The runtime may execute isolates in parallel on
different CPU cores.


========================================================
             FLUTTER REAL-WORLD EXAMPLES
========================================================

CONCURRENCY:
- Calling multiple APIs.
- Waiting for network responses.
- Loading user and product data concurrently.
- Performing asynchronous file operations.

PARALLELISM:
- Processing large datasets in an isolate.
- Performing CPU-intensive calculations.
- Parsing large JSON responses in a separate isolate.
- Performing image processing in an isolate.


========================================================
               IMPORTANT DIFFERENCE
========================================================

async / await:
Helps manage asynchronous operations.
Does not automatically provide CPU parallelism.

Future:
Represents an asynchronous result.
Does not automatically create another thread.

Isolate:
Provides an independent execution environment
and can enable parallel computation.


========================================================
              INTERVIEW-READY ANSWER
========================================================

Concurrency means multiple tasks make progress during
overlapping periods, whereas parallelism means multiple
tasks execute simultaneously.

In Dart, Futures and async/await support asynchronous
concurrency, while isolates can enable parallel execution
for CPU-intensive tasks.


========================================================
                  MEMORY TRICK
========================================================

CONCURRENCY  = Managing multiple tasks.
PARALLELISM  = Executing multiple tasks simultaneously.

========================================================
*/
