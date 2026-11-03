
/*
========================================================
                 EVENT LOOP IN DART
========================================================

DEFINITION:

The Event Loop is the mechanism in Dart that executes
synchronous code first, processes pending microtasks,
and then processes events from the Event Queue.

Microtasks are processed before the next event.
This cycle continues as new tasks become ready.

========================================================
ORDER OF EXECUTION
========================================================

1. Synchronous Code
2. Microtask Queue
3. Event Queue

IMPORTANT:
Microtasks are processed before the next event
from the Event Queue.

========================================================
HOW TO IDENTIFY MICROTASKS AND EVENT TASKS
========================================================

MICROTASK QUEUE:
- scheduleMicrotask(() {})
- Future.microtask(() {})
- Future callbacks such as .then() and .catchError()
  when their corresponding Future completes

EVENT QUEUE:
- Future(() {})
- Future.delayed()
- Timer()
- Timer.run()

OTHER IMPORTANT APIs:
- Future.value()  -> Creates a Future completed with a value.
- Future.sync()   -> Executes its computation synchronously.
- async / await   -> Suspends and resumes asynchronous functions.
- Stream.listen() -> Handles stream events; scheduling depends
                     on the stream implementation.

NOTE:
Not every Future belongs to the same queue.
Scheduling depends on the API and how the Future completes.

========================================================
                    CODE EXAMPLE
========================================================
*/

import 'dart:async';

void main() {
  print('1. Main Start');

  /*
  EVENT MECHANISM
  Future() schedules its computation using Timer.run().
  */
  Future(() {
    print('4. Future Event Queue');
  });

  /*
  MICROTASK QUEUE
  */
  Future.microtask(() {
    print('3. Future Microtask');
  });

  /*
  TIMER / EVENT QUEUE
  Duration.zero does not mean synchronous execution.
  */
  Future.delayed(Duration.zero, () {
    print('5. Future.delayed Event Queue');
  });

  /*
  MICROTASK QUEUE
  */
  scheduleMicrotask(() {
    print('2. scheduleMicrotask');
  });

  print('Main End');
}

/*
========================================================
                       OUTPUT
========================================================

1. Main Start
Main End
2. scheduleMicrotask
3. Future Microtask
4. Future Event Queue
5. Future.delayed Event Queue

========================================================
                 STEP-BY-STEP FLOW
========================================================

STEP 1: SYNCHRONOUS CODE

Executed immediately:
- print('1. Main Start')
- print('Main End')

Output:
1. Main Start
Main End

--------------------------------------------------------

STEP 2: MICROTASK QUEUE

Both microtasks are processed before the next event.

Executed in scheduling order:
- scheduleMicrotask()
- Future.microtask()

Output:
2. scheduleMicrotask
3. Future Microtask

--------------------------------------------------------

STEP 3: EVENT QUEUE

The scheduled event callbacks execute.

Executed in this example:
- Future()
- Future.delayed(Duration.zero)

Output:
4. Future Event Queue
5. Future.delayed Event Queue

========================================================
                  EXECUTION FLOW
========================================================

        Synchronous Code
                |
                v
        Microtask Queue
                |
                v
          Event Queue
                |
                v
       Next Event Loop Cycle

IMPORTANT:
After processing microtasks, Dart processes an event.
New microtasks can be scheduled during event processing
and will be processed before the next event.

========================================================
              IMPORTANT RULES
========================================================

1. Synchronous code executes first.
2. Pending microtasks are processed before the next event.
3. scheduleMicrotask() schedules a microtask.
4. Future.microtask() schedules a microtask.
5. Future() schedules work using the event mechanism.
6. Future.delayed() schedules work using a timer.
7. Timer() schedules a callback after a duration.
8. Future.sync() executes its computation synchronously.
9. Future.value() creates a Future completed with a value.
10. async / await does not automatically mean Event Queue.
11. Continuously scheduling microtasks can delay event tasks.

========================================================
             INTERVIEW-READY DEFINITION
========================================================

The Event Loop in Dart is the mechanism that executes
synchronous code first, processes pending microtasks,
and then processes events from the Event Queue.
Microtasks are processed before the next event.

========================================================
                  MEMORY TRICK
========================================================

SYNC CODE   -> Executes immediately
MICROTASK   -> Before the next event
EVENT TASK  -> Processed as an event-loop event

========================================================
*/
