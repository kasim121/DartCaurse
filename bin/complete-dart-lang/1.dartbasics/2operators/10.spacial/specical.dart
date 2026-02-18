void main(){

  // =================================
  // Null Coalescing Operator (??)
  // Name: Null Coalescing
  // Concept: Use default value if left side is null
  // Input: username = null
  // =================================
  String? username;
  print(username ?? "Guest"); // Output: Guest


  // =================================
  // Null-aware Access Operator (?.)
  // Name: Null-aware Access
  // Concept: Safely access property when value may be null at runtime
  // Input: email may or may not be assigned
  // =================================
  String? email;
  if (DateTime.now().second.isEven) {
    email = "test@mail.com";
  }
  print(email?.length); // Output: number OR null


  // =================================
  // Null-aware Assignment Operator (??=)
  // Name: Null-aware Assignment
  // Concept: Assign value only when variable is null
  // Input: role = null
  // =================================
  String? role;
  role ??= "User";
  print(role); // Output: User


  // =================================
  // Null Assertion Operator (!)
  // Name: Null Assertion
  // Concept: Assert value is non-null after check
  // Input: age assigned conditionally
  // =================================
  int? age;
  if (DateTime.now().second.isOdd) {
    age = 18;
  }
  if (age != null) {
    print(age! + 2); // Output: 20
  }


  // =================================
  // Spread Operator (...)
  // Name: Spread
  // Concept: Insert elements of one list into another
  // Input: extraNumbers = [3,4]
  // =================================
  List<int> extraNumbers = [3,4];
  List<int> numbers = [1,2,...extraNumbers];
  print(numbers); // Output: [1,2,3,4]


  // =================================
  // Null-aware Spread Operator (...?)
  // Name: Null-aware Spread
  // Concept: Spread list only if it is not null
  // Input: optionalList = null
  // =================================
  List<int>? optionalList;
  List<int> values = [5,6,...?optionalList];
  print(values); // Output: [5,6]


  // =================================
  // Cascade Operator (..)
  // Name: Cascade
  // Concept: Perform multiple operations on same object
  // Input: StringBuffer
  // =================================
  var message = StringBuffer()
    ..write("Hello ")
    ..write("Dart ")
    ..write("World");
  print(message.toString()); // Output: Hello Dart World


  // =================================
  // Index Operator ([] )
  // Name: Indexing
  // Concept: Access element using index position
  // Input: marks = [40,50,60]
  // =================================
  List<int> marks = [40,50,60];
  print(marks[1]); // Output: 50
}
