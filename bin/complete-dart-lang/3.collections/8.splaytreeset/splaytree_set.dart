/*
Use SplayTreeSet when you need a set of unique elements that are always sorted.
*/
import 'dart:collection';

void main() {
  var splaySet = SplayTreeSet<int>();
  splaySet.addAll([20, 10, 30, 5, 25]);

  print("Sorted Elements: $splaySet"); // Output: [5, 10, 20, 25, 30]

  splaySet.remove(20);
  print("After Removing 20: $splaySet"); // Output: [5, 10, 25, 30]
}
