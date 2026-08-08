/*
==========================================================
SPEAKING ANSWER (easy)
==========================================================
"Observable holds data and notifies listeners when data changes.
When value updates, all registered observers get update.
In Flutter, this idea is like ChangeNotifier notifying UI."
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
