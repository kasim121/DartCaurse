// FILE: list_concepts_detailed.dart

void main() {
  List<int> arr = [10, 20, 30, 40];

  createExample();
  readExample(arr);
  updateExample(arr);
  deleteExample();
  insertExample();
  searchExample();
  lengthExample(arr);
  sortExample(arr);
  reverseExample(arr);
  copyExample(arr);
  sublistExample(arr);
  generateExample();
  filledExample();
  filterExample(arr);
  mapExample(arr);
  reduceExample(arr);
  anyEveryExample(arr);
  takeSkipExample(arr);
  joinExample(arr);
  shuffleExample(arr);
  asMapExample(arr);
  removeWhereExample();
  clearExample();
}

// ============================================================
// 1. CREATE
// WHY: To build data dynamically
// WHEN: Adding items from API / user input
// ============================================================
void createExample() {
  List<int> list = [];
  list.add(1);
  list.addAll([2, 3]);

  print("CREATE: $list");
  // [1, 2, 3]
}

// ============================================================
// 2. READ
// WHY: Access values
// WHEN: Iterating / displaying data
// ============================================================
void readExample(List<int> arr) {
  print("READ first: ${arr[0]}"); // 10

  for (var e in arr) {
    print(e); // 10, 20, 30, 40
  }
}

// ============================================================
// 3. UPDATE
// WHY: Modify existing data
// WHEN: Editing item (e.g. update profile)
// ============================================================
void updateExample(List<int> arr) {
  arr[1] = 99;
  print("UPDATE: $arr"); 
  // [10, 99, 30, 40]
}

// ============================================================
// 4. DELETE
// WHY: Remove unwanted data
// WHEN: Delete item
// ============================================================
void deleteExample() {
  List<int> list = [1, 2, 3];
  list.remove(2);
  print("DELETE: $list"); 
  // [1, 3]
}

// ============================================================
// 5. INSERT
// WHY: Add at specific position
// WHEN: Maintain order
// ============================================================
void insertExample() {
  List<int> list = [1, 3];
  list.insert(1, 2);

  print("INSERT: $list"); 
  // [1, 2, 3]
}

// ============================================================
// 6. SEARCH
// WHY: Find element
// WHEN: Check existence
// ============================================================
void searchExample() {
  List<int> list = [10, 20];

  print(list.contains(10)); // true
  print(list.indexOf(20));  // 1
}

// ============================================================
// 7. LENGTH
// WHY: Size of list
// WHEN: Loop conditions
// ============================================================
void lengthExample(List<int> arr) {
  print("LENGTH: ${arr.length}"); // 4
}

// ============================================================
// 8. SORT
// WHY: Required for many algorithms
// WHEN: Searching / grouping / two pointer
// ============================================================
void sortExample(List<int> arr) {
  var temp = List.from(arr);
  temp.sort();

  print("SORT: $temp"); 
  // [10, 20, 30, 40]
}

// ============================================================
// 9. REVERSE
// WHY: Reverse order
// ============================================================
void reverseExample(List<int> arr) {
  print("REVERSE: ${arr.reversed.toList()}");
}

// ============================================================
// 10. COPY
// WHY: Avoid modifying original list
// ============================================================
void copyExample(List<int> arr) {
  var copy = List.from(arr);
  print("COPY: $copy");
}

// ============================================================
// 11. SUBLIST
// WHY: Extract portion
// WHEN: Window problems
// ============================================================
void sublistExample(List<int> arr) {
  print("SUBLIST: ${arr.sublist(0, 2)}"); 
  // [10, 20]
}

// ============================================================
// 12. GENERATE
// WHY: Create pattern-based list
// ============================================================
void generateExample() {
  var list = List.generate(5, (i) => i);

  print("GENERATE: $list"); 
  // [0,1,2,3,4]
}

// ============================================================
// 13. FILLED
// WHY: Initialize same value
// ============================================================
void filledExample() {
  var list = List.filled(3, 0);

  print("FILLED: $list"); 
  // [0,0,0]
}

// ============================================================
// 14. FILTER
// WHY: Extract based on condition
// ============================================================
void filterExample(List<int> arr) {
  var even = arr.where((e) => e % 2 == 0).toList();

  print("FILTER: $even"); 
  // [10,20,30,40]
}

// ============================================================
// 15. MAP
// WHY: Transform values
// ============================================================
void mapExample(List<int> arr) {
  var doubled = arr.map((e) => e * 2).toList();

  print("MAP: $doubled"); 
  // [20,40,60,80]
}

// ============================================================
// 16. REDUCE
// WHY: Combine values
// ============================================================
void reduceExample(List<int> arr) {
  var sum = arr.reduce((a, b) => a + b);

  print("REDUCE: $sum"); 
  // 100
}

// ============================================================
// 17. ANY / EVERY
// WHY: Conditions check
// ============================================================
void anyEveryExample(List<int> arr) {
  print(arr.any((e) => e > 30));  // true
  print(arr.every((e) => e > 0)); // true
}

// ============================================================
// 18. TAKE / SKIP
// WHY: Pagination / slicing
// ============================================================
void takeSkipExample(List<int> arr) {
  print(arr.take(2).toList()); // [10,20]
  print(arr.skip(2).toList()); // [30,40]
}

// ============================================================
// 19. JOIN
// WHY: Convert to string
// ============================================================
void joinExample(List<int> arr) {
  print(arr.join("-")); 
  // "10-20-30-40"
}

// ============================================================
// 20. SHUFFLE
// WHY: Randomize
// ============================================================
void shuffleExample(List<int> arr) {
  var temp = List.from(arr);
  temp.shuffle();

  print("SHUFFLE: $temp"); // random
}

// ============================================================
// 21. ASMAP
// WHY: Get index + value
// ============================================================
void asMapExample(List<int> arr) {
  print(arr.asMap());
  // {0:10,1:20,...}
}

// ============================================================
// 22. REMOVE WHERE
// WHY: Remove conditionally
// ============================================================
void removeWhereExample() {
  var list = [10, 20, 30];
  list.removeWhere((e) => e > 15);

  print(list); 
  // [10]
}

// ============================================================
// 23. CLEAR
// WHY: Reset list
// ============================================================
void clearExample() {
  var list = [1, 2];
  list.clear();

  print(list); 
  // []
}