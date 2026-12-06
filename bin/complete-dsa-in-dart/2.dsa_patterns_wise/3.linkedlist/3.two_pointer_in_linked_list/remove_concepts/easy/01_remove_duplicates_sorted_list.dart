// ===============================================================
// 🔹 Remove Duplicates from Sorted List (Prev + Current) — Easy
// ===============================================================
//
// Input  : 1 → 1 → 2
// Output : 1 → 2
//
// Input  : 1 → 1 → 2 → 3 → 3
// Output : 1 → 2 → 3
// ===============================================================

class Node {
  int data;
  Node? next;
  Node(this.data);
}

void main() {
  Node? head = listFrom([1, 1, 2, 3, 3]);

  print("Input  : ${toList(head)}");
  print("Output : ${toList(deleteDuplicates(head))}");
}

Node? deleteDuplicates(Node? head) {
  Node? current = head;

  while (current != null && current.next != null) {
    if (current.data == current.next!.data) {
      current.next = current.next!.next;
    } else {
      current = current.next;
    }
  }

  return head;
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
