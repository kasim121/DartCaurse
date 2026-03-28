// STACK IMPLEMENTATION IN DART (WITH DEFINITIONS + OUTPUT)

// Definition:
// A Stack is a linear data structure that follows LIFO (Last In, First Out).
// The last element added is the first one to be removed.

class Stack {
  final List<int> _data = [];

  // ===============================
  // 1. PUSH (CREATE)
  // Definition:
  // Adds an element to the top of the stack.
  // ===============================
  void push(int value) {
    _data.add(value);
  }

  // ===============================
  // 2. POP (DELETE)
  // Definition:
  // Removes and returns the top element.
  // ===============================
  int pop() {
    if (_data.isEmpty) {
      throw Exception("Stack is empty");
    }
    return _data.removeLast();
  }

  // ===============================
  // 3. PEEK (READ)
  // Definition:
  // Returns the top element without removing it.
  // ===============================
  int peek() {
    if (_data.isEmpty) {
      throw Exception("Stack is empty");
    }
    return _data.last;
  }

  // ===============================
  // 4. SIZE
  // Definition:
  // Returns number of elements in stack.
  // ===============================
  int size() {
    return _data.length;
  }

  // ===============================
  // 5. EMPTY CHECK
  // Definition:
  // Checks whether stack is empty or not.
  // ===============================
  bool isEmpty() {
    return _data.isEmpty;
  }

  // ===============================
  // PRINT STACK
  // ===============================
  void printStack() {
    print(_data);
  }
}

// ===============================
// MAIN FUNCTION (TEST)
// ===============================
void main() {
  Stack stack = Stack();

  // ===============================
  // PUSH
  // ===============================
  stack.push(10);
  stack.push(20);
  stack.push(30);

  stack.printStack();
  // [10, 20, 30]

  // ===============================
  // PEEK
  // ===============================
  print("Top element: ${stack.peek()}");
  // 30

  // ===============================
  // POP
  // ===============================
  print("Removed element: ${stack.pop()}");
  // 30

  stack.printStack();
  // [10, 20]

  // ===============================
  // SIZE
  // ===============================
  print("Size: ${stack.size()}");
  // 2

  // ===============================
  // EMPTY CHECK
  // ===============================
  print("Is Empty: ${stack.isEmpty()}");
  // false
}