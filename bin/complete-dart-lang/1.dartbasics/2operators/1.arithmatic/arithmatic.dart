void main() {
  /*
  =====================================
  ARITHMETIC OPERATORS IN DART
  Using STATIC INPUTS
  =====================================
  */

  // -----------------------------
  // 1. Addition (+)
  // -----------------------------
  int addA = 10;
  int addB = 3;
  int additionResult = addA + addB;

  print('Addition Output: $additionResult');
  // Concept:
  // + adds two numbers
  // 10 + 3 = 13


  // -----------------------------
  // 2. Subtraction (-)
  // -----------------------------
  int subA = 20;
  int subB = 5;
  int subtractionResult = subA - subB;

  print('Subtraction Output: $subtractionResult');
  // Concept:
  // - subtracts second number from first
  // 20 - 5 = 15


  // -----------------------------
  // 3. Multiplication (*)
  // -----------------------------
  int mulA = 4;
  int mulB = 6;
  int multiplicationResult = mulA * mulB;

  print('Multiplication Output: $multiplicationResult');
  // Concept:
  // * multiplies two numbers
  // 4 * 6 = 24


  // -----------------------------
  // 4. Integer Division (~/)
  // -----------------------------
  int divA = 10;
  int divB = 3;
  int divisionResult = divA ~/ divB;

  print('Integer Division Output: $divisionResult');
  // Concept:
  // ~/ gives quotient only
  // 10 ~/ 3 = 3
  // Decimal part is discarded


  // -----------------------------
  // 5. Modulus (%)
  // -----------------------------
  int modA = 10;
  int modB = 3;
  int modulusResult = modA % modB;

  print('Modulus Output: $modulusResult');
  // Concept:
  // % gives remainder
  // 10 % 3 = 1
}
