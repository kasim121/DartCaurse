// ===============================================================
// 🔹 Merge Two Sorted Lists (Two List Pointers) — Easy
// ===============================================================
//
// Input  : 1 → 3 → 5  and  2 → 4 → 6
// Output : 1 → 2 → 3 → 4 → 5 → 6
//
// Input  : 1 → 2  and  3
// Output : 1 → 2 → 3
// ===============================================================

class Node {
  int data;
  Node? next;
  Node(this.data);
}

void main() {
  Node? list1 = listFrom([1, 3, 5]);
  Node? list2 = listFrom([2, 4, 6]);

  print("Input  : ${toList(list1)}  and  ${toList(list2)}");
  print("Output : ${toList(mergeTwoLists(list1, list2))}");
}

Node? mergeTwoLists(Node? list1, Node? list2) {
  Node dummy = Node(0);
  Node tail = dummy;

  while (list1 != null && list2 != null) {
    if (list1.data < list2.data) {
      tail.next = list1;
      list1 = list1.next;
    } else {
      tail.next = list2;
      list2 = list2.next;
    }
    tail = tail.next!;
  }

  tail.next = list1 ?? list2;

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
