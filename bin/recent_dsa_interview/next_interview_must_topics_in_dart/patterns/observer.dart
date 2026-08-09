/*
==========================================================
SPEAKING ANSWER (in-depth for interview)
==========================================================
"Observer is the listener side of observer pattern.

Observable holds data.
Observer subscribes and reacts when data changes.
Example: when counter changes, display observer updates UI text.

Why needed: loose communication.
Publisher does not hard-code every UI piece.
Interested observers register and receive updates.

In Flutter, widgets listening to ChangeNotifier or Stream are observers in practical sense.
I also mention dispose/cancel to avoid leaks.

Deep answer = definition + flow + Flutter mapping + cleanup responsibility."
==========================================================
*/

/*
An Observer is an object that listens to changes in the Observable. 
It subscribes to the Observable and gets notified when the Observable's state changes. 
The Observer performs some action when notified (e.g., updating the UI).
*/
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
/*

Observable (News Channel): It holds the information (the news) and notifies the subscribers (observers) when the information changes.
Observer (Subscriber): It listens for updates and reacts when new information arrives.


Model (Observable): Holds the state and notifies listeners when the state changes.
Widget (Observer): Listens to changes in the model and rebuilds when it changes.





What You Should Focus On:
Explain the Concept:

Describe the Observer pattern briefly: 
“It’s a design pattern where an object (the subject) notifies other objects (observers) of state changes, without needing to know who or what those observers are.”

Explain Provider in Flutter:
“In Flutter, Provider is a state management solution that uses ChangeNotifier to notify listeners (UI components) of changes. 
It’s an implementation of the Observer pattern where widgets (observers) automatically rebuild when the state changes in a model.”

Real-World Example:
Provide a real-world analogy or example like the counter app, where the UI (observer) 
updates whenever the counter (subject) changes.










*/