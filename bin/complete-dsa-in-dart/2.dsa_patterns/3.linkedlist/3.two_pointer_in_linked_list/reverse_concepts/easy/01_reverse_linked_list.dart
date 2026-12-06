// ===============================================================
// 🔹 Reverse Linked List (Prev + Current) — Easy
// ===============================================================
//
// Input  : 1 → 2 → 3 → 4 → 5
// Output : 5 → 4 → 3 → 2 → 1
//
// Input  : 1 → 2
// Output : 2 → 1
// ===============================================================

class Node {
  int data;
  Node? next;
  Node(this.data);
}

void main() {
  Node? head = listFrom([1, 2, 3, 4, 5]);

  print("Input  : ${toList(head)}");
  print("Output : ${toList(reverseList(head))}");
}

Node? reverseList(Node? head) {
  Node? prev;
  Node? current = head;

  while (current != null) {
    Node? next = current.next;
    current.next = prev;
    prev = current;
    current = next;
  }

  return prev;
}

Node? listFrom(List<int> values) {
  Node? head;
  Node? tail;
  for (int value in values) {
    Node node = Node(value);
    if (head == null) {
      head = node;
    } else {
      tail!.next = node;
    }
    tail = node;
  }
  return head;
}

List<int> toList(Node? head) {
  List<int> result = [];
  while (head != null) {
    result.add(head.data);
    head = head.next;
  }
  return result;
}
