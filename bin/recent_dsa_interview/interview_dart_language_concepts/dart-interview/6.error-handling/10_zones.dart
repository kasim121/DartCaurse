/*
 * INTERVIEW: What are Zones?
 *
 * Q: What is a Zone in Dart?
 * A: A dynamic extent — a scope that intercepts async operations (timers, microtasks, print, errors).
 *
 * Q: Why use Zones?
 * A: Cross-cutting concerns: logging, error handling, overriding print, testing with fake time.
 *
 * Q: Zone vs try/catch?
 * A: try/catch handles synchronous throws in a block. Zones can catch uncaught async errors too.
 *
 * Q: Is there a default Zone?
 * A: Yes — Zone.current is the root zone. runZoned creates a child zone with inherited/overridden behavior.
 */

import 'dart:async';

void main() {
  print('Outside zone — Zone: ${Zone.current}');

  runZoned(() {
    print('Inside child zone');
    print('Zone.current hash: ${Zone.current.hashCode}');

    // Zone can override print
    Zone.current.print('This goes through Zone.print override');

    // Async work still runs in the same zone
    Future(() => print('Future inside zone'));
  }, zoneSpecification: ZoneSpecification(
    print: (self, parent, zone, line) {
      parent.print(zone, '[LOG] $line');
    },
  ));
}
