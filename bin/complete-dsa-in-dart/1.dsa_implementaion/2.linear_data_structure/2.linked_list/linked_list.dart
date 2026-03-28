// LINKED LIST IN DART (WITH DEFINITIONS + OUTPUT)

// Definition:
// A Linked List is a linear data structure where each element (node)
// contains data and a reference (pointer) to the next node.

class Node {
  int data;
  Node? next;

  Node(this.data);
}

class LinkedList {
  Node? head;

  // ===============================
  // 1. CREATE (Insert at end)
  // Definition:
  // Add new node at the end of the list.
  // ===============================
  void add(int value) {
    Node newNode = Node(value);

    if (head == null) {
      head = newNode;
      return;
    }

    Node temp = head!;
    while (temp.next != null) {
      temp = temp.next!;
    }

    temp.next = newNode;
  }

  // ===============================
  // 2. READ (Traverse)
  // Definition:
  // Visit each node one by one.
  // ===============================
  void printList() {
    Node? temp = head;

    while (temp != null) {
      print(temp.data); 
      // prints values line by line
      temp = temp.next;
    }
  }

  // ===============================
  // 3. UPDATE
  // Definition:
  // Modify value at given position.
  // ===============================
  void update(int index, int value) {
    Node? temp = head;
    int i = 0;

    while (temp != null && i < index) {
      temp = temp.next;
      i++;
    }

    if (temp != null) {
      temp.data = value;
    }
  }

  // ===============================
  // 4. DELETE
  // Definition:
  // Remove node at given index.
  // ===============================
  void delete(int index) {
    if (head == null) return;

    if (index == 0) {
      head = head!.next;
      return;
    }

    Node? temp = head;
    int i = 0;

    while (temp?.next != null && i < index - 1) {
      temp = temp!.next;
      i++;
    }

    if (temp?.next != null) {
      temp!.next = temp.next!.next;
    }
  }

  // ===============================
  // 5. SEARCH
  // Definition:
  // Find if value exists in list.
  // ===============================
  bool contains(int value) {
    Node? temp = head;

    while (temp != null) {
      if (temp.data == value) return true;
      temp = temp.next;
    }

    return false;
  }
}

// ===============================
// MAIN FUNCTION (TEST)
// ===============================
void main() {
  LinkedList list = LinkedList();

  // CREATE
  list.add(10);
  list.add(20);
  list.add(30);

  print("List:");
  list.printList();
  // 10
  // 20
  // 30

  // UPDATE
  list.update(1, 99);
  print("After Update:");
  list.printList();
  // 10
  // 99
  // 30

  // DELETE
  list.delete(0);
  print("After Delete:");
  list.printList();
  // 99
  // 30

  // SEARCH
  print("Contains 99: ${list.contains(99)}");
  // true
}