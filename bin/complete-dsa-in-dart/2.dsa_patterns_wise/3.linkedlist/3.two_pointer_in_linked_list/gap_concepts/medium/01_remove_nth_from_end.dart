// ===============================================================
// 🔹 Remove Nth Node From End (Gap Two Pointer) — Medium
// ===============================================================
//
// Dummy node, move fast n+1 steps, then move slow and fast together.
// When fast reaches the end, slow is just before the node to delete.
//
// Input  : 1 → 2 → 3 → 4 → 5 , n = 2
// Output : 1 → 2 → 3 → 5
//
// Input  : 1 → 2 , n = 1
// Output : 1
// ===============================================================

class Node {
  int data;
  Node? next;
  Node(this.data);
}

void main() {
  Node? head = listFrom([1, 2, 3, 4, 5]);
  int n = 2;

  print("Input  : ${toList(head)} , n = $n");
  print("Output : ${toList(removeNthFromEnd(head, n))}");
}

Node? removeNthFromEnd(Node? head, int n) {
  Node dummy = Node(0);
  dummy.next = head;

  Node? fast = dummy;
  Node? slow = dummy;

  for (int i = 0; i <= n; i++) {
    fast = fast!.next;
  }

  while (fast != null) {
    fast = fast.next;
    slow = slow!.next;
  }

  slow!.next = slow.next!.next;

  return dummy.next;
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
