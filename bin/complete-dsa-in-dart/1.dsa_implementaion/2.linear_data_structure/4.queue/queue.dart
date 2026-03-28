// QUEUE IMPLEMENTATION IN DART (WITH DEFINITIONS + OUTPUT)

// Definition:
// A Queue is a linear data structure that follows FIFO (First In, First Out).
// The first element added is the first one to be removed.

// NOTE:
// This implementation uses front pointer to achieve O(1) operations.

class Queue {
  final List<int?> _data = [];
  int _front = 0;

  // ===============================
  // 1. ENQUEUE (CREATE)
  // Definition:
  // Adds element at the end (rear).
  // ===============================
  void enqueue(int value) {
    _data.add(value);
  }

  // ===============================
  // 2. DEQUEUE (DELETE)
  // Definition:
  // Removes element from the front.
  // ===============================
  int dequeue() {
    if (isEmpty()) {
      throw Exception("Queue is empty");
    }

    int value = _data[_front]!;
    _data[_front] = null; // optional cleanup
    _front++;

    return value;
  }

  // ===============================
  // 3. PEEK (READ)
  // Definition:
  // Returns front element without removing it.
  // ===============================
  int peek() {
    if (isEmpty()) {
      throw Exception("Queue is empty");
    }
    return _data[_front]!;
  }

  // ===============================
  // 4. SIZE
  // Definition:
  // Number of active elements in queue.
  // ===============================
  int size() {
    return _data.length - _front;
  }

  // ===============================
  // 5. EMPTY CHECK
  // Definition:
  // Check if queue is empty.
  // ===============================
  bool isEmpty() {
    return size() == 0;
  }

  // ===============================
  // PRINT QUEUE
  // ===============================
  void printQueue() {
    print(_data.sublist(_front));
  }
}

// ===============================
// MAIN FUNCTION (TEST)
// ===============================
void main() {
  Queue queue = Queue();

  // ===============================
  // ENQUEUE
  // ===============================
  queue.enqueue(10);
  queue.enqueue(20);
  queue.enqueue(30);

  queue.printQueue();
  // [10, 20, 30]

  // ===============================
  // PEEK
  // ===============================
  print("Front element: ${queue.peek()}");
  // 10

  // ===============================
  // DEQUEUE
  // ===============================
  print("Removed: ${queue.dequeue()}");
  // 10

  queue.printQueue();
  // [20, 30]

  // ===============================
  // SIZE
  // ===============================
  print("Size: ${queue.size()}");
  // 2

  // ===============================
  // EMPTY CHECK
  // ===============================
  print("Is Empty: ${queue.isEmpty()}");
  // false
}