void main(){

  // Type Check (is)
  // Name: Type Check
  // Concept: Checks runtime type
  // Input:
  // obj = 100
  Object obj=100;
  print(obj is int); // Output:true

  // Type Cast (as)
  // Name: Type Cast
  // Concept: Cast object to specific type
  // Input:
  // obj2 = "Dart"
  Object obj2="Dart";
  String text=obj2 as String;
  print(text.length); // Output:4
}
