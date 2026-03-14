/*

Encapsulation:
Encapsulation is the process of wrapping data and methods into a single class and restricting direct access to the data.

It hides the internal state of an object and only exposes a controlled interface (getters and setters) 
to access or modify that state.
Encapsulation allows for data hiding.
Example: Think of a TV remote. 
You can't directly modify the internal components of the remote; you interact with it through buttons (methods), 
which in turn control the TV (internal data).
*/
class Counter {
  // Private field (data hiding)
  int _count = 0;

  // Getter to access the count
  int get count => _count;

  // Method to increment the counter
  void increment() {
    _count++;
  }

  // Method to decrement the counter
  void decrement() {
    if (_count > 0) {
      _count--;
    }
  }
}

void main() {
  // Create an instance of the Counter class
  var counter = Counter();

  // Increment the counter
  counter.increment();
  print("Current Count: ${counter.count}"); // Output: 1

  // Increment again
  counter.increment();
  print("Current Count: ${counter.count}"); // Output: 2

  // Decrement the counter
  counter.decrement();
  print("Current Count: ${counter.count}"); // Output: 1

  // Try to decrement below 0 (won't happen due to encapsulation)
  counter.decrement();
  print("Current Count: ${counter.count}"); // Output: 0
}
