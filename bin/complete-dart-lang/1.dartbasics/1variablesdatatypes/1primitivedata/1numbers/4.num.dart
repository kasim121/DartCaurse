void main() {
  // num can store an int
  num marks = 90;
  print("Marks: $marks");
  print("Type: ${marks.runtimeType}");

  print("----------------");

  // Later it can store a double
  marks = 89.5;
  print("Marks: $marks");
  print("Type: ${marks.runtimeType}");

  print("----------------");

  // Arithmetic
  num bonusMarks = 5;

  num total = marks + bonusMarks;

  print("Total Marks: $total");
}