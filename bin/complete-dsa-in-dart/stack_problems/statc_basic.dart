/*
A stack is a linear data structure that follows the Last In, First Out (LIFO) principle, 
meaning the last element added to the stack is the first one to be removed.

Think of it like a stack of plates in a kitchen:

You place (push) a plate on top of the stack.
You remove (pop) the top plate first.



Key Operations of a Stack:
Push: Add an element to the top of the stack.
Pop: Remove the top element from the stack.
Peek/Top: Retrieve the top element without removing it.
IsEmpty: Check if the stack is empty.

Characteristics:
Follows the LIFO principle.
Access is restricted to the top of the stack.
Commonly used in scenarios like:
Undo/Redo functionality.
Parsing expressions.
Backtracking (e.g., solving mazes).
Function call stack in programming languages.

*/
void main() {
  // Create a stack using a List
  List<int> stack = [];

  // Push elements onto the stack
  stack.add(10);
  stack.add(20);
  stack.add(30);

  print('Stack after pushes: $stack'); // [10, 20, 30]

  // Peek at the top element
  int topElement = stack.isNotEmpty ? stack.last : -1;
  print('Top element (peek): $topElement'); // 30

  // Pop an element from the stack
  int poppedElement = stack.isNotEmpty ? stack.removeLast() : -1;
  print('Popped element: $poppedElement'); // 30
  print('Stack after pop: $stack'); // [10, 20]

  // Check if the stack is empty
  print('Is stack empty? ${stack.isEmpty}'); // false

  // Pop remaining elements
  stack.removeLast();
  stack.removeLast();

  // Check the empty stack
  print('Stack after removing all elements: $stack'); // []
  print('Is stack empty? ${stack.isEmpty}'); // true
}
