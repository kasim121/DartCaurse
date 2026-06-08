/*
============================================================
📌 FILE: future_complete_master.dart
📂 FOLDER: 02_future
============================================================

🧠 GOAL
-------
This SINGLE file explains EVERYTHING about Dart Futures:

• What a Future is
• How Futures are created
• How Futures are consumed
• async / await flow
• Error handling
• Sequential vs concurrent execution
• Future utilities (delayed, wait, any, forEach)
• Completer usage
• When NOT to use Future
• Common Future mistakes

============================================================
INTERVIEW DEFINITIONS (MEMORIZE)
============================================================

FUTURE — INTERVIEW DEFINITION
-----------------------------
"A Future represents a single value that will be available
at some point in the future or may fail with an error."

KEY POINT:
• Future = ONE async result
• Stream = MANY async results

ASYNC vs FUTURE — INTERVIEW LINE
--------------------------------
"Future provides asynchronous behavior. The async keyword
only allows using await and does not create async work."

============================================================
HOW FUTURE WORKS (MENTAL MODEL)
============================================================

1️⃣ Future is CREATED
2️⃣ Future is SCHEDULED (event or microtask)
3️⃣ Event loop executes Future callback
4️⃣ Future COMPLETES with:
   • value OR
   • error
5️⃣ Consumers are notified

============================================================
*/

import 'dart:async';

Future<void> main() async {
  print('==============================');
  print('FUTURE – COMPLETE MASTER');
  print('==============================\n');

  // ========================================================
  // 1️⃣ FUTURE BASICS
  // ========================================================
  print('\n--- FUTURE BASICS ---');

  Future<int> futureValue = Future(() {
    return 42;
  });

  futureValue.then((value) {
    print('Future completed with value: $value');
  });

  // ========================================================
  // 2️⃣ CREATING FUTURES
  // ========================================================
  print('\n--- CREATING FUTURES ---');

  Future.value('Immediate value')
      .then((v) => print('Future.value → $v'));

  Future.error('Something went wrong')
      .catchError((e) => print('Future.error → $e'));

  // ========================================================
  // 3️⃣ CONSUMING FUTURES (then vs await)
  // ========================================================
  print('\n--- CONSUMING FUTURES ---');

  // then()
  Future.delayed(Duration(milliseconds: 300))
      .then((_) => print('Consumed using then()'));

  // await
  await Future.delayed(Duration(milliseconds: 300));
  print('Consumed using await');

  // ========================================================
  // 4️⃣ ASYNC / AWAIT FLOW
  // ========================================================
  print('\n--- ASYNC / AWAIT FLOW ---');

  print('Before await');
  await Future.delayed(Duration(milliseconds: 300));
  print('After await');

  /*
    IMPORTANT:
    • await PAUSES the function
    • It does NOT block the thread
    • Call stack is freed
  */

  // ========================================================
  // 5️⃣ ERROR HANDLING
  // ========================================================
  print('\n--- ERROR HANDLING ---');

  try {
    await Future(() {
      throw Exception('Failure');
    });
  } catch (e) {
    print('Caught error using try/catch → $e');
  }

  // ========================================================
  // 6️⃣ EXECUTION PATTERNS
  // ========================================================

  // SEQUENTIAL
  print('\n--- SEQUENTIAL EXECUTION ---');
  await Future.delayed(Duration(milliseconds: 200));
  await Future.delayed(Duration(milliseconds: 200));
  print('Sequential done');

  // CONCURRENT
  print('\n--- CONCURRENT EXECUTION ---');
  await Future.wait([
    Future.delayed(Duration(milliseconds: 200)),
    Future.delayed(Duration(milliseconds: 200)),
  ]);
  print('Concurrent done');

  /*
    INTERVIEW:
    Sequential → one after another
    Concurrent → started together, awaited together
  */

  // ========================================================
  // 7️⃣ FUTURE UTILITIES
  // ========================================================
  print('\n--- FUTURE UTILITIES ---');

  await Future.delayed(Duration(milliseconds: 200));
  print('Future.delayed done');

  final first = await Future.any([
    Future.delayed(Duration(milliseconds: 300), () => 'A'),
    Future.delayed(Duration(milliseconds: 100), () => 'B'),
  ]);
  print('Future.any → $first');

  await Future.forEach([1, 2, 3], (i) async {
    print('Future.forEach → $i');
  });

  // ========================================================
  // 8️⃣ COMPLETER
  // ========================================================
  print('\n--- COMPLETER ---');

  final completer = Completer<String>();

  Timer(Duration(milliseconds: 300), () {
    completer.complete('Completed via Completer');
  });

  print(await completer.future);

  /*
    USE COMPLETER WHEN:
    • Converting callback APIs
    • Manual control over completion

    DO NOT use Completer when Future APIs already exist
  */

  // ========================================================
  // 9️⃣ WHEN FUTURE IS WRONG CHOICE
  // ========================================================
  print('\n--- WHEN FUTURE IS WRONG ---');

  print('• Repeated events → use Stream');
  print('• CPU-heavy work → use Isolate');
  print('• Infinite values → use Stream');

  // ========================================================
  // 🔟 COMMON FUTURE MISTAKES
  // ========================================================
  print('\n--- COMMON MISTAKES ---');

  print('❌ Forgetting await');
  print('❌ Expecting parallelism');
  print('❌ Blocking sync code inside async');
  print('❌ Using Completer unnecessarily');

  print('\n==============================');
  print('END OF FUTURE MASTER');
  print('==============================');
}

/*
------------------------------------------------------------
INTERVIEW ONE-LINERS (FINAL)
------------------------------------------------------------

• Future represents a single async result
• async keyword is syntax sugar for await
• await pauses function, not thread
• Future does NOT create threads
• Future != parallelism
• Use Isolate for CPU work
• Use Stream for multiple values

------------------------------------------------------------
FINAL GOLDEN RULE
------------------------------------------------------------

Future → one value later  
Stream → many values over time  
Isolate → real parallelism  

============================================================
*/
