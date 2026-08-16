// ===============================================================
// 🔹 Detect Cycle (Slow + Fast) — Easy
// ===============================================================
//
// If slow and fast meet, a cycle exists.
//
// Input  : 1 → 2 → 3 → 4 → 2 (cycle)
// Output : true
//
// Input  : 1 → 2 → 3
// Output : false
// ===============================================================

class Node {
  int data;
  Node? next;
  Node(this.data);
}

void main() {
  Node a = Node(1);
  Node b = Node(2);
  Node c = Node(3);
  Node d = Node(4);
  a.next = b;
  b.next = c;
  c.next = d;
  d.next = b;

  print("Input  : 1 → 2 → 3 → 4 → 2 (cycle)");
  print("Output : ${hasCycle(a)}");
}

bool hasCycle(Node? head) {
  Node? slow = head;
  Node? fast = head;

  while (fast != null && fast.next != null) {
    slow = slow!.next;
    fast = fast.next!.next;

    if (slow == fast) {
      return true;
    }
  }

  return false;
}
