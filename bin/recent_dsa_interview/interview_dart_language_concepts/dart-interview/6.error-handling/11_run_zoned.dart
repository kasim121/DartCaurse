/*
 * INTERVIEW: runZoned
 *
 * Q: What does runZoned do?
 * A: Runs a function body in a new Zone with optional ZoneSpecification (overrides) and zoneValues (Map).
 *
 * Q: ZoneSpecification common overrides?
 * A: print, createTimer, scheduleMicrotask, handleUncaughtError, fork (advanced).
 *
 * Q: zoneValues?
 * A: Key-value bag accessible via Zone.current[key]. Useful for passing implicit context (requestId).
 *
 * Q: Does the zone persist after runZoned returns?
 * A: Only while callbacks scheduled inside it run. After body completes, Zone.current reverts (unless async pending).
 */

import 'dart:async';

void main() async {
  const requestIdKey = #requestId;

  await runZoned(() async {
    _log('Starting request');
    await Future.delayed(Duration(milliseconds: 50));
    _log('Request finished');
  },
      zoneValues: {requestIdKey: 'req-42'},
      zoneSpecification: ZoneSpecification(
    print: (self, parent, zone, line) {
      final id = zone[requestIdKey] ?? 'no-id';
      parent.print(zone, '[$id] $line');
    },
  ));

  print('Back in root zone');
}

void _log(String message) {
  print(message); // Routed through Zone.print override
}
