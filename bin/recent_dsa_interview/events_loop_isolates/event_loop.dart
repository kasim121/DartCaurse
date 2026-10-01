/*
========================================================
EVENT LOOP IN DART
========================================================

DEFINITION:

Event Loop is the mechanism in Dart that continuously
checks the Microtask Queue and Event Queue
and executes tasks one by one on the main thread.

========================================================
ORDER OF EXECUTION
========================================================

1. Synchronous Code
2. Microtask Queue
3. Event Queue

IMPORTANT:
Microtask Queue has higher priority
than Event Queue.

========================================================
CODE EXAMPLE
========================================================
*/

import 'dart:async';

void main() {

  print('1. Main Start');

  /*
  EVENT QUEUE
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
  EVENT QUEUE
  */
  Future.delayed(Duration(seconds: 0), () {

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
STEP BY STEP FLOW
========================================================

STEP 1:
Synchronous code executes first

Executed:
- print('1. Main Start')
- print('Main End')

========================================================

STEP 2:
Microtask Queue executes

Executed:
- scheduleMicrotask()
- Future.microtask()

========================================================

STEP 3:
Event Queue executes

Executed:
- Future()
- Future.delayed()

========================================================
IMPORTANT UNDERSTANDING
========================================================

Main Thread
    ↓
Sync Code
    ↓
Microtask Queue
    ↓
Event Queue

========================================================
MOST IMPORTANT INTERVIEW LINE
========================================================

Dart executes synchronous code first,
then microtasks,
and finally event queue tasks.
*/


