/*
Use SplayTreeMap for key-value pairs stored in sorted order.
*/
import 'dart:collection';

void main() {
  var splayMap = SplayTreeMap<String, int>();
  splayMap['banana'] = 2;
  splayMap['apple'] = 5;
  splayMap['cherry'] = 7;

  print("Sorted Map: $splayMap"); // Output: {apple: 5, banana: 2, cherry: 7}

  splayMap.remove('banana');
  print("After Removing 'banana': $splayMap"); // Output: {apple: 5, cherry: 7}
}
