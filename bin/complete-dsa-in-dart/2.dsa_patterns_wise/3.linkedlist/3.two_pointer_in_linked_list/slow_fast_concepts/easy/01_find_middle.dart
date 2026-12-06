// ===============================================================
// 🔹 Find Middle of Linked List (Slow + Fast) — Easy
// ===============================================================
//
// slow = 1 step, fast = 2 steps.
// When fast reaches the end, slow is at the middle.
//
// Input  : 1 → 2 → 3 → 4 → 5
// Output : 3
//
// Input  : 1 → 2 → 3 → 4 → 5 → 6
// Output : 4
// ===============================================================

class Node {
  int data;
  Node? next;
  Node(this.data);
}

void main() {
  Node? head = listFrom([1, 2, 3, 4, 5]);
  Node? mid = middleNode(head);

  print("Input  : ${toList(head)}");
  print("Output : ${mid?.data}");
}

Node? middleNode(Node? head) {
  Node? slow = head;
  Node? fast = head;

  while (fast != null && fast.next != null) {
    slow = slow!.next;
    fast = fast.next!.next;
  }

  return slow;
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
