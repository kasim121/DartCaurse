// ===============================================================
// 🔹 Palindrome Linked List (Slow + Fast + Reverse) — Medium
// ===============================================================
//
// Find middle, reverse second half, compare both halves.
//
// Input  : 1 → 2 → 2 → 1
// Output : true
//
// Input  : 1 → 2
// Output : false
// ===============================================================

class Node {
  int data;
  Node? next;
  Node(this.data);
}

void main() {
  Node? head = listFrom([1, 2, 2, 1]);

  print("Input  : ${toList(head)}");
  print("Output : ${isPalindrome(head)}");
}

bool isPalindrome(Node? head) {
  if (head == null || head.next == null) {
    return true;
  }

  Node? slow = head;
  Node? fast = head;

  while (fast != null && fast.next != null && fast.next!.next != null) {
    slow = slow!.next;
    fast = fast.next!.next;
  }

  Node? second = reverseList(slow!.next);
  Node? first = head;

  while (second != null) {
    if (first!.data != second.data) {
      return false;
    }
    first = first.next;
    second = second.next;
  }

  return true;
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
