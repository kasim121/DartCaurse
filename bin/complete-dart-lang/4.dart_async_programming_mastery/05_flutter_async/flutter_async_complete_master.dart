/*
============================================================
📌 FILE: flutter_async_complete_master.dart
📂 FOLDER: 05_flutter_async
============================================================

🧠 GOAL
-------
This SINGLE file explains ALL Flutter-specific async concepts:

• FutureBuilder
• StreamBuilder
• Async work in initState
• mounted & BuildContext safety
• Navigation after await
• Animations & event loop
• Common Flutter async bugs

This file is:
✔ Flutter-focused
✔ Interview-ready
✔ Bug-prevention oriented
✔ Concept-first

============================================================
INTERVIEW DEFINITIONS (MEMORIZE)
============================================================

FUTUREBUILDER — INTERVIEW DEFINITION
-----------------------------------
"A widget that rebuilds itself based on the state of a Future."

STREAMBUILDER — INTERVIEW DEFINITION
------------------------------------
"A widget that rebuilds itself whenever a new event is emitted
by a Stream."

MOUNTED — INTERVIEW DEFINITION
------------------------------
"A property that indicates whether a State object is still
attached to the widget tree."

============================================================
FLUTTER ASYNC FOUNDATION (VERY IMPORTANT)
============================================================

• Flutter UI runs on the MAIN isolate
• Blocking the isolate freezes the UI
• async/await does NOT create background threads
• Every await is a potential lifecycle risk

============================================================
*/

import 'dart:async';
import 'package:flutter/material.dart';

class FlutterAsyncMasterDemo extends StatefulWidget {
  const FlutterAsyncMasterDemo({super.key});

  @override
  State<FlutterAsyncMasterDemo> createState() =>
      _FlutterAsyncMasterDemoState();
}

class _FlutterAsyncMasterDemoState extends State<FlutterAsyncMasterDemo>
    with SingleTickerProviderStateMixin {
  late Future<String> _futureData;
  late Stream<int> _counterStream;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();

    // ======================================================
    // 1️⃣ ASYNC IN initState (CORRECT WAY)
    // ======================================================
    _futureData = fetchData();

    _counterStream = Stream.periodic(
      const Duration(seconds: 1),
      (count) => count,
    );

    // ======================================================
    // 2️⃣ ANIMATION & EVENT LOOP
    // ======================================================
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  /*
  ----------------------------------------------------------
  NEVER DO THIS IN initState
  ----------------------------------------------------------

  ❌ await fetchData();
  ❌ async initState()
  ❌ setState after await without mounted check
  */

  // ========================================================
  // SIMULATED API CALL
  // ========================================================
  Future<String> fetchData() async {
    await Future.delayed(const Duration(seconds: 2));
    return 'Data loaded';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Flutter Async Master')),
      body: Column(
        children: [

          // ==================================================
          // 3️⃣ FUTUREBUILDER
          // ==================================================
          FutureBuilder<String>(
            future: _futureData,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const CircularProgressIndicator();
              }
              if (snapshot.hasError) {
                return const Text('Error occurred');
              }
              return Text(snapshot.data ?? '');
            },
          ),

          const SizedBox(height: 20),

          // ==================================================
          // 4️⃣ STREAMBUILDER
          // ==================================================
          StreamBuilder<int>(
            stream: _counterStream,
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return const Text('Waiting...');
              }
              return Text('Count: ${snapshot.data}');
            },
          ),

          const SizedBox(height: 20),

          // ==================================================
          // 5️⃣ NAVIGATION AFTER AWAIT (SAFE)
          // ==================================================
          ElevatedButton(
            onPressed: () async {
              await Future.delayed(const Duration(seconds: 1));

              // ❗ ALWAYS CHECK mounted
              if (!mounted) return;

              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const DummyScreen(),
                ),
              );
            },
            child: const Text('Navigate safely'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    // ======================================================
    // 6️⃣ CLEANUP (VERY IMPORTANT)
    // ======================================================
    _animationController.dispose();
    super.dispose();
  }
}

/*
------------------------------------------------------------
DUMMY SCREEN
------------------------------------------------------------
*/

class DummyScreen extends StatelessWidget {
  const DummyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text('New Screen')),
    );
  }
}

/*
============================================================
COMMON FLUTTER ASYNC BUGS (INTERVIEW GOLD)
============================================================

❌ async initState()
❌ setState() after await without mounted check
❌ Using context after await without mounted
❌ Blocking loops on UI thread
❌ Creating Futures inside build()
❌ Forgetting to dispose controllers

============================================================
WHEN TO USE WHAT (FLUTTER)
============================================================

FutureBuilder:
• One-time API call
• Load-once data

StreamBuilder:
• Live updates
• Notifications
• Socket data
• Firebase streams

Isolate:
• Heavy JSON parsing
• Image processing
• Encryption

============================================================
INTERVIEW ONE-LINERS
============================================================

• Flutter UI runs on main isolate
• async/await does not move work off UI thread
• mounted prevents setState crashes
• FutureBuilder handles one async result
• StreamBuilder handles continuous data

============================================================
FINAL GOLDEN RULE (LOCK THIS)
============================================================

If UI freezes → isolate needed  
If crash after await → mounted missing  
If rebuild loop → Future in build  

============================================================
*/
