/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Observable is the object that holds state and notifies listeners when state changes.

In observer pattern, Observable is source of truth.
When value updates, it informs all registered observers.

In Flutter, similar idea is ChangeNotifier, Stream, or ValueNotifier.
UI listens and rebuilds when data changes.

Without this pattern, I may manually refresh many places and miss updates.
With observable model, one update can notify all interested parts.

So I explain role of Observable, notification flow, and Flutter equivalent.
That makes answer practical."
==========================================================
*/

/*
An Observable is an object that holds data or state and notifies other objects (called Observers) 
about any changes to that data. 
When the state of the Observable changes, 
it notifies all registered Observers so they can react to the change.
*/
// Observable class
abstract class Observer {
  void update(int value);
}

class CounterDisplay implements Observer {
  @override
  void update(int value) {
    print("Counter Value Updated: $value");
  }
}

void main() {
  // Create an Observer (CounterDisplay)
  final display1 = CounterDisplay();

  // Simulate the update
  display1.update(1); // This will print the updated counter value
  display1.update(2); // This will print the updated counter value
}
