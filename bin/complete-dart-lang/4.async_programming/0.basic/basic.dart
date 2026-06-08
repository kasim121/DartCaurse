/*
=========================================================
DART ASYNCHRONOUS PROGRAMMING
COMPLETE INTERVIEW GUIDE
=========================================================

1. Synchronous Programming
   - Executes code line by line, blocking the next operation until the current one finishes.

2. Asynchronous Programming
   - Allows long-running tasks to run without blocking the main thread.

=========================================================
FUTURE
=========================================================

3. Future
   - Represents a value or error that will be available in the future.

4. Future States
   - Describes the lifecycle of a Future: pending, completed with value, or completed with error.

5. Future.value()
   - Creates a Future that completes immediately with a value.

6. Future.error()
   - Creates a Future that completes immediately with an error.

7. Future.delayed()
   - Completes a Future after a specified delay.

8. Future.sync()
   - Executes a function synchronously and wraps the result in a Future.

9. Future.microtask()
   - Schedules a Future in the microtask queue.

=========================================================
ASYNC / AWAIT
=========================================================

10. async
   - Marks a function as asynchronous and allows the use of await.

11. await
   - Pauses execution until the awaited Future completes.

=========================================================
FUTURE METHODS
=========================================================

12. then()
   - Executes a callback when a Future completes successfully.

13. catchError()
   - Handles errors emitted by a Future.

14. whenComplete()
   - Executes code after a Future completes, regardless of success or failure.

15. timeout()
   - Throws an error if a Future does not complete within the specified duration.

16. asStream()
   - Converts a Future into a Stream.

=========================================================
MULTIPLE FUTURES
=========================================================

17. Future.wait()
   - Waits for all Futures to complete and returns their results.

18. Future.any()
   - Returns the result of the first Future that completes.

19. Future.forEach()
   - Processes collection items asynchronously one by one.

20. Future.doWhile()
   - Repeats an asynchronous operation while a condition remains true.

=========================================================
ERROR HANDLING
=========================================================

21. try
   - Defines a block that may throw an exception.

22. catch
   - Handles exceptions thrown in a try block.

23. finally
   - Executes code regardless of whether an exception occurs.

24. throw
   - Raises an exception manually.

25. rethrow
   - Re-throws the current exception while preserving its stack trace.

=========================================================
STREAMS
=========================================================

26. Stream
   - Represents a sequence of asynchronous events.

27. Stream Types
   - Defines how stream events are consumed.

28. Stream Creation
   - Different ways to create streams.

29. Stream Methods
   - Functions used to listen, pause, resume, or cancel streams.

30. Stream Transformations
   - Operations used to modify stream data.

=========================================================
STREAM CONTROLLER
=========================================================

31. StreamController
   - Manages stream events and allows adding data manually.

32. Sink
   - Entry point used to add data, errors, or close a stream.

33. StreamSubscription
   - Represents an active listener attached to a stream.

=========================================================
GENERATORS
=========================================================

34. async*
   - Creates a Stream using generator syntax.

35. sync*
   - Creates an Iterable using generator syntax.

36. yield
   - Emits a single value from a generator.

37. yield*
   - Emits all values from another Iterable or Stream.

=========================================================
COMPLETER
=========================================================

38. Completer
   - Provides manual control over completing a Future.

39. complete()
   - Completes a Completer successfully with a value.

40. completeError()
   - Completes a Completer with an error.

=========================================================
EVENT LOOP
=========================================================

41. Event Loop
   - Continuously processes microtasks and event queue tasks.

=========================================================
QUEUES
=========================================================

42. Event Queue
   - Stores external asynchronous events such as timers and I/O operations.

43. Microtask Queue
   - Stores high-priority tasks executed before the event queue.

=========================================================
TASK SCHEDULING
=========================================================

44. Future()
   - Schedules a task in the event queue.

45. Future.microtask()
   - Schedules a task in the microtask queue.

46. scheduleMicrotask()
   - Directly schedules a task in the microtask queue.

=========================================================
ISOLATES
=========================================================

47. Isolate
   - Independent execution unit with its own memory and event loop.

48. ReceivePort
   - Receives messages from another isolate.

49. SendPort
   - Sends messages to another isolate.

50. Isolate.spawn()
   - Creates and starts a new isolate.

51. compute() (Flutter)
   - Runs expensive computations in a background isolate.

=========================================================
ADVANCED
=========================================================

52. Zone
   - Provides a custom execution context for asynchronous operations.

53. runZoned()
   - Runs code inside a custom zone.

54. runZonedGuarded()
   - Runs code in a zone with centralized error handling.

=========================================================
NULL SAFETY
=========================================================

55. Future<T?>
   - Future that may complete with a nullable value.

56. Stream<T?>
   - Stream that may emit nullable values.

=========================================================
INTERVIEW COMPARISONS
=========================================================

57. Future vs Stream
   - Future emits one result, Stream emits multiple results.

58. async vs await
   - async declares an asynchronous function, await waits for a Future.

59. then() vs await
   - then() uses callbacks, await provides synchronous-looking code.

60. Event Queue vs Microtask Queue
   - Microtask Queue has higher priority than Event Queue.

61. Future() vs Future.microtask()
   - Future() uses Event Queue, Future.microtask() uses Microtask Queue.

62. async* vs sync*
   - async* returns Stream, sync* returns Iterable.

63. yield vs yield*
   - yield emits one value, yield* emits all values from another source.

64. Stream vs StreamController
   - Stream provides data, StreamController manages data flow.

65. Single Subscription vs Broadcast
   - Single Subscription allows one listener, Broadcast allows multiple listeners.

66. Concurrency vs Parallelism
   - Concurrency handles multiple tasks, Parallelism executes multiple tasks simultaneously.

67. Isolate vs Thread
   - Isolates do not share memory, traditional threads usually share memory.
*/